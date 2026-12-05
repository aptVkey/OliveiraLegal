import 'server-only'
import type Stripe from 'stripe'
import { createAdminClient } from '@/lib/supabase/admin'
import { CHECKOUT_BRAND_VERSION, stripe, stripeMode } from '@/lib/booking/server'
import { isOnlinePaymentReady } from './links'

const SESSION = /^cs_(test|live)_[A-Za-z0-9]+$/
// Sessão criada com as chaves atuais? (ao passar de teste para produção, as sessões de teste guardadas são ignoradas)
const sameMode = (id: string) => id.startsWith(stripeMode === 'produção' ? 'cs_live_' : 'cs_test_')
// Estados de um pagamento ainda por concluir (p. ex. referência Multibanco gerada mas por pagar)
const PENDING: Stripe.PaymentIntent.Status[] = ['requires_action', 'processing']
const CANCELLABLE: Stripe.PaymentIntent.Status[] = ['requires_action', 'requires_payment_method', 'requires_confirmation', 'requires_capture']

type Recorded = 'paga' | 'ja_registado' | 'reembolsado'

export type FeeNotePaymentState = {
  number: string; status: string; paid_at: string | null; checkout_session_id: string | null; stripe_payment_intent: string | null
}

// Estado de pagamento da nota. O servidor não lê as tabelas diretamente: usa a função da base de dados.
// Devolve null se a nota não existir; lança erro se a leitura falhar.
export async function feeNotePaymentState(noteId: string): Promise<FeeNotePaymentState | null> {
  const { data, error } = await createAdminClient().rpc('fee_note_payment_state', { p_invoice: noteId })
  if (error) throw new Error(`fee_note_payment_state: ${error.message}`)
  return ((data as FeeNotePaymentState[] | null) ?? [])[0] ?? null
}

// Regista no backoffice um pagamento do Stripe de uma nota (webhook ou confirmação no Stripe).
// Uma nota só recebe UM pagamento: se já estiver paga por outro meio ou outro pagamento, anulada ou apagada,
// este pagamento é reembolsado na totalidade e fica na linha do tempo da nota.
// Lança erro se a base de dados ou o reembolso falharem (o webhook responde 500 e o Stripe tenta de novo).
export async function recordFeeNoteStripePayment(p: {
  noteId: string; session: string | null; paymentIntent: string | null; amount: number | null; number?: string | null
}): Promise<Recorded> {
  const db = createAdminClient()
  const { data: marked, error } = await db.rpc('fee_note_mark_paid', {
    p_invoice: p.noteId, p_session: p.session ?? '', p_payment_intent: p.paymentIntent ?? '', p_amount: p.amount ?? 0,
  })
  if (error) throw new Error(`fee_note_mark_paid: ${error.message}`)
  if (marked) {
    await closeFeeNoteCheckout(p.noteId, p.session)
    return 'paga'
  }
  const inv = await feeNotePaymentState(p.noteId)
  // O mesmo pagamento a chegar outra vez (webhook repetido ou já confirmado ao voltar do Stripe)
  if (!p.paymentIntent || inv?.stripe_payment_intent === p.paymentIntent) return 'ja_registado'
  const created = await refundExtraPayment(p.paymentIntent, p.noteId, inv?.number ?? p.number ?? '')
  if (created && inv) await db.rpc('fee_note_log_duplicate', { p_invoice: p.noteId })
  console.warn('[nota pagamento] pagamento a mais reembolsado', p.noteId, p.paymentIntent)
  return 'reembolsado'
}

// Reembolso total de um pagamento a mais. Idempotente: devolve false se já tinha sido reembolsado.
async function refundExtraPayment(paymentIntent: string, noteId: string, number: string): Promise<boolean> {
  const s = stripe()
  const existing = await s.refunds.list({ payment_intent: paymentIntent, limit: 10 })
  if (existing.data.some(r => r.status !== 'failed' && r.status !== 'canceled')) return false
  try {
    await s.refunds.create(
      { payment_intent: paymentIntent, reason: 'duplicate', metadata: { fee_note_id: noteId, number } },
      { idempotencyKey: `nota-reembolso-${paymentIntent}` },
    )
    return true
  } catch (e) {
    if ((e as { code?: string }).code === 'charge_already_refunded') return false
    throw e
  }
}

