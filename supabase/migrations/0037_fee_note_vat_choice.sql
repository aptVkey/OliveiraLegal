-- Nota de honorários: a taxa de IVA escolhe-se ao criar a nota.
-- p_vat vazio → usa a taxa do modelo (Faturação › Configurar modelo).

drop function if exists public.create_fee_note(uuid, uuid[], uuid[], text);

create or replace function public.create_fee_note(p_client uuid, p_tasks uuid[], p_cases uuid[], p_notes text default null, p_vat numeric default null)
returns uuid
language plpgsql security definer set search_path = public as $$
declare
  inv uuid;
  tot numeric;
  n   int;
  vat numeric;
  pend text;
begin
  if not public.is_manager() then raise exception 'Sem permissão para faturar'; end if;
  if p_vat is not null and (p_vat < 0 or p_vat > 100) then raise exception 'Taxa de IVA inválida'; end if;

  select string_agg(coalesce(t.reference || ' ', '') || t.title, ', ' order by t.reference) into pend
  from public.tasks t where t.id = any (coalesce(p_tasks, '{}')) and t.status <> 'concluida';
  if pend is not null then
    raise exception 'Só pode faturar tarefas concluídas. Por concluir: %', left(pend, 300);
  end if;

  vat := p_vat;
  if vat is null then select vat_rate into vat from public.billing_template where id = 1; end if;

  insert into public.invoices (client_id, number, notes, vat_rate)
  values (p_client, 'NH-' || to_char(current_date, 'YYYY') || '-' || lpad(nextval('public.invoice_seq')::text, 4, '0'),
          nullif(trim(p_notes), ''), coalesce(vat, 0))
  returning id into inv;

  update public.time_entries e set status = 'faturado', invoice_id = inv
  from public.cases k
  where k.id = e.case_id and k.client_id = p_client
    and e.status = 'por_faturar' and e.ended_at is not null
    and ((e.task_id is not null and e.task_id = any (coalesce(p_tasks, '{}'))
          and exists (select 1 from public.tasks t where t.id = e.task_id and t.status = 'concluida'))
      or (e.task_id is null and e.case_id = any (coalesce(p_cases, '{}'))));
  get diagnostics n = row_count;
  if n = 0 then raise exception 'Escolha pelo menos uma tarefa concluída com tempo por faturar'; end if;

  select coalesce(sum(amount), 0) into tot from public.time_entries where invoice_id = inv;
  update public.invoices set total = tot where id = inv;
  return inv;
end $$;

revoke execute on function public.create_fee_note(uuid, uuid[], uuid[], text, numeric) from public, anon;
grant execute on function public.create_fee_note(uuid, uuid[], uuid[], text, numeric) to authenticated;
