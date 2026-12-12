import { createAdminClient } from '@/lib/supabase/admin'
import { CHECKOUT_BRAND_VERSION, checkoutBranding, stripe } from '@/lib/booking/server'
import { loadPublicFeeNote } from '@/lib/billing/note'
import { currentCheckout, feeNotePaymentState, syncFeeNotePayment } from '@/lib/billing/payment'
import { isOnlinePaymentReady, noteUrl, originOf, SITE, TOKEN } from '@/lib/billing/links'

export const dynamic = 'force-dynamic'

const EMAIL = /^[^@\s]+@[^@\s]+\.[^@\s]+$/
const back = (token: string, q: string) => Response.redirect(`${SITE}/nota/${token}?${q}`, 303)

// Link de pagamento (e-mail, PDF e página): abre o pagamento da nota no Stripe Checkout.
// • Só funciona enquanto a nota está por pagar. Depois de paga (ou anulada) não abre pagamento nenhum.
// • Cada nota tem no máximo UMA sessão de pagamento em aberto: clicar outra vez reabre a mesma sessão,
//   por isso não é possível pagar duas vezes em dois separadores. Uma sessão expirada dá lugar a uma nova.
// • Se houver um pagamento por concluir (p. ex. referência Multibanco por pagar), não abre outro.
// A nota é marcada como paga pelo webhook do Stripe ou, ao voltar do pagamento, pela confirmação no Stripe;
// nesse momento a sessão em aberto é fechada no Stripe.
export async function GET(req: Request, { params }: { params: Promise<{ token: string }> }) {
  const { token } = await params
  if (!TOKEN.test(token)) return new Response('Não encontrado', { status: 404 })
  const db = createAdminClient()
  const data = await loadPublicFeeNote(db, token)
  if (!data) return new Response('Não encontrado', { status: 404 })
  const { note } = data
  // Nota já paga: o link deixa de abrir pagamentos e mostra a página da nota com «Esta nota já está paga»
  if (note.paidAt) return back(token, 'pago=1')
  if (note.status === 'anulada' || note.total <= 0 || !isOnlinePaymentReady) return back(token, 'pagamento=indisponivel')

  // Robôs que verificam links nos e-mails não contam nem abrem pagamentos
  if (/bot|crawl|spider|preview|scan|headless|python|curl|wget/i.test(req.headers.get('user-agent') ?? '')) return back(token, 'o=link')
  const origin = originOf(new URL(req.url).searchParams.get('o'))
  await db.rpc('fee_note_event', { p_token: token, p_kind: 'pagamento_iniciado', p_view: null, p_origin: origin })
  const cents = Math.round(note.total * 100)
  try {
    const current = (await feeNotePaymentState(note.id))?.checkout_session_id ?? null
    const existing = await currentCheckout(current)
    if (existing.kind === 'aberta') return Response.redirect(existing.url, 303)
    if (existing.kind === 'paga') { await syncFeeNotePayment(note.id, existing.id); return back(token, 'pago=1') }
    if (existing.kind === 'pendente') return back(token, 'pagamento=pendente')

    const session = await stripe().checkout.sessions.create({
      mode: 'payment',
      locale: 'pt',
      branding_settings: checkoutBranding,
      ...(note.client.email && EMAIL.test(note.client.email) ? { customer_email: note.client.email } : {}),
      client_reference_id: note.id,
      metadata: { fee_note_id: note.id, number: note.number, brand: CHECKOUT_BRAND_VERSION },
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
    // Guarda a sessão na nota. Se outro clique ganhou entretanto ou a nota ficou paga, esta sessão é fechada.
    const { data: claimed, error: claimError } = await db.rpc('fee_note_claim_checkout', { p_invoice: note.id, p_old: current ?? '', p_new: session.id })
    if (claimError) console.error('[nota pagar] guardar sessão', claimError)
    if (claimed) return Response.redirect(session.url!, 303)
    await stripe().checkout.sessions.expire(session.id).catch(e => console.error('[nota pagar] expirar', e))
    const now = await feeNotePaymentState(note.id)
    if (now?.paid_at) return back(token, 'pago=1')
    const winner = await currentCheckout(now?.checkout_session_id ?? null)
    if (winner.kind === 'aberta') return Response.redirect(winner.url, 303)
    return back(token, 'pagamento=erro')
  } catch (e) {
    console.error('[nota pagar]', e)
    return back(token, 'pagamento=erro')
  }
}
