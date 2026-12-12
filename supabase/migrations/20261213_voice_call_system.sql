-- ============================================================================
-- Random P2P Voice Call system
--   * app_feature_flags  : admin-controlled kill switch (default OFF / hidden)
--   * voice_call_usage   : per-user daily calls / skips / seconds
--   * voice_monthly_usage: global monthly minutes -> auto pause (Cloudflare TURN 1,000 GB free tier)
--   * voice_queue        : waiting users; atomic matchmaking (FOR UPDATE SKIP LOCKED)
--   * voice_call_sessions / voice_call_participants : rooms, heartbeats, server-side accounting
--   * signaling uses per-room Realtime channels call:{room_id} (unguessable UUID; payloads verified client-side)
-- ============================================================================

-- ---------------------------------------------------------------------------
-- 0. Constants / helpers
-- ---------------------------------------------------------------------------
create or replace function public._voice_admin_emails()
returns text[] language sql immutable as $$
  select array['musabthonippadam@gmail.com', 'musabhira@gmail.com'];
$$;

create or replace function public._voice_is_admin()
returns boolean language sql stable security definer set search_path = public as $$
  select lower(coalesce(auth.jwt() ->> 'email', '')) = any (public._voice_admin_emails());
$$;

-- Usage day follows India time so "2 calls per day" resets at local midnight.
create or replace function public._voice_today()
returns date language sql stable as $$
  select (now() at time zone 'Asia/Kolkata')::date;
$$;

create or replace function public._voice_month_start()
returns date language sql stable as $$
  select date_trunc('month', now() at time zone 'utc')::date;
$$;

-- ---------------------------------------------------------------------------
-- 1. Feature flags (secure config table)
-- ---------------------------------------------------------------------------
create table if not exists public.app_feature_flags (
  key        text primary key,
  enabled    boolean not null default false,
  value      jsonb   not null default '{}'::jsonb,
  updated_by uuid,
  updated_at timestamptz not null default now()
);

alter table public.app_feature_flags enable row level security;

drop policy if exists "feature flags readable" on public.app_feature_flags;
create policy "feature flags readable" on public.app_feature_flags
  for select to authenticated using (true);
-- No insert/update/delete policies: writes only through admin_set_feature_flag().

insert into public.app_feature_flags (key, enabled, value) values
  ('voice_call',            false, '{}'::jsonb),                 -- public visibility (default hidden)
  ('voice_call_admin_test', false, '{}'::jsonb),                 -- admin-only visibility
  ('voice_call_monthly_cap',true,  '{"hours": 50000}'::jsonb)    -- ~750 GB of 1,000 GB free TURN
on conflict (key) do nothing;

create or replace function public.admin_set_feature_flag(
  p_key text, p_enabled boolean, p_value jsonb default null)
returns void language plpgsql security definer set search_path = public as $$
begin
  if not public._voice_is_admin() then
    raise exception 'forbidden' using errcode = '42501';
  end if;
  insert into public.app_feature_flags (key, enabled, value, updated_by, updated_at)
  values (p_key, p_enabled, coalesce(p_value, '{}'::jsonb), auth.uid(), now())
  on conflict (key) do update
    set enabled    = excluded.enabled,
        value      = case when p_value is null then public.app_feature_flags.value else excluded.value end,
        updated_by = excluded.updated_by,
        updated_at = now();
end $$;

create or replace function public._voice_flag(p_key text)
returns boolean language sql stable security definer set search_path = public as $$
  select coalesce((select enabled from public.app_feature_flags where key = p_key), false);
$$;

-- Voice call visible/usable for this caller? (public flag, or admin test mode for admins)
create or replace function public.can_use_voice_call()
returns boolean language sql stable security definer set search_path = public as $$
  select auth.uid() is not null and (
    public._voice_flag('voice_call')
    or (public._voice_flag('voice_call_admin_test') and public._voice_is_admin())
  );
$$;

-- ---------------------------------------------------------------------------
-- 2. Usage tables
-- ---------------------------------------------------------------------------
create table if not exists public.voice_call_usage (
  user_id       uuid not null,
  usage_date    date not null,
  calls_started integer not null default 0,
  skips_used    integer not null default 0,
  seconds_talked integer not null default 0,
  updated_at    timestamptz not null default now(),
  primary key (user_id, usage_date)
);

