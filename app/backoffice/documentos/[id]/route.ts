import { getMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { DOC_BUCKET, UUID } from '../kinds'

export const dynamic = 'force-dynamic'

// Abre um documento: confirma o acesso (RLS) e redireciona para um link temporário de 60 s.
// ?d=1 descarrega em vez de abrir no browser.
export async function GET(req: Request, { params }: { params: Promise<{ id: string }> }) {
  const me = await getMember()
  if (!me) return new Response('Sem sessão', { status: 401 })
  const { id } = await params
  if (!UUID.test(id)) return new Response('Não encontrado', { status: 404 })
  const db = await createClient()
  const { data: doc } = await db.from('documents').select('path, name').eq('id', id).maybeSingle()
  if (!doc) return new Response('Não encontrado', { status: 404 })
  const download = new URL(req.url).searchParams.get('d') === '1'
  const { data, error } = await db.storage.from(DOC_BUCKET).createSignedUrl(doc.path, 60, download ? { download: doc.name } : undefined)
  if (error || !data?.signedUrl) return new Response('Não foi possível abrir o documento', { status: 502 })
  return new Response(null, { status: 302, headers: { Location: data.signedUrl, 'Cache-Control': 'private, no-store', 'Referrer-Policy': 'no-referrer' } })
}
