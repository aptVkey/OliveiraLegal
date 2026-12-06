import { servePage } from '@/lib/site-pages/serve'

export const dynamic = 'force-dynamic'

// Páginas de localidade em EN geridas no backoffice (ex.: /en/lawyers/loule)
export async function GET(req: Request, { params }: { params: Promise<{ slug: string[] }> }) {
  return servePage(req, (await params).slug, 'advogados', 'en')
}