create table if not exists public.voice_monthly_usage (
  month_start   date primary key,
  total_seconds bigint not null default 0,
  updated_at    timestamptz not null default now()
);

alter table public.voice_call_usage    enable row level security;
alter table public.voice_monthly_usage enable row level security;

drop policy if exists "own voice usage readable" on public.voice_call_usage;
create policy "own voice usage readable" on public.voice_call_usage
  for select to authenticated using (user_id = auth.uid());
-- voice_monthly_usage: no client policies (admin reads through admin_voice_usage_summary()).

create table if not exists public.voice_call_sessions (
  room_id    uuid primary key default gen_random_uuid(),
  user_a     uuid not null,      -- offerer / caller
  user_b     uuid not null,
  is_direct  boolean not null default false,
  created_at timestamptz not null default now(),
  ended_at   timestamptz,
  ended_by   uuid
);
create index if not exists voice_call_sessions_a_idx on public.voice_call_sessions (user_a) where ended_at is null;
create index if not exists voice_call_sessions_b_idx on public.voice_call_sessions (user_b) where ended_at is null;

create table if not exists public.voice_call_participants (
  room_id      uuid not null references public.voice_call_sessions (room_id) on delete cascade,
  user_id      uuid not null,
  is_vip       boolean not null default false,
  connected_at timestamptz,
  last_hb      timestamptz,
  seconds      integer not null default 0,
  rewarded     boolean not null default false,
  primary key (room_id, user_id)
);

alter table public.voice_call_sessions     enable row level security;
alter table public.voice_call_participants enable row level security;

drop policy if exists "participants read own sessions" on public.voice_call_sessions;
create policy "participants read own sessions" on public.voice_call_sessions
  for select to authenticated using (auth.uid() in (user_a, user_b));

drop policy if exists "participants read own rows" on public.voice_call_participants;
create policy "participants read own rows" on public.voice_call_participants
  for select to authenticated using (user_id = auth.uid());

-- ---------------------------------------------------------------------------
-- 3. Queue
-- ---------------------------------------------------------------------------
create table if not exists public.voice_queue (
  user_id   uuid primary key,
  is_vip    boolean not null default false,
  status    text not null default 'waiting' check (status in ('waiting', 'matched')),
  room_id   uuid,
  partner_id uuid,
  is_caller boolean not null default false,
  joined_at timestamptz not null default now(),
  last_seen timestamptz not null default now()
);
create index if not exists voice_queue_waiting_idx
  on public.voice_queue (is_vip desc, joined_at) where status = 'waiting';

alter table public.voice_queue enable row level security;
-- No client policies: only SECURITY DEFINER RPCs touch the queue.

-- ---------------------------------------------------------------------------
-- 4. Plan / limits
-- ---------------------------------------------------------------------------
create or replace function public._voice_is_vip(p_uid uuid)
returns boolean language sql stable security definer set search_path = public as $$
  select coalesce((
    select coalesce(p.is_vip, false)
    from public.profile p
    where p.user_id = p_uid or p.id = p_uid
    order by (p.user_id = p_uid) desc
    limit 1), false);
$$;

create or replace function public._voice_cap_seconds()
returns bigint language sql stable security definer set search_path = public as $$
  select (coalesce((select (value ->> 'hours')::numeric from public.app_feature_flags
                    where key = 'voice_call_monthly_cap'), 50000) * 3600)::bigint;
$$;

create or replace function public._voice_cap_reached()
returns boolean language sql stable security definer set search_path = public as $$
  select coalesce((select total_seconds from public.voice_monthly_usage
                   where month_start = public._voice_month_start()), 0) >= public._voice_cap_seconds()
     and public._voice_flag('voice_call_monthly_cap');
$$;

-- Free: 2 calls / 2 skips / 300 s.  VIP: unlimited calls+skips, 1800 s.
create or replace function public._voice_limits(p_vip boolean)
returns jsonb language sql immutable as $$
  select case when p_vip
    then jsonb_build_object('calls', null, 'skips', null, 'max_seconds', 1800)
    else jsonb_build_object('calls', 2,    'skips', 2,    'max_seconds', 300) end;
$$;

