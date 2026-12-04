-- Notas de honorários: pagamento registado à mão (transferência, numerário, MB WAY, outro)
-- • A nota passa a "Paga" tal como num pagamento online pelo Stripe.
-- • Fica registado o meio de pagamento, quem o registou e a data; aparece na linha do tempo.
-- • Um pagamento registado à mão pode ser desfeito (engano); um pagamento pelo Stripe não.

alter table public.invoices
  add column if not exists paid_method text check (paid_method in ('stripe', 'transferencia', 'numerario', 'mbway', 'outro')),
  add column if not exists paid_by uuid references public.profiles (id) on delete set null;
update public.invoices set paid_method = 'stripe' where paid_at is not null and paid_method is null;

alter table public.fee_note_events drop constraint if exists fee_note_events_kind_check;
alter table public.fee_note_events add constraint fee_note_events_kind_check
  check (kind in ('enviada', 'email_aberto', 'visualizada', 'pdf_descarregado', 'pagamento_iniciado', 'paga', 'pagamento_anulado'));

-- Pagamento online (webhook do Stripe ou confirmação no Stripe): agora guarda também o meio
create or replace function public.fee_note_mark_paid(p_invoice uuid, p_session text, p_payment_intent text, p_amount int) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  update public.invoices set paid_at = now(), paid_amount = round(coalesce(p_amount, 0) / 100.0, 2), paid_method = 'stripe', paid_by = null,
    stripe_session_id = nullif(p_session, ''), stripe_payment_intent = nullif(p_payment_intent, '')
  where id = p_invoice and paid_at is null;
  if not found then return false; end if;
  insert into public.fee_note_events (invoice_id, kind, origin) values (p_invoice, 'paga', 'stripe');
  return true;
end $$;

-- Registar um pagamento recebido fora do Stripe
create or replace function public.mark_fee_note_paid(p_invoice uuid, p_method text, p_date date, p_amount numeric) returns void
language plpgsql security definer set search_path = public as $$
declare inv public.invoices;
begin
  if not public.is_manager() then raise exception 'Sem permissão para faturar'; end if;
  if p_method is null or p_method not in ('transferencia', 'numerario', 'mbway', 'outro') then raise exception 'Escolha o meio de pagamento'; end if;
  if p_amount is null or p_amount <= 0 then raise exception 'Indique o valor recebido'; end if;
  if p_date is null or p_date > (now() at time zone 'Europe/Lisbon')::date then raise exception 'A data do pagamento não pode ser no futuro'; end if;
  select * into inv from public.invoices where id = p_invoice for update;
  if not found then raise exception 'Nota não encontrada'; end if;
  if inv.status = 'anulada' then raise exception 'Esta nota está anulada'; end if;
  if inv.paid_at is not null then raise exception 'Esta nota já está paga'; end if;
  update public.invoices set
    paid_at = case when p_date = (now() at time zone 'Europe/Lisbon')::date then now()
                   else (p_date + time '12:00') at time zone 'Europe/Lisbon' end,
    paid_amount = round(p_amount, 2), paid_method = p_method, paid_by = auth.uid()
  where id = p_invoice;
  insert into public.fee_note_events (invoice_id, kind, origin) values (p_invoice, 'paga', p_method);
end $$;

-- Desfazer um pagamento registado à mão (os pagamentos pelo Stripe não se desfazem aqui)
create or replace function public.undo_fee_note_payment(p_invoice uuid) returns void
language plpgsql security definer set search_path = public as $$
declare m text;
begin
  if not public.is_manager() then raise exception 'Sem permissão para faturar'; end if;
  select paid_method into m from public.invoices where id = p_invoice and paid_at is not null for update;
  if not found then raise exception 'Esta nota não está paga'; end if;
  if m = 'stripe' then raise exception 'Um pagamento online pelo Stripe não pode ser desfeito aqui'; end if;
  update public.invoices set paid_at = null, paid_amount = null, paid_method = null, paid_by = null where id = p_invoice;
  insert into public.fee_note_events (invoice_id, kind, origin) values (p_invoice, 'pagamento_anulado', m);
end $$;

-- Uma nota paga não pode ser anulada
create or replace function public.cancel_pre_invoice(p_invoice uuid) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_manager() then raise exception 'Sem permissão para faturar'; end if;
  if (select status from public.invoices where id = p_invoice) = 'emitida' then
    raise exception 'Uma nota com fatura emitida não pode ser anulada aqui';
  end if;
  if (select paid_at from public.invoices where id = p_invoice) is not null then
    raise exception 'Esta nota já está paga: não pode ser anulada';
  end if;
  update public.time_entries set status = 'por_faturar', invoice_id = null where invoice_id = p_invoice;
  update public.invoices set status = 'anulada' where id = p_invoice;
end $$;

revoke execute on function public.fee_note_mark_paid(uuid, text, text, int) from public, anon, authenticated;
grant execute on function public.fee_note_mark_paid(uuid, text, text, int) to service_role;
revoke execute on function public.mark_fee_note_paid(uuid, text, date, numeric), public.undo_fee_note_payment(uuid) from public, anon;
grant execute on function public.mark_fee_note_paid(uuid, text, date, numeric), public.undo_fee_note_payment(uuid) to authenticated;
