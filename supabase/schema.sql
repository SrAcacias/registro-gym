-- Registro Gym — tablas en el proyecto de Supabase de Mis gastos
-- Ejecutar UNA vez en: Supabase → SQL Editor → New query → pegar → Run
-- No toca las tablas de Mis gastos.
-- Sin login: cualquiera con la URL de la app puede leer y escribir estas dos tablas.

create table if not exists public.gym_plans (
  id          text primary key,
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);

create table if not exists public.gym_sessions (
  id          text primary key,
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);

alter table public.gym_plans    enable row level security;
alter table public.gym_sessions enable row level security;

drop policy if exists "gym_plans acceso abierto"    on public.gym_plans;
drop policy if exists "gym_sessions acceso abierto" on public.gym_sessions;
create policy "gym_plans acceso abierto"    on public.gym_plans    for all to anon, authenticated using (true) with check (true);
create policy "gym_sessions acceso abierto" on public.gym_sessions for all to anon, authenticated using (true) with check (true);

grant select, insert, update, delete on public.gym_plans    to anon, authenticated;
grant select, insert, update, delete on public.gym_sessions to anon, authenticated;