-- Close sessions whose participants stopped heart-beating (app killed, no network).
create or replace function public._voice_close_stale(p_uid uuid)
returns void language plpgsql security definer set search_path = public as $$
begin
  update public.voice_call_sessions s
     set ended_at = now(), ended_by = p_uid
   where s.ended_at is null
     and p_uid in (s.user_a, s.user_b)
     and (
       (exists (select 1 from public.voice_call_participants p
                 where p.room_id = s.room_id and p.last_hb is not null
                   and p.last_hb < now() - interval '45 seconds')
        )
       or (s.created_at < now() - interval '90 seconds'
           and not exists (select 1 from public.voice_call_participants p
                            where p.room_id = s.room_id and p.connected_at is not null))
       or s.created_at < now() - interval '2 hours'
     );
end $$;

-- ---------------------------------------------------------------------------
-- 5. Status (UI) + gate used by every RPC
-- ---------------------------------------------------------------------------
create or replace function public.get_voice_call_status()
returns jsonb language plpgsql security definer set search_path = public as $$
declare
  v_uid uuid := auth.uid();
  v_vip boolean;
  v_lim jsonb;
  v_use public.voice_call_usage;
begin
  if v_uid is null then return jsonb_build_object('enabled', false, 'reason', 'not_authenticated'); end if;
  v_vip := public._voice_is_vip(v_uid);
  v_lim := public._voice_limits(v_vip);
  select * into v_use from public.voice_call_usage
   where user_id = v_uid and usage_date = public._voice_today();
  return jsonb_build_object(
    'enabled',      public.can_use_voice_call(),
    'cap_reached',  public._voice_cap_reached(),
    'is_vip',       v_vip,
    'calls_used',   coalesce(v_use.calls_started, 0),
    'calls_limit',  v_lim -> 'calls',
    'skips_used',   coalesce(v_use.skips_used, 0),
    'skips_limit',  v_lim -> 'skips',
    'max_seconds',  (v_lim ->> 'max_seconds')::int
  );
end $$;

-- Returns null when allowed, otherwise a machine-readable reason.
create or replace function public._voice_gate(p_uid uuid, p_check_calls boolean default true)
returns text language plpgsql security definer set search_path = public as $$
declare
  v_vip boolean;
  v_lim jsonb;
  v_used integer;
begin
  if p_uid is null then return 'not_authenticated'; end if;
  if not public.can_use_voice_call() then return 'disabled'; end if;
  if public._voice_cap_reached() then return 'monthly_cap'; end if;
  if p_check_calls then
    v_vip := public._voice_is_vip(p_uid);
    v_lim := public._voice_limits(v_vip);
    if (v_lim -> 'calls') <> 'null'::jsonb then
      select coalesce(calls_started, 0) into v_used from public.voice_call_usage
       where user_id = p_uid and usage_date = public._voice_today();
      if coalesce(v_used, 0) >= (v_lim ->> 'calls')::int then return 'limit_calls'; end if;
    end if;
  end if;
  return null;
end $$;

-- Lightweight gate for the TURN Edge Function.
create or replace function public.voice_can_request_turn()
returns boolean language sql stable security definer set search_path = public as $$
  select public._voice_gate(auth.uid(), false) is null;
$$;

-- ---------------------------------------------------------------------------
-- 6. Atomic matchmaking
-- ---------------------------------------------------------------------------
create or replace function public.leave_voice_queue()
returns void language sql security definer set search_path = public as $$
  delete from public.voice_queue where user_id = auth.uid();
$$;

create or replace function public.match_random_voice_user()
returns jsonb language plpgsql security definer set search_path = public as $$
declare
  v_uid   uuid := auth.uid();
  v_gate  text;
  v_vip   boolean;
  v_me    public.voice_queue;
  v_cand  public.voice_queue;
  v_room  uuid;
