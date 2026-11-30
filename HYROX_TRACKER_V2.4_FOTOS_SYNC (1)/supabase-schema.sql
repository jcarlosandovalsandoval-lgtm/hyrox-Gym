-- HYROX TRACKER V2.4
-- Ejecuta este archivo una sola vez en Supabase > SQL Editor.
-- Cada cuenta autenticada solo puede leer y modificar su propio registro.

create table if not exists public.hyrox_user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{"logs":[],"body":[],"done":[],"prs":[]}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.hyrox_user_data enable row level security;

grant select, insert, update, delete on public.hyrox_user_data to authenticated;

drop policy if exists "Users manage their own HYROX data" on public.hyrox_user_data;
create policy "Users manage their own HYROX data"
on public.hyrox_user_data
for all
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
