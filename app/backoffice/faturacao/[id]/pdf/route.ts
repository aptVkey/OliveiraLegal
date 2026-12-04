import { getMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { getTemplate, loadFeeNote } from '@/lib/billing/note'
import { renderFeeNotePdf } from '@/lib/billing/pdf'
import { isOnlinePaymentReady, isPublicNoteReady, noteUrl, payUrl } from '@/lib/billing/links'

export const dynamic = 'force-dynamic'
export const runtime = 'nodejs'

// PDF da nota de honorários (?d=1 descarrega; sem isso abre no browser)
export async function GET(req: Request, { params }: { params: Promise<{ id: string }> }) {
  const me = await getMember()
  if (!me || me.mustChangePassword || !CAN.billing(me.role)) return new Response('Sem acesso', { status: 403 })
  const { id } = await params
  if (!/^[0-9a-f-]{36}$/i.test(id)) return new Response('Não encontrado', { status: 404 })
  const db = await createClient()
  const [note, tpl] = await Promise.all([loadFeeNote(db, id), getTemplate(db)])
  if (!note) return new Response('Não encontrado', { status: 404 })
  // Com os links da página online e do pagamento (para quando o PDF é enviado à mão)
  const tok = isPublicNoteReady ? note.token : null
  const pay = tok && isOnlinePaymentReady && !note.paidAt && note.total > 0 && note.status !== 'anulada'
  const pdf = await renderFeeNotePdf(note, tpl, tok ? { view: noteUrl(tok, 'pdf'), pay: pay ? payUrl(tok, 'pdf') : null } : undefined)
  const download = new URL(req.url).searchParams.has('d')
  return new Response(new Uint8Array(pdf), {
    headers: {
      'Content-Type': 'application/pdf',
      'Content-Disposition': `${download ? 'attachment' : 'inline'}; filename="${note.number}.pdf"`,
      'Cache-Control': 'private, no-store',
    },
  })
}