begin
  v_gate := public._voice_gate(v_uid, true);
  if v_gate is not null then
    delete from public.voice_queue where user_id = v_uid;
    return jsonb_build_object('status', 'blocked', 'reason', v_gate);
  end if;

  perform public._voice_close_stale(v_uid);
  -- Janitor: drop abandoned queue rows.
  delete from public.voice_queue where last_seen < now() - interval '2 minutes';

  -- One active call at a time.
  if exists (select 1 from public.voice_call_sessions s
              where s.ended_at is null and not s.is_direct
                and v_uid in (s.user_a, s.user_b)
                and exists (select 1 from public.voice_call_participants p
                             where p.room_id = s.room_id and p.connected_at is not null)) then
    return jsonb_build_object('status', 'blocked', 'reason', 'already_in_call');
  end if;

  v_vip := public._voice_is_vip(v_uid);

  -- (1) Lock/insert my own row first (prevents the A<->B lock-order deadlock).
  insert into public.voice_queue as q (user_id, is_vip, status, joined_at, last_seen)
  values (v_uid, v_vip, 'waiting', now(), now())
  on conflict (user_id) do update
    set last_seen = now(), is_vip = excluded.is_vip
  returning * into v_me;

  -- (2) Somebody already paired me while I was away? Hand the room over once.
  if v_me.status = 'matched' then
    delete from public.voice_queue where user_id = v_uid;
    return jsonb_build_object('status', 'matched', 'room_id', v_me.room_id,
                              'partner_id', v_me.partner_id, 'is_caller', false,
                              'partner_is_vip', public._voice_is_vip(v_me.partner_id));
  end if;

  -- (3) Pick the best waiting partner. VIPs first, then longest wait.
  select * into v_cand
    from public.voice_queue
   where status = 'waiting'
     and user_id <> v_uid
     and last_seen > now() - interval '15 seconds'
   order by is_vip desc, joined_at asc
   limit 1
   for update skip locked;

  if not found then
    return jsonb_build_object('status', 'waiting');
  end if;

  -- (4) Pair 1-to-1.
  insert into public.voice_call_sessions (user_a, user_b)
  values (v_uid, v_cand.user_id)
  returning room_id into v_room;

  insert into public.voice_call_participants (room_id, user_id, is_vip) values
    (v_room, v_uid, v_vip),
    (v_room, v_cand.user_id, v_cand.is_vip);

  update public.voice_queue
     set status = 'matched', room_id = v_room, partner_id = v_uid,
         is_caller = false, last_seen = now()
   where user_id = v_cand.user_id;

  delete from public.voice_queue where user_id = v_uid;

  return jsonb_build_object('status', 'matched', 'room_id', v_room,
                            'partner_id', v_cand.user_id, 'is_caller', true,
                            'partner_is_vip', v_cand.is_vip);
end $$;

-- Direct (DM / profile) call: both parties resolve to the same room for 2 minutes.
create or replace function public.start_direct_voice_call(p_target uuid)
returns jsonb language plpgsql security definer set search_path = public as $$
declare
  v_uid  uuid := auth.uid();
  v_gate text;
  v_room uuid;
  v_a    uuid;
  v_caller boolean;
begin
  v_gate := public._voice_gate(v_uid, true);
  if v_gate is not null then
    return jsonb_build_object('status', 'blocked', 'reason', v_gate);
  end if;
  if p_target is null or p_target = v_uid then
    return jsonb_build_object('status', 'blocked', 'reason', 'invalid_target');
  end if;

  perform pg_advisory_xact_lock(hashtextextended(
    least(v_uid::text, p_target::text) || greatest(v_uid::text, p_target::text), 0));
  perform public._voice_close_stale(v_uid);

  select room_id, user_a into v_room, v_a
    from public.voice_call_sessions
   where is_direct and ended_at is null
     and created_at > now() - interval '2 minutes'
     and ((user_a = v_uid and user_b = p_target) or (user_a = p_target and user_b = v_uid))
   order by created_at desc limit 1;

  if v_room is null then
    insert into public.voice_call_sessions (user_a, user_b, is_direct)
    values (v_uid, p_target, true) returning room_id, user_a into v_room, v_a;
    insert into public.voice_call_participants (room_id, user_id, is_vip) values
      (v_room, v_uid, public._voice_is_vip(v_uid)),
      (v_room, p_target, public._voice_is_vip(p_target));
  end if;

  v_caller := (v_a = v_uid);
  return jsonb_build_object('status', 'matched', 'room_id', v_room,
                            'partner_id', p_target, 'is_caller', v_caller,
                            'partner_is_vip', public._voice_is_vip(p_target));
end $$;

-- ---------------------------------------------------------------------------
-- 7. Skips
-- ---------------------------------------------------------------------------
create or replace function public.skip_voice_match(p_room_id uuid default null)
returns jsonb language plpgsql security definer set search_path = public as $$
declare
  v_uid uuid := auth.uid();
  v_lim jsonb;
  v_skips integer;
