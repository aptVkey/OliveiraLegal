-- Oliveira Legal · Calendário da equipa e ligação ao Google Calendar
--
-- 1) Dono da agenda: a pessoa com quem são as consultas marcadas no site. Só os bloqueios, as marcações
--    manuais e os eventos «ocupado» do Google DESTA pessoa retiram vagas à marcação online.
-- 2) calendar_events: bloqueios e marcações criados à mão no calendário da app, por horas ou dias inteiros.
--    Substituem os «dias sem marcações» (booking_blocked), que passam para aqui.
-- 3) google_accounts / google_events: ligação de cada utilizador à sua conta Google (o token fica cifrado
--    pelo servidor, nunca acessível pelo browser) e eventos importados do Google, visíveis só ao próprio.
-- 4) booking_slots passa a descontar bloqueios, marcações manuais e eventos «ocupado» do Google.
-- Pode ser executada mais do que uma vez.

-- ── 1) Dono da agenda ──────────────────────────────────────────────────
alter table public.booking_settings
  add column if not exists owner_id uuid references public.profiles (id) on delete set null;

update public.booking_settings set owner_id = coalesce(
  (select p.id from public.profiles p where p.role = 'socio' and p.active and p.full_name ilike '%margarida%' order by p.created_at limit 1),
  (select p.id from public.profiles p where p.role = 'socio' and p.active order by p.created_at limit 1))
where id = 1 and owner_id is null;

-- ── 2) Eventos do calendário da app ────────────────────────────────────
do $$ begin
  create type public.calendar_event_kind as enum ('bloqueio', 'marcacao');
exception when duplicate_object then null; end $$;

create table if not exists public.calendar_events (
  id               uuid primary key default gen_random_uuid(),
  owner_id         uuid not null references public.profiles (id) on delete cascade,
  kind             public.calendar_event_kind not null default 'bloqueio',
  title            text not null check (length(trim(title)) between 1 and 160),
  notes            text check (length(notes) <= 2000),
  location         text check (length(location) <= 300),
  client_id        uuid references public.clients (id) on delete set null,
  starts_at        timestamptz not null,
  ends_at          timestamptz not null,
  all_day          boolean not null default false,
  -- Sincronização com o Google (geridos pelo servidor)
  google_event_id  text,
  google_owner_id  uuid references public.profiles (id) on delete set null, -- conta Google onde o evento está
  google_synced_at timestamptz,
  google_dirty     boolean not null default true,                         -- alterado na app, por enviar ao Google
  created_by       uuid references public.profiles (id) on delete set null default auth.uid(),
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now(),
  check (ends_at > starts_at),
  check (ends_at - starts_at <= interval '120 days')
);
create index if not exists calendar_events_owner_idx on public.calendar_events (owner_id, starts_at);
create index if not exists calendar_events_range_idx on public.calendar_events (starts_at, ends_at);
create unique index if not exists calendar_events_google_idx on public.calendar_events (google_owner_id, google_event_id) where google_event_id is not null;

-- Qualquer alteração feita na app (e não pela sincronização) fica marcada para enviar ao Google
create or replace function public.calendar_event_mark_dirty() returns trigger
language plpgsql as $$
begin
  if new.google_synced_at is not distinct from old.google_synced_at and (
       new.title is distinct from old.title or new.notes is distinct from old.notes
    or new.location is distinct from old.location or new.starts_at is distinct from old.starts_at
    or new.ends_at is distinct from old.ends_at or new.all_day is distinct from old.all_day
    or new.kind is distinct from old.kind or new.owner_id is distinct from old.owner_id) then
    new.google_dirty := true;
  end if;
  return new;
end $$;

drop trigger if exists calendar_events_dirty on public.calendar_events;
create trigger calendar_events_dirty before update on public.calendar_events
  for each row execute function public.calendar_event_mark_dirty();
drop trigger if exists calendar_events_updated_at on public.calendar_events;
create trigger calendar_events_updated_at before update on public.calendar_events
  for each row execute function public.touch_updated_at();
drop trigger if exists audit_calendar_events on public.calendar_events;
create trigger audit_calendar_events after insert or update or delete on public.calendar_events
  for each row execute function public.audit_row();

alter table public.calendar_events enable row level security;
drop policy if exists "ver calendário da equipa" on public.calendar_events;
create policy "ver calendário da equipa" on public.calendar_events for select to authenticated
  using ((select public.is_member()));
-- Cada pessoa gere os seus eventos; um sócio gere os de toda a equipa
drop policy if exists "criar eventos" on public.calendar_events;
create policy "criar eventos" on public.calendar_events for insert to authenticated
  with check ((select public.is_member()) and (owner_id = (select auth.uid()) or (select public."current_role"()) = 'socio'));
