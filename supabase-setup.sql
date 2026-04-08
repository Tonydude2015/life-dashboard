-- Run this in your Supabase SQL Editor (one time)
-- Dashboard > SQL Editor > New Query > paste this > Run

create table if not exists dashboard_sync (
  user_id text primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Allow anonymous read/write (single-user, no auth needed for V1)
alter table dashboard_sync enable row level security;

create policy "Allow all access" on dashboard_sync
  for all
  using (true)
  with check (true);