begin
  if v_uid is null then return jsonb_build_object('allowed', false, 'reason', 'not_authenticated'); end if;
  if not public.can_use_voice_call() then return jsonb_build_object('allowed', false, 'reason', 'disabled'); end if;

  v_lim := public._voice_limits(public._voice_is_vip(v_uid));
  insert into public.voice_call_usage (user_id, usage_date) values (v_uid, public._voice_today())
  on conflict do nothing;

  select skips_used into v_skips from public.voice_call_usage
   where user_id = v_uid and usage_date = public._voice_today() for update;

  if (v_lim -> 'skips') <> 'null'::jsonb and v_skips >= (v_lim ->> 'skips')::int then
    return jsonb_build_object('allowed', false, 'reason', 'limit_skips',
                              'skips_used', v_skips, 'skips_limit', (v_lim ->> 'skips')::int);
  end if;

  update public.voice_call_usage set skips_used = skips_used + 1, updated_at = now()
   where user_id = v_uid and usage_date = public._voice_today();

  if p_room_id is not null then
    perform public.end_voice_call(p_room_id);
  end if;
  return jsonb_build_object('allowed', true, 'skips_used', v_skips + 1);
end $$;

-- ---------------------------------------------------------------------------
-- 8. Call lifecycle: connected -> heartbeat -> end   (server-side accounting)
-- ---------------------------------------------------------------------------
create or replace function public.voice_call_connected(p_room_id uuid)
returns jsonb language plpgsql security definer set search_path = public as $$
declare
  v_uid uuid := auth.uid();
  v_part public.voice_call_participants;
begin
  if not public.can_use_voice_call() then return jsonb_build_object('ok', false, 'reason', 'disabled'); end if;

  select p.* into v_part
    from public.voice_call_participants p
    join public.voice_call_sessions s on s.room_id = p.room_id
   where p.room_id = p_room_id and p.user_id = v_uid and s.ended_at is null
   for update of p;
  if not found then return jsonb_build_object('ok', false, 'reason', 'no_session'); end if;

  if v_part.connected_at is null then
    update public.voice_call_participants
       set connected_at = now(), last_hb = now() where room_id = p_room_id and user_id = v_uid;
    insert into public.voice_call_usage (user_id, usage_date, calls_started)
    values (v_uid, public._voice_today(), 1)
    on conflict (user_id, usage_date) do update
      set calls_started = public.voice_call_usage.calls_started + 1, updated_at = now();
  end if;
  return jsonb_build_object('ok', true,
    'max_seconds', (public._voice_limits(v_part.is_vip) ->> 'max_seconds')::int);
end $$;

-- Called every ~10 s by each side. Adds the elapsed delta to daily + monthly totals.
create or replace function public.voice_call_heartbeat(p_room_id uuid, p_final boolean default false)
returns jsonb language plpgsql security definer set search_path = public as $$
declare
  v_uid uuid := auth.uid();
  v_part public.voice_call_participants;
  v_sess public.voice_call_sessions;
  v_max integer;
  v_delta integer;
  v_total integer;
  v_end boolean := false;
  v_reason text;
  v_award boolean := false;
begin
  select * into v_sess from public.voice_call_sessions where room_id = p_room_id;
  if not found or v_uid not in (v_sess.user_a, v_sess.user_b) then
    return jsonb_build_object('ok', false, 'should_end', true, 'reason', 'no_session');
  end if;

  select * into v_part from public.voice_call_participants
   where room_id = p_room_id and user_id = v_uid for update;
  if v_part.connected_at is null then
    return jsonb_build_object('ok', true, 'should_end', v_sess.ended_at is not null, 'reason', 'not_connected');
  end if;

  v_max := (public._voice_limits(v_part.is_vip) ->> 'max_seconds')::int;
  v_delta := greatest(0, least(30, extract(epoch from (now() - v_part.last_hb))::int));
  -- never account beyond the plan's per-call cap
  v_delta := least(v_delta, greatest(0, v_max - v_part.seconds));
  v_total := v_part.seconds + v_delta;

  if v_delta > 0 then
    update public.voice_call_usage set seconds_talked = seconds_talked + v_delta, updated_at = now()
     where user_id = v_uid and usage_date = public._voice_today();
    insert into public.voice_monthly_usage (month_start, total_seconds)
    values (public._voice_month_start(), v_delta)
    on conflict (month_start) do update
      set total_seconds = public.voice_monthly_usage.total_seconds + v_delta, updated_at = now();
  end if;

  -- FDC reward: only after >= 60 s of server-verified connected audio, once per call.
  if v_total >= 60 and not v_part.rewarded then v_award := true; end if;

  update public.voice_call_participants
     set last_hb = now(), seconds = v_total, rewarded = rewarded or v_award
   where room_id = p_room_id and user_id = v_uid;

  if v_sess.ended_at is not null then v_end := true; v_reason := 'partner_ended';
  elsif v_total >= v_max then v_end := true; v_reason := 'time_limit';
  elsif not public.can_use_voice_call() then v_end := true; v_reason := 'disabled';
  elsif public._voice_cap_reached() then v_end := true; v_reason := 'monthly_cap';
  elsif exists (select 1 from public.voice_call_participants o
                 where o.room_id = p_room_id and o.user_id <> v_uid
                   and o.connected_at is not null
                   and o.last_hb < now() - interval '40 seconds') then
    v_end := true; v_reason := 'partner_lost';   -- partner app killed / lost network
  end if;

  if p_final or (v_end and v_sess.ended_at is null) then
    update public.voice_call_sessions set ended_at = coalesce(ended_at, now()), ended_by = coalesce(ended_by, v_uid)
     where room_id = p_room_id;
  end if;

  return jsonb_build_object('ok', true, 'should_end', v_end, 'reason', v_reason,
                            'seconds', v_total, 'max_seconds', v_max,
                            'award_fdc', case when v_award then 20 else 0 end);
