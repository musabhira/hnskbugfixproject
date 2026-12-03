-- Weekly PSC Updates & Core Subjects (Malayalam, English, Maths, GK & Current Affairs)
create table if not exists public.psc_weekly_updates (
  id uuid primary key default gen_random_uuid(),
  week_label text not null default 'Latest Week',
  category text not null default 'GK & Current Affairs',
  title text not null,
  summary text not null,
  audio_url text,
  published_at timestamptz not null default now()
);

alter table public.psc_weekly_updates enable row level security;

create policy "Anyone can read psc_weekly_updates"
  on public.psc_weekly_updates for select
  using (true);

create policy "Authenticated admins can insert psc_weekly_updates"
  on public.psc_weekly_updates for insert
  to authenticated
  with check (true);
