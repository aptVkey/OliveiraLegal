-- Uma nota de honorários só pode ser paga UMA vez.
-- • Cada nota tem no máximo uma sessão de pagamento do Stripe em aberto (checkout_session_id):
--   clicar outra vez no link reabre essa mesma sessão em vez de criar outra.
-- • Quando a nota fica paga (Stripe ou à mão) ou é anulada, a sessão em aberto é fechada no Stripe (no servidor).
-- • Um pagamento que chegue a uma nota já paga ou anulada é reembolsado automaticamente e fica
--   na linha do tempo como "pagamento_duplicado".

alter table public.invoices add column if not exists checkout_session_id text;

alter table public.fee_note_events drop constraint if exists fee_note_events_kind_check;
alter table public.fee_note_events add constraint fee_note_events_kind_check
  check (kind in ('enviada', 'email_aberto', 'visualizada', 'pdf_descarregado', 'pagamento_iniciado', 'paga',
                  'pagamento_anulado', 'pagamento_duplicado'));

-- Guarda a sessão de pagamento da nota, só se ninguém a trocou entretanto (dois cliques ao mesmo tempo)
-- e só se a nota continua por pagar e não anulada.
create or replace function public.fee_note_claim_checkout(p_invoice uuid, p_old text, p_new text) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  update public.invoices set checkout_session_id = nullif(p_new, '')
  where id = p_invoice and paid_at is null and status <> 'anulada'
    and checkout_session_id is not distinct from nullif(p_old, '');
  return found;
end $$;

-- Pagamento online: nunca marca como paga uma nota anulada (o pagamento é reembolsado)
create or replace function public.fee_note_mark_paid(p_invoice uuid, p_session text, p_payment_intent text, p_amount int) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  update public.invoices set paid_at = now(), paid_amount = round(coalesce(p_amount, 0) / 100.0, 2), paid_method = 'stripe', paid_by = null,
    stripe_session_id = nullif(p_session, ''), stripe_payment_intent = nullif(p_payment_intent, '')
  where id = p_invoice and paid_at is null and status <> 'anulada';
  if not found then return false; end if;
  insert into public.fee_note_events (invoice_id, kind, origin) values (p_invoice, 'paga', 'stripe');
  return true;
end $$;

-- Pagamento a mais (nota já paga ou anulada) que foi reembolsado
create or replace function public.fee_note_log_duplicate(p_invoice uuid) returns void
language sql security definer set search_path = public as $$
  insert into public.fee_note_events (invoice_id, kind, origin)
  select id, 'pagamento_duplicado', 'stripe' from public.invoices where id = p_invoice;
$$;

revoke execute on function public.fee_note_claim_checkout(uuid, text, text), public.fee_note_log_duplicate(uuid),
  public.fee_note_mark_paid(uuid, text, text, int) from public, anon, authenticated;
grant execute on function public.fee_note_claim_checkout(uuid, text, text), public.fee_note_log_duplicate(uuid),
  public.fee_note_mark_paid(uuid, text, text, int) to service_role;
