-- Faturação · Por faturar: casos concluídos de cada cliente (para a barra concluídos/total, como em Clientes)
-- Acrescenta a coluna cases_done no fim da vista (o resto fica igual à 0035).

create or replace view public.unbilled_by_client with (security_invoker = true) as
select c.id as client_id, c.name as client_name,
  count(*)::int                    as entries,
  coalesce(sum(e.minutes), 0)::int as minutes,
  coalesce(sum(e.amount), 0)       as amount,
  c.number                         as client_number,
  count(distinct e.case_id)::int   as cases,
  count(distinct e.task_id)::int   as tasks_total,
  count(distinct e.task_id) filter (where t.status = 'concluida')::int as tasks_ready,
  count(*) filter (where e.task_id is null or t.status = 'concluida')::int as ready_entries,
  coalesce(sum(e.amount) filter (where e.task_id is null or t.status = 'concluida'), 0) as ready_amount,
  count(distinct e.case_id) filter (where k.status = 'fechado')::int as cases_done
from public.time_entries e
join public.cases k on k.id = e.case_id
join public.clients c on c.id = k.client_id
left join public.tasks t on t.id = e.task_id
where e.status = 'por_faturar' and e.billable and e.ended_at is not null
group by c.id, c.name, c.number;
