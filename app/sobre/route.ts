import { serveAbout } from '@/lib/site-pages/about'

export const dynamic = 'force-dynamic'

// Página «Sobre» da advogada
export async function GET() {
  return serveAbout('pt')
}