drop policy if exists "editar eventos" on public.calendar_events;
create policy "editar eventos" on public.calendar_events for update to authenticated
  using (owner_id = (select auth.uid()) or (select public."current_role"()) = 'socio')
  with check ((select public.is_member()) and (owner_id = (select auth.uid()) or (select public."current_role"()) = 'socio'));
drop policy if exists "apagar eventos" on public.calendar_events;
create policy "apagar eventos" on public.calendar_events for delete to authenticated
  using (owner_id = (select auth.uid()) or (select public."current_role"()) = 'socio');

revoke all on public.calendar_events from anon, authenticated, service_role;
grant select, insert, update, delete on public.calendar_events to authenticated, service_role;

-- Os dias bloqueados antigos passam para o calendário do dono da agenda
do $$
declare o uuid := (select owner_id from public.booking_settings where id = 1);
begin
  if o is not null then
    insert into public.calendar_events (owner_id, kind, title, starts_at, ends_at, all_day, created_by)
    select o, 'bloqueio', coalesce(nullif(trim(b.reason), ''), 'Dia sem marcações'),
           b.day::timestamp at time zone 'Europe/Lisbon', (b.day + 1)::timestamp at time zone 'Europe/Lisbon', true, null
    from public.booking_blocked b
    where b.day >= (now() at time zone 'Europe/Lisbon')::date
      and not exists (select 1 from public.calendar_events e
                      where e.owner_id = o and e.all_day and e.starts_at = b.day::timestamp at time zone 'Europe/Lisbon');
    delete from public.booking_blocked;
  end if;
end $$;

-- ── 3) Google Calendar ─────────────────────────────────────────────────
-- Ligação de cada utilizador. Sem acesso pelo browser: só o servidor (service_role) lê e escreve.
create table if not exists public.google_accounts (
  user_id             uuid primary key references public.profiles (id) on delete cascade,
  google_email        text,
  refresh_token_enc   text not null,           -- cifrado no servidor (AES-256-GCM)
  calendar_id         text not null default 'primary',
  channel_id          text,                    -- avisos de alterações do Google (push)
  channel_resource_id text,
  channel_token       text,
  channel_expires_at  timestamptz,
  last_synced_at      timestamptz,
  sync_started_at     timestamptz,             -- evita duas sincronizações ao mesmo tempo
  last_error          text,
  connected_at        timestamptz not null default now()
);
alter table public.google_accounts add column if not exists sync_started_at timestamptz;
alter table public.google_accounts enable row level security;
revoke all on public.google_accounts from anon, authenticated, service_role;
grant select, insert, update, delete on public.google_accounts to service_role;

-- Eventos importados do Google (os criados pela app não são importados: já estão em calendar_events/bookings)
create table if not exists public.google_events (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null references public.profiles (id) on delete cascade,
  google_id  text not null,
  title      text not null default '',
  location   text,
  starts_at  timestamptz not null,
  ends_at    timestamptz not null,
  all_day    boolean not null default false,
  busy       boolean not null default true,     -- «Ocupado» no Google e não recusado
  html_link  text,
  synced_at  timestamptz not null default now(),
  unique (user_id, google_id)
);
create index if not exists google_events_user_idx on public.google_events (user_id, starts_at);
alter table public.google_events enable row level security;
drop policy if exists "ver os meus eventos do google" on public.google_events;
create policy "ver os meus eventos do google" on public.google_events for select to authenticated
  using (user_id = (select auth.uid()));
revoke all on public.google_events from anon, authenticated, service_role;
grant select on public.google_events to authenticated;
grant select, insert, update, delete on public.google_events to service_role;

-- Estado da minha ligação (sem o token)
create or replace function public.calendar_my_google()
returns table (google_email text, connected_at timestamptz, last_synced_at timestamptz, last_error text)
language sql stable security definer set search_path = public as $$
  select g.google_email, g.connected_at, g.last_synced_at, g.last_error
  from public.google_accounts g where g.user_id = auth.uid();
$$;

-- Que membros têm o Google ligado (para o calendário mostrar quem sincroniza)
create or replace function public.calendar_google_members() returns setof uuid
language sql stable security definer set search_path = public as $$
  select user_id from public.google_accounts where public.is_member();
$$;

-- Consultas pagas no Google do dono da agenda
alter table public.bookings add column if not exists google_event_id  text;
alter table public.bookings add column if not exists google_owner_id  uuid references public.profiles (id) on delete set null;
alter table public.bookings add column if not exists google_synced_at timestamptz;

-- Dono da agenda (servidor)
create or replace function public.calendar_agenda_owner() returns uuid
language sql stable security definer set search_path = public as $$
  select owner_id from public.booking_settings where id = 1;
$$;