// Fecha no Stripe a sessão de pagamento em aberto da nota, para que o link deixe de aceitar pagamentos:
// quando a nota fica paga (online ou à mão) ou é anulada. Uma referência Multibanco por pagar é cancelada.
// Nunca lança erro (um pagamento que ainda assim chegue é reembolsado por recordFeeNoteStripePayment).
export async function closeFeeNoteCheckout(noteId: string, keepSession?: string | null): Promise<void> {
  if (!isOnlinePaymentReady) return
  try {
    const id = (await feeNotePaymentState(noteId))?.checkout_session_id
    if (!id || id === keepSession || !sameMode(id)) return
    const s = await stripe().checkout.sessions.retrieve(id, { expand: ['payment_intent'] })
    if (s.status === 'open') { await stripe().checkout.sessions.expire(id); return }
    const pi = typeof s.payment_intent === 'object' ? s.payment_intent : null
    if (s.status === 'complete' && s.payment_status === 'unpaid' && pi && CANCELLABLE.includes(pi.status)) {
      await stripe().paymentIntents.cancel(pi.id)
    }
  } catch (e) {
    console.error('[nota fechar pagamento]', e)
  }
}

// Estado da sessão de pagamento guardada na nota, para o link de pagamento decidir o que fazer
export async function currentCheckout(sessionId: string | null): Promise<
  { kind: 'aberta'; url: string } | { kind: 'paga'; id: string } | { kind: 'pendente' } | { kind: 'nenhuma' }
> {
  if (!sessionId || !SESSION.test(sessionId) || !sameMode(sessionId)) return { kind: 'nenhuma' }
  let s: Stripe.Checkout.Session
  try {
    s = await stripe().checkout.sessions.retrieve(sessionId, { expand: ['payment_intent'] })
  } catch (e) {
    // Sessão que já não existe nesta conta: cria-se uma nova
    if ((e as { code?: string }).code === 'resource_missing') return { kind: 'nenhuma' }
    throw e
  }
  if (s.status === 'open' && s.url) {
    if (s.metadata?.brand === CHECKOUT_BRAND_VERSION) return { kind: 'aberta', url: s.url }
    // Pagamento aberto com o aspeto antigo: fecha-se e o link cria um novo, já com a marca atual
    await stripe().checkout.sessions.expire(s.id).catch(e => console.error('[nota pagar] expirar antiga', e))
    return { kind: 'nenhuma' }
  }
  if (s.status === 'complete' && s.payment_status === 'paid') return { kind: 'paga', id: s.id }
  const pi = typeof s.payment_intent === 'object' ? s.payment_intent : null
  if (s.status === 'complete' && pi && PENDING.includes(pi.status)) return { kind: 'pendente' }
  return { kind: 'nenhuma' }
}

// Confirmação do pagamento diretamente no Stripe, para além do webhook.
// Se o webhook falhar ou se atrasar, a nota passa a "Paga" quando o cliente volta do Stripe
// (com o id da sessão) ou quando a nota é aberta no backoffice depois de um pagamento iniciado.
// Só marca a nota como paga se o Stripe disser que está paga e se o pagamento for desta nota.
export async function syncFeeNotePayment(noteId: string, sessionId?: string | null): Promise<boolean> {
  if (!isOnlinePaymentReady) return false
  try {
    let session: Stripe.Checkout.Session | null = null
    let pi: Stripe.PaymentIntent | null = null
    if (sessionId) {
      if (!SESSION.test(sessionId)) return false
      session = await stripe().checkout.sessions.retrieve(sessionId)
      if (session.metadata?.fee_note_id !== noteId || session.payment_status !== 'paid') return false
    } else {
      // Ignora pagamentos já reembolsados (p. ex. um pagamento a mais)
      const found = await stripe().paymentIntents.search({
        query: `metadata['fee_note_id']:'${noteId}' AND status:'succeeded'`, limit: 10, expand: ['data.latest_charge'],
      })
      pi = found.data.find(x => {
        const charge = typeof x.latest_charge === 'object' ? x.latest_charge : null
        return x.metadata?.fee_note_id === noteId && !(charge && charge.amount_refunded > 0)
      }) ?? null
      if (!pi) return false
      session = (await stripe().checkout.sessions.list({ payment_intent: pi.id, limit: 1 })).data[0] ?? null
    }
    const piId = pi?.id ?? (typeof session?.payment_intent === 'string' ? session.payment_intent : session?.payment_intent?.id ?? null)
    const amount = session?.amount_total ?? pi?.amount_received ?? null
    return (await recordFeeNoteStripePayment({ noteId, session: session?.id ?? null, paymentIntent: piId, amount })) === 'paga'
  } catch (e) {
    console.error('[nota pagamento]', e)
    return false
  }
}