end $$;

create or replace function public.end_voice_call(p_room_id uuid)
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_res jsonb;
begin
  v_res := public.voice_call_heartbeat(p_room_id, true);
  update public.voice_call_sessions set ended_at = coalesce(ended_at, now()), ended_by = coalesce(ended_by, auth.uid())
   where room_id = p_room_id and auth.uid() in (user_a, user_b);
  return v_res;
end $$;

-- ---------------------------------------------------------------------------
-- 9. Admin summary
-- ---------------------------------------------------------------------------
create or replace function public.admin_voice_usage_summary()
returns jsonb language plpgsql security definer set search_path = public as $$
declare v_total bigint;
begin
  if not public._voice_is_admin() then raise exception 'forbidden' using errcode = '42501'; end if;
  select coalesce(total_seconds, 0) into v_total from public.voice_monthly_usage
   where month_start = public._voice_month_start();
  return jsonb_build_object(
    'month', public._voice_month_start(),
    'used_hours', round(coalesce(v_total, 0) / 3600.0, 1),
    'cap_hours',  round(public._voice_cap_seconds() / 3600.0, 1),
    'cap_reached', public._voice_cap_reached());
end $$;

-- ---------------------------------------------------------------------------
-- 10. Privileges
-- ---------------------------------------------------------------------------
revoke all on function public.admin_set_feature_flag(text, boolean, jsonb) from public, anon;
revoke all on function public.admin_voice_usage_summary() from public, anon;
revoke all on function public.get_voice_call_status() from public, anon;
revoke all on function public.match_random_voice_user() from public, anon;
revoke all on function public.leave_voice_queue() from public, anon;
revoke all on function public.start_direct_voice_call(uuid) from public, anon;
revoke all on function public.skip_voice_match(uuid) from public, anon;
revoke all on function public.voice_call_connected(uuid) from public, anon;
revoke all on function public.voice_call_heartbeat(uuid, boolean) from public, anon;
revoke all on function public.end_voice_call(uuid) from public, anon;
revoke all on function public.voice_can_request_turn() from public, anon;
revoke all on function public.can_use_voice_call() from public, anon;
revoke all on function public._voice_gate(uuid, boolean) from public, anon, authenticated;
revoke all on function public._voice_close_stale(uuid) from public, anon, authenticated;

grant execute on function public.admin_set_feature_flag(text, boolean, jsonb) to authenticated;
grant execute on function public.admin_voice_usage_summary() to authenticated;
grant execute on function public.get_voice_call_status() to authenticated;
grant execute on function public.match_random_voice_user() to authenticated;
grant execute on function public.leave_voice_queue() to authenticated;
grant execute on function public.start_direct_voice_call(uuid) to authenticated;
grant execute on function public.skip_voice_match(uuid) to authenticated;
grant execute on function public.voice_call_connected(uuid) to authenticated;
grant execute on function public.voice_call_heartbeat(uuid, boolean) to authenticated;
grant execute on function public.end_voice_call(uuid) to authenticated;
grant execute on function public.voice_can_request_turn() to authenticated;
grant execute on function public.can_use_voice_call() to authenticated;

