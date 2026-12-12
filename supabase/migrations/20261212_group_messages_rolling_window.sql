-- Pocket Communities chat: rolling retention window + server-side preview sync.
--
-- 1) Rolling window: when a community reaches 600 messages, delete ONLY the
--    oldest 300. The newest 300..599 always remain. Never time-based, never
--    wipes the whole chat. Skips Announcement / Public Group.
-- 2) groups.last_message / last_message_time are maintained by a trigger so
--    the community cards + Chat Island preview are correct for EVERY insert
--    (humans, admin automation, robots), not only when the sender's client
--    remembers to update them.
--
-- Safe to run more than once.

-- Fast "newest N / oldest N per group" lookups (also speeds up the app queries).
create index if not exists group_messages_group_created_idx
  on public.group_messages (group_id, created_at desc);

-- ---------------------------------------------------------------------------
-- 1) Rolling window trigger
-- ---------------------------------------------------------------------------
create or replace function public.trim_group_messages_rolling_window()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_name text;
  v_count int;
  v_groups_table text := case when tg_table_name = 'kids_group_messages'
                              then 'kids_groups' else 'groups' end;
begin
  -- One trimmer per group at a time; a concurrent insert simply skips.
  if not pg_try_advisory_xact_lock(hashtextextended(NEW.group_id::text, 0)) then
    return null;
  end if;

  -- Never trim Announcement / Public Group.
  begin
    execute format('select lower(coalesce(name, '''')) from public.%I where id = $1',
                   v_groups_table)
      into v_name using NEW.group_id;
  exception when others then
    v_name := '';
  end;
  if v_name like '%announcement%' or v_name like '%public group%' then
    return null;
  end if;

  -- Bounded count (scans at most 600 rows, uses the (group_id, created_at) index).
  execute format(
    'select count(*) from (select 1 from public.%I where group_id = $1 limit 600) t',
    tg_table_name)
    into v_count using NEW.group_id;

  if v_count >= 600 then
    execute format(
      'delete from public.%1$I where id in (
         select id from public.%1$I
         where group_id = $1
         order by created_at asc, id asc
         limit 300)',
      tg_table_name)
      using NEW.group_id;
  end if;

  return null;
end;
$$;

drop trigger if exists trg_group_messages_rolling_window on public.group_messages;
create trigger trg_group_messages_rolling_window
  after insert on public.group_messages
  for each row execute function public.trim_group_messages_rolling_window();

-- Kids mode mirror (only if the table exists in this project).
do $$
begin
  if to_regclass('public.kids_group_messages') is not null then
    drop trigger if exists trg_kids_group_messages_rolling_window
      on public.kids_group_messages;
    create trigger trg_kids_group_messages_rolling_window
      after insert on public.kids_group_messages
      for each row execute function public.trim_group_messages_rolling_window();
  end if;
end $$;

-- ---------------------------------------------------------------------------
-- 2) Keep groups.last_message in sync on every insert
-- ---------------------------------------------------------------------------
create or replace function public.sync_group_last_message()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_preview text;
begin
  v_preview := coalesce(nullif(NEW.message_text, ''),
    case NEW.message_type
      when 'voice'   then '🎤 Voice Message'
      when 'snap'    then '⚡ Pocket Snap'
      when 'gallery' then '🎨 Artwork'
      else 'Attachment'
    end);

  update public.groups
     set last_message      = v_preview,
         last_message_time = NEW.created_at,
         updated_at        = now()
   where id = NEW.group_id
     and (last_message_time is null or last_message_time <= NEW.created_at);

  return null;
end;
$$;

drop trigger if exists trg_group_messages_sync_last_message on public.group_messages;
create trigger trg_group_messages_sync_last_message
  after insert on public.group_messages
  for each row execute function public.sync_group_last_message();

-- ---------------------------------------------------------------------------
-- 3) One-time repair: make sure group cards show the real latest message
--    (fixes communities that currently look empty).
-- ---------------------------------------------------------------------------
update public.groups g
   set last_message = coalesce(nullif(m.message_text, ''), 'Attachment'),
       last_message_time = m.created_at
  from (
    select distinct on (group_id) group_id, message_text, created_at
      from public.group_messages
     order by group_id, created_at desc
  ) m
 where g.id = m.group_id
   and (g.last_message_time is null or g.last_message_time < m.created_at);

-- Realtime must publish group_messages (INSERT + DELETE) for live updates.
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
     where pubname = 'supabase_realtime'
       and schemaname = 'public' and tablename = 'group_messages') then
    alter publication supabase_realtime add table public.group_messages;
  end if;
end $$;
