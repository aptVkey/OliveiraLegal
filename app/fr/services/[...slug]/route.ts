import { servePage } from '@/lib/site-pages/serve'

export const dynamic = 'force-dynamic'

// Páginas em FR geridas no backoffice (Páginas do site)
export async function GET(req: Request, { params }: { params: Promise<{ slug: string[] }> }) {
  return servePage(req, (await params).slug, 'servicos', 'fr')
}
