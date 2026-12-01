import 'server-only'
import { stripe } from './server'

// Reembolso total do pagamento de uma marcação. Idempotente: se já existir um reembolso, devolve-o.
export async function refundPayment(paymentIntent: string, bookingId: string, reference: string): Promise<string> {
  const s = stripe()
  const existing = await s.refunds.list({ payment_intent: paymentIntent, limit: 10 })
  const done = existing.data.find(r => r.status !== 'failed' && r.status !== 'canceled')
  if (done) return done.id
  try {
    const r = await s.refunds.create({
      payment_intent: paymentIntent,
      reason: 'requested_by_customer',
      metadata: { booking_id: bookingId, reference },
    })
    return r.id
  } catch (e) {
    if ((e as { code?: string }).code === 'charge_already_refunded') {
      const again = await s.refunds.list({ payment_intent: paymentIntent, limit: 1 })
      if (again.data[0]) return again.data[0].id
    }
    throw e
  }
}
