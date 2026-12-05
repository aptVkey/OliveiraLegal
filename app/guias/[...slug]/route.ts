import { servePage } from '@/lib/site-pages/serve'

export const dynamic = 'force-dynamic'

// Guias geridos no backoffice (Páginas do site, tipo "Guia")
export async function GET(req: Request, { params }: { params: Promise<{ slug: string[] }> }) {
  return servePage(req, (await params).slug, 'guias')
}
