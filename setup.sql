-- Run this once in Supabase: SQL Editor > New query > paste > Run
create table if not exists plays (
  player     text not null,
  day        text not null,
  name       text default '' check (char_length(name) <= 24),
  score      int  not null check (score between 0 and 700),
  answers    jsonb not null,
  pts        jsonb not null,
  created_at timestamptz default now(),
  primary key (player, day)
);
alter table plays enable row level security;
create policy "anyone can read"   on plays for select using (true);
create policy "anyone can submit" on plays for insert with check (true);
