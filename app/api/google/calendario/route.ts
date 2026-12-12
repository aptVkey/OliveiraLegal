import { isGoogleConfigured, sync, userForChannel } from '@/lib/calendar/google'

export const dynamic = 'force-dynamic'

// Aviso do Google de que o calendário de alguém mudou: sincroniza essa pessoa.
// Só aceita canais criados por nós (id do canal + segredo guardado no servidor).
export async function POST(req: Request) {
  if (!isGoogleConfigured) return new Response(null, { status: 204 })
  const channel = req.headers.get('x-goog-channel-id') ?? ''
  const token = req.headers.get('x-goog-channel-token') ?? ''
  const state = req.headers.get('x-goog-resource-state') ?? ''
  if (!channel || !token) return new Response(null, { status: 400 })
  const user = await userForChannel(channel, token)
  if (!user) return new Response(null, { status: 404 }) // canal desconhecido: o Google deixa de o usar
  if (state !== 'sync') await sync(user)
  return new Response(null, { status: 200 })
}
