import { NextResponse, type NextRequest } from 'next/server'
import { getMember } from '@/lib/auth'
import { connect, isGoogleConfigured, readState } from '@/lib/calendar/google'

export const dynamic = 'force-dynamic'

// Regresso do Google: confirma que o pedido saiu daqui (estado assinado + cookie) e guarda a ligação
export async function GET(req: NextRequest) {
  const u = new URL(req.url)
  const back = (q: string) => {
    const res = NextResponse.redirect(new URL(`/backoffice/calendario?google=${q}`, u.origin))
    res.cookies.set('ol_gcal', '', { path: '/backoffice/calendario/google', maxAge: 0 })
    return res
  }
  const me = await getMember()
  if (!me) return NextResponse.redirect(new URL('/login', u.origin))
  if (!isGoogleConfigured) return back('config')
  if (u.searchParams.get('error')) return back('cancelado')
  const state = readState(u.searchParams.get('state') ?? '')
  const code = u.searchParams.get('code')
  if (!state || !code || state.u !== me.id || state.n !== req.cookies.get('ol_gcal')?.value) return back('erro')
  try {
    await connect(me.id, code, u.origin)
    return back('ligado')
  } catch (e) {
    console.error('[google ligar]', e)
    return back((e as Error).message?.includes('calendário') ? 'permissao' : 'erro')
  }
}
