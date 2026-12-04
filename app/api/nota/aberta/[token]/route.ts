import { createAdminClient } from '@/lib/supabase/admin'
import { isPublicNoteReady, TOKEN } from '@/lib/billing/links'

export const dynamic = 'force-dynamic'

// Imagem de 1×1 no e-mail: marca "e-mail aberto" (indicativo — alguns programas de e-mail
// carregam as imagens sozinhos, outros bloqueiam-nas)
const GIF = Buffer.from('R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7', 'base64')

export async function GET(_: Request, { params }: { params: Promise<{ token: string }> }) {
  const { token } = await params
  if (isPublicNoteReady && TOKEN.test(token)) {
    const { error } = await createAdminClient().rpc('fee_note_event', { p_token: token, p_kind: 'email_aberto', p_view: null, p_origin: 'email' })
    if (error) console.error('[nota aberta]', error)
  }
  return new Response(new Uint8Array(GIF), { headers: { 'Content-Type': 'image/gif', 'Cache-Control': 'no-store, max-age=0', 'X-Robots-Tag': 'noindex' } })
}