-- Consultas a enviar ao Google (novas, alteradas, mudadas de dono) e a retirar (canceladas)
create or replace function public.calendar_bookings_to_sync(p_owner uuid)
returns table (id uuid, reference text, name text, mode public.booking_mode, status public.booking_status,
               starts_at timestamptz, ends_at timestamptz, address text,
               google_event_id text, google_owner_id uuid, remove boolean)
language sql stable security definer set search_path = public as $$
  select b.id, b.reference, b.name, b.mode, b.status, b.starts_at, b.ends_at, s.address,
         b.google_event_id, b.google_owner_id,
         (b.status not in ('pago', 'conflito') or s.owner_id is distinct from p_owner) as remove
  from public.bookings b cross join public.booking_settings s
  where s.id = 1 and b.starts_at is not null and b.ends_at > now() - interval '30 days'
    and (
      -- por enviar ou alterada desde o último envio
      (b.status in ('pago', 'conflito') and p_owner = s.owner_id
        and (b.google_event_id is null or b.google_owner_id is distinct from p_owner or b.google_synced_at is null or b.google_synced_at < b.updated_at))
      -- já no Google desta pessoa mas cancelada ou o dono da agenda mudou
      or (b.google_event_id is not null and b.google_owner_id = p_owner
        and (b.status not in ('pago', 'conflito') or s.owner_id is distinct from p_owner))
    )
  order by b.starts_at
  limit 200;
$$;

create or replace function public.calendar_booking_set_google(p_id uuid, p_event text, p_owner uuid) returns void
language sql security definer set search_path = public as $$
  update public.bookings set google_event_id = p_event, google_owner_id = case when p_event is null then null else p_owner end,
                             google_synced_at = now()
  where id = p_id;
$$;

revoke execute on function public.calendar_my_google(), public.calendar_google_members(), public.calendar_agenda_owner(),
  public.calendar_bookings_to_sync(uuid), public.calendar_booking_set_google(uuid, text, uuid)
from public, anon, authenticated, service_role;
grant execute on function public.calendar_my_google(), public.calendar_google_members(), public.calendar_agenda_owner() to authenticated;
grant execute on function public.calendar_agenda_owner(), public.calendar_bookings_to_sync(uuid),
  public.calendar_booking_set_google(uuid, text, uuid) to service_role;

-- ── 4) Vagas do site ───────────────────────────────────────────────────
-- Igual à versão anterior, mais: bloqueios e marcações manuais do dono da agenda e eventos «ocupado» do seu Google
create or replace function public.booking_slots(p_from date, p_to date, p_ignore uuid default null)
returns table (starts_at timestamptz, day text, hour text)
language sql stable security definer set search_path = public as $$
  with s as (select * from public.booking_settings where id = 1),
  today as (select (now() at time zone 'Europe/Lisbon')::date as d),
  days as (
    select g::date as day
    from s, today, generate_series(greatest(p_from, today.d), least(p_to, today.d + s.max_days_ahead), interval '1 day') g
    where s.enabled and p_to - p_from <= 62
  ),
  cand as (
    select (gs at time zone 'Europe/Lisbon') as st
    from days
    join public.booking_hours h on h.weekday = extract(isodow from days.day)
    cross join s
    cross join lateral generate_series(
      days.day + h.start_time,
      days.day + h.end_time - make_interval(mins => s.duration_min),
      make_interval(mins => s.step_min)) gs
    where not exists (select 1 from public.booking_blocked b where b.day = days.day)
  )
  select distinct c.st,
         to_char(c.st at time zone 'Europe/Lisbon', 'YYYY-MM-DD'),
         to_char(c.st at time zone 'Europe/Lisbon', 'HH24:MI')
  from cand c, s
  where c.st >= now() + make_interval(hours => s.min_notice_hours)
    and not exists (
      select 1 from public.bookings b
      where b.id is distinct from p_ignore
        and (b.status = 'pago' or (b.status = 'pendente' and b.hold_until > now()))
        and tstzrange(b.starts_at, b.ends_at) && tstzrange(c.st, c.st + make_interval(mins => s.duration_min)))
    and not exists (
      select 1 from public.calendar_events e
      where e.owner_id = s.owner_id
        and tstzrange(e.starts_at, e.ends_at) && tstzrange(c.st, c.st + make_interval(mins => s.duration_min)))
    and not exists (
      select 1 from public.google_events g
      where g.user_id = s.owner_id and g.busy
        and tstzrange(g.starts_at, g.ends_at) && tstzrange(c.st, c.st + make_interval(mins => s.duration_min)))
  order by 1;
$$;

-- Verificação
select (select p.full_name from public.profiles p join public.booking_settings s on s.owner_id = p.id where s.id = 1) as dono_da_agenda,
       (select count(*) from public.calendar_events where kind = 'bloqueio') as bloqueios,
       (select count(*) from public.booking_blocked) as dias_bloqueados_antigos;
