-- Desempenho das listas e do painel.
-- As vistas e funções são security_invoker: cada utilizador só vê e soma o que as regras (RLS) já lhe permitem.

-- ── Índices ───────────────────────────────────────────────────────────
-- Tarefas em aberto de cada responsável, por prazo (Painel, Tarefas, filtros de prazo)
create index if not exists tasks_open_assignee_due_idx on public.tasks (assignee_id, due_date)
  where status not in ('concluida', 'cancelada');
create index if not exists tasks_open_due_idx on public.tasks (due_date)
  where status not in ('concluida', 'cancelada');
-- Tempo por faturar (Painel, Faturação, totais)
create index if not exists time_entries_unbilled_idx on public.time_entries (case_id)
  where status = 'por_faturar' and billable and ended_at is not null;
-- Listas de clientes e casos
create index if not exists clients_archived_number_idx on public.clients (archived, number);
create index if not exists cases_status_client_idx on public.cases (status, client_id, client_seq);

-- ── Lista de clientes (com totais), ordenável e paginável na base de dados ──
create or replace view public.client_list with (security_invoker = true) as
select c.id, c.number, c.kind, c.name, c.nif, c.email, c.phone, c.rgpd_consent, c.archived, c.responsible_id,
  p.full_name                              as responsible_name,
  coalesce(t.cases_total, 0)               as cases_total,
  coalesce(t.cases_open, 0)                as cases_open,
  coalesce(t.billable_minutes, 0)          as billable_minutes,
  coalesce(t.nonbillable_minutes, 0)       as nonbillable_minutes,
  coalesce(t.amount, 0)                    as amount,
  coalesce(t.cost, 0)                      as cost,
  coalesce(t.unbilled, 0)                  as unbilled,
  coalesce(t.amount, 0) - coalesce(t.unbilled, 0) as billed
from public.clients c
left join public.client_totals t on t.client_id = c.id
left join public.profiles p on p.id = c.responsible_id;

-- ── Lista de casos, ordenável pela Ref. (nº do cliente, nº do caso) ──────
create or replace view public.case_list with (security_invoker = true) as
select k.id, k.reference, k.client_seq, k.title, k.status, k.opened_at, k.opposing_party,
  k.client_id, c.name as client_name, c.number as client_number,
  a.name as area_name,
  k.responsible_id, p.full_name as responsible_name
from public.cases k
join public.clients c on c.id = k.client_id
left join public.practice_areas a on a.id = k.area_id
left join public.profiles p on p.id = k.responsible_id;

-- ── Por faturar, por cliente (Faturação e Painel) ────────────────────────
create or replace view public.unbilled_by_client with (security_invoker = true) as
select c.id as client_id, c.name as client_name,
  count(*)::int                    as entries,
  coalesce(sum(e.minutes), 0)::int as minutes,
  coalesce(sum(e.amount), 0)       as amount
from public.time_entries e
join public.cases k on k.id = e.case_id
join public.clients c on c.id = k.client_id
where e.status = 'por_faturar' and e.billable and e.ended_at is not null
group by c.id, c.name;

-- ── Contagens dos filtros de prazo numa só consulta (datas de Lisboa) ────
create or replace function public.task_due_counts(p_mine boolean, p_closed boolean)
returns table (todas int, atraso int, hoje int, amanha int, semana int)
language sql stable security invoker set search_path = public as $$
  with d as (select (now() at time zone 'Europe/Lisbon')::date as today)
  select count(*)::int,
    count(*) filter (where t.due_date < d.today)::int,
    count(*) filter (where t.due_date = d.today)::int,
    count(*) filter (where t.due_date = d.today + 1)::int,
    count(*) filter (where t.due_date between d.today and d.today + 7)::int
  from public.tasks t, d
  where (not p_mine or t.assignee_id = auth.uid())
    and (case when p_closed then t.status in ('concluida', 'cancelada') else t.status not in ('concluida', 'cancelada') end)
$$;

-- ── Painel com filtro de prazo: resumo das minhas tarefas desse filtro ───
create or replace function public.my_due_focus(p_filter text)
returns table (tasks int, high int, cases int, clients int, unbilled numeric, unbilled_minutes int)
language sql stable security invoker set search_path = public as $$
  with d as (select (now() at time zone 'Europe/Lisbon')::date as today),
  t as (
    select t.id, t.priority, t.case_id
    from public.tasks t, d
    where t.assignee_id = auth.uid() and t.status not in ('concluida', 'cancelada')
      and case p_filter
        when 'atraso' then t.due_date < d.today
        when 'hoje'   then t.due_date = d.today
        when 'amanha' then t.due_date = d.today + 1
        when 'semana' then t.due_date between d.today and d.today + 7
        else true end
  ),
  ks as (select distinct case_id from t where case_id is not null),
  u as (
    select coalesce(sum(e.amount), 0) as amount, coalesce(sum(e.minutes), 0)::int as minutes
    from public.time_entries e join ks on ks.case_id = e.case_id
    where e.status = 'por_faturar' and e.billable and e.ended_at is not null
  )
  select (select count(*) from t)::int,
    (select count(*) from t where priority = 'alta')::int,
    (select count(*) from ks)::int,
    (select count(distinct k.client_id) from public.cases k join ks on ks.case_id = k.id)::int,
    u.amount, u.minutes
  from u
$$;

revoke all on public.client_list, public.case_list, public.unbilled_by_client from anon;
grant select on public.client_list, public.case_list, public.unbilled_by_client to authenticated;
revoke execute on function public.task_due_counts(boolean, boolean), public.my_due_focus(text) from public, anon;
grant execute on function public.task_due_counts(boolean, boolean), public.my_due_focus(text) to authenticated;
