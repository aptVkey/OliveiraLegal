-- O servidor (service_role) não tem acesso direto às tabelas: só a funções da base de dados.
-- O link de pagamento e o webhook leem o estado de pagamento da nota através desta função.
create or replace function public.fee_note_payment_state(p_invoice uuid)
returns table (number text, status public.invoice_status, paid_at timestamptz, checkout_session_id text, stripe_payment_intent text)
language sql stable security definer set search_path = public as $$
  select i.number, i.status, i.paid_at, i.checkout_session_id, i.stripe_payment_intent
  from public.invoices i where i.id = p_invoice
$$;

revoke execute on function public.fee_note_payment_state(uuid) from public, anon, authenticated;
grant execute on function public.fee_note_payment_state(uuid) to service_role;
