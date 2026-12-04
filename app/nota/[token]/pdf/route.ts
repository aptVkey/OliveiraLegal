import { createAdminClient } from '@/lib/supabase/admin'
import { loadPublicFeeNote } from '@/lib/billing/note'
import { renderFeeNotePdf } from '@/lib/billing/pdf'
import { isOnlinePaymentReady, isPublicNoteReady, noteUrl, originOf, payUrl, TOKEN } from '@/lib/billing/links'

export const dynamic = 'force-dynamic'
export const runtime = 'nodejs'

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

// PDF da nota para o cliente (a partir da página online); conta como "PDF descarregado"
export async function GET(req: Request, { params }: { params: Promise<{ token: string }> }) {
  const { token } = await params
  if (!isPublicNoteReady || !TOKEN.test(token)) return new Response('Não encontrado', { status: 404 })
  const db = createAdminClient()
  const data = await loadPublicFeeNote(db, token)
  if (!data) return new Response('Não encontrado', { status: 404 })
  const { note, tpl } = data
  const url = new URL(req.url)
  const view = url.searchParams.get('v')
  await db.rpc('fee_note_event', { p_token: token, p_kind: 'pdf_descarregado', p_view: view && UUID.test(view) ? view : null, p_origin: originOf(url.searchParams.get('o') ?? 'pagina') })
  const pay = isOnlinePaymentReady && !note.paidAt && note.total > 0 && note.status !== 'anulada'
  const pdf = await renderFeeNotePdf(note, tpl, { view: noteUrl(token, 'pdf'), pay: pay ? payUrl(token, 'pdf') : null })
  return new Response(new Uint8Array(pdf), {
    headers: {
      'Content-Type': 'application/pdf',
      'Content-Disposition': `attachment; filename="${note.number}.pdf"`,
      'Cache-Control': 'private, no-store',
      'X-Robots-Tag': 'noindex',
    },
  })
}
