import { timingSafeEqual } from 'node:crypto'
import { dailyMaintenance } from '@/lib/calendar/google'

export const dynamic = 'force-dynamic'
export const maxDuration = 60

// Tarefa diária da Vercel (vercel.json → crons): renova os avisos do Google e sincroniza todos
export async function GET(req: Request) {
  const secret = (process.env.CRON_SECRET ?? '').trim()
  const got = Buffer.from(req.headers.get('authorization') ?? '')
  const want = Buffer.from(`Bearer ${secret}`)
  if (secret.length < 16 || got.length !== want.length || !timingSafeEqual(got, want)) return new Response('Não autorizado', { status: 401 })
  const r = await dailyMaintenance()
  return Response.json(r)
}
