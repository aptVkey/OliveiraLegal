import { createAdminClient, isAdminConfigured } from '@/lib/supabase/admin'
import { buildLlms, type LlmsRow } from '@/lib/site-pages/llms'

// Resumo do site para assistentes de IA (formato llms.txt), a partir das páginas publicadas no backoffice.
export const dynamic = 'force-dynamic'

export async function GET() {
  let rows: LlmsRow[] = []
  if (isAdminConfigured) {
    // Só páginas publicadas e só colunas públicas (migração 0069)
    const { data, error } = await createAdminClient().rpc('site_pages_llms_list')
    if (error) console.error('[llms.txt]', error)
    rows = (data ?? []) as LlmsRow[]
  }
  return new Response(buildLlms(rows), {
    headers: { 'Content-Type': 'text/plain; charset=utf-8', 'Cache-Control': 'public, max-age=0, s-maxage=3600, stale-while-revalidate=86400' },
  })
}
