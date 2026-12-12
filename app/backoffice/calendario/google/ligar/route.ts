import { randomBytes } from 'node:crypto'
import { NextResponse } from 'next/server'
import { getMember } from '@/lib/auth'
import { authUrl, isGoogleConfigured, signState } from '@/lib/calendar/google'

export const dynamic = 'force-dynamic'

// Começa a ligação ao Google Calendar do membro com sessão iniciada
export async function GET(req: Request) {
  const origin = new URL(req.url).origin
  const me = await getMember()
  if (!me) return NextResponse.redirect(new URL('/login', origin))
  if (!isGoogleConfigured) return NextResponse.redirect(new URL('/backoffice/calendario?google=config', origin))
  const nonce = randomBytes(16).toString('base64url')
  const res = NextResponse.redirect(authUrl(origin, signState({ u: me.id, n: nonce })))
  res.cookies.set('ol_gcal', nonce, { httpOnly: true, secure: origin.startsWith('https'), sameSite: 'lax', path: '/backoffice/calendario/google', maxAge: 600 })
  return res
}
