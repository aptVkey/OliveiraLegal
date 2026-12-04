import 'server-only'
import type Stripe from 'stripe'
import { createAdminClient } from '@/lib/supabase/admin'
import { stripe } from '@/lib/booking/server'
import { isOnlinePaymentReady } from './links'

const SESSION = /^cs_(test|live)_[A-Za-z0-9]+$/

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
      const found = await stripe().paymentIntents.search({ query: `metadata['fee_note_id']:'${noteId}' AND status:'succeeded'`, limit: 1 })
      pi = found.data[0] ?? null
      if (!pi || pi.metadata?.fee_note_id !== noteId) return false
      session = (await stripe().checkout.sessions.list({ payment_intent: pi.id, limit: 1 })).data[0] ?? null
    }
    const piId = pi?.id ?? (typeof session?.payment_intent === 'string' ? session.payment_intent : session?.payment_intent?.id ?? null)
    const amount = session?.amount_total ?? pi?.amount_received ?? null
    const { error } = await createAdminClient().rpc('fee_note_mark_paid', {
      p_invoice: noteId, p_session: session?.id ?? '', p_payment_intent: piId ?? '', p_amount: amount ?? 0,
    })
    if (error) { console.error('[nota pagamento]', error); return false }
    return true
  } catch (e) {
    console.error('[nota pagamento]', e)
    return false
  }
}
