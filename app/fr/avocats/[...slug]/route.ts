import { servePage } from '@/lib/site-pages/serve'

export const dynamic = 'force-dynamic'

// Páginas de localidade em FR geridas no backoffice (ex.: /fr/avocats/loule)
export async function GET(req: Request, { params }: { params: Promise<{ slug: string[] }> }) {
  return servePage(req, (await params).slug, 'advogados', 'fr')
}
