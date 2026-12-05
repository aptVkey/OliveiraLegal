import { createAdminClient, isAdminConfigured } from '@/lib/supabase/admin'
import { pathOf, SITE } from '@/lib/site-pages/render'

export const dynamic = 'force-dynamic'

// Páginas fixas do site + páginas publicadas no backoffice (Site → Páginas)
const STATIC = [
  { path: '/', lastmod: '2026-12-05' },
]

export async function GET() {
  let pages: { slug: string; kind: string; updated_at: string }[] = []
  if (isAdminConfigured) {
    const { data, error } = await createAdminClient().rpc('site_pages_public_list')
    if (error) console.error('[sitemap]', error)
    pages = (data ?? []) as typeof pages
  }
  const urls = [
    ...STATIC.map(s => ({ loc: `${SITE}${s.path}`, lastmod: s.lastmod })),
    ...pages.map(p => ({ loc: `${SITE}${pathOf(p.kind, p.slug)}`, lastmod: p.updated_at.slice(0, 10) })),
  ]
  const xml = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${urls.map(u => `  <url>\n    <loc>${u.loc}</loc>\n    <lastmod>${u.lastmod}</lastmod>\n  </url>`).join('\n')}
</urlset>
`
  return new Response(xml, { headers: { 'Content-Type': 'application/xml; charset=utf-8', 'Cache-Control': 'public, max-age=0, s-maxage=3600, stale-while-revalidate=86400' } })
}
