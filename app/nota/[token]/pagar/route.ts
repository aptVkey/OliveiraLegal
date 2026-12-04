import { createAdminClient } from '@/lib/supabase/admin'
import { stripe } from '@/lib/booking/server'
import { loadPublicFeeNote } from '@/lib/billing/note'
import { isOnlinePaymentReady, noteUrl, originOf, SITE, TOKEN } from '@/lib/billing/links'

export const dynamic = 'force-dynamic'

const EMAIL = /^[^@\s]+@[^@\s]+\.[^@\s]+$/
const back = (token: string, q: string) => Response.redirect(`${SITE}/nota/${token}?${q}`, 303)

// Link de pagamento (e-mail, PDF e página): abre um Stripe Checkout novo com o valor da nota.
// O link nunca expira; cada clique cria uma sessão de pagamento válida por 24 h.
// A nota é marcada como paga pelo webhook do Stripe ou, ao voltar do pagamento, pela confirmação no Stripe.
export async function GET(req: Request, { params }: { params: Promise<{ token: string }> }) {
  const { token } = await params
  if (!TOKEN.test(token)) return new Response('Não encontrado', { status: 404 })
  if (!isOnlinePaymentReady) return back(token, 'pagamento=indisponivel')
  const db = createAdminClient()
  const data = await loadPublicFeeNote(db, token)
  if (!data) return new Response('Não encontrado', { status: 404 })
  const { note } = data
  if (note.paidAt) return back(token, 'pago=1')
  if (note.status === 'anulada' || note.total <= 0) return back(token, 'pagamento=indisponivel')

  // Robôs que verificam links nos e-mails não contam nem abrem pagamentos
  if (/bot|crawl|spider|preview|scan|headless|python|curl|wget/i.test(req.headers.get('user-agent') ?? '')) return back(token, 'o=link')
  const origin = originOf(new URL(req.url).searchParams.get('o'))
  await db.rpc('fee_note_event', { p_token: token, p_kind: 'pagamento_iniciado', p_view: null, p_origin: origin })
  const cents = Math.round(note.total * 100)
  try {
    const session = await stripe().checkout.sessions.create({
      mode: 'payment',
      locale: 'pt',
      ...(note.client.email && EMAIL.test(note.client.email) ? { customer_email: note.client.email } : {}),
      client_reference_id: note.id,
      metadata: { fee_note_id: note.id, number: note.number },
      payment_intent_data: { description: `Nota de honorários ${note.number}`, metadata: { fee_note_id: note.id, number: note.number } },
      line_items: [{
        quantity: 1,
        price_data: {
          currency: 'eur',
          unit_amount: cents,
          product_data: { name: `Nota de honorários ${note.number}`, description: `Margarida A. Oliveira · ${note.client.name}`.slice(0, 500) },
        },
      }],
      // {CHECKOUT_SESSION_ID} é trocado pelo Stripe: ao voltar, a página confirma o pagamento no Stripe
      success_url: `${noteUrl(token)}?pago=1&s={CHECKOUT_SESSION_ID}`,
      cancel_url: noteUrl(token),
    })
    return Response.redirect(session.url!, 303)
  } catch (e) {
    console.error('[nota pagar]', e)
    return back(token, 'pagamento=erro')
  }
}
