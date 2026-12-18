-- Registro Gym — historial de versiones (para recuperar lo borrado o cambiado)
-- Ejecutar UNA vez en: Supabase → SQL Editor → New query → pegar → Run
-- Cada vez que se cambia o borra un entreno o una sesión, se guarda la versión anterior 90 días.

create table if not exists public.gym_history (
  hid   bigserial primary key,
  tbl   text not null,
  id    text not null,
  op    text not null,
  data  jsonb not null,
  at    timestamptz not null default now()
);
create index if not exists gym_history_at on public.gym_history (at desc);

alter table public.gym_history enable row level security;
drop policy if exists "gym_history lectura" on public.gym_history;
create policy "gym_history lectura" on public.gym_history for select to anon, authenticated using (true);
grant select on public.gym_history to anon, authenticated;

create or replace function public.gym_keep_history() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if TG_OP = 'UPDATE' and OLD.data = NEW.data then return null; end if;
  insert into public.gym_history (tbl, id, op, data) values (TG_TABLE_NAME, OLD.id, TG_OP, OLD.data);
  delete from public.gym_history where at < now() - interval '90 days';
  return null;
end $$;

drop trigger if exists gym_plans_history on public.gym_plans;
create trigger gym_plans_history after update or delete on public.gym_plans
  for each row execute function public.gym_keep_history();

drop trigger if exists gym_sessions_history on public.gym_sessions;
create trigger gym_sessions_history after update or delete on public.gym_sessions
  for each row execute function public.gym_keep_history();
