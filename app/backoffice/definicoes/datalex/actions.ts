'use server'

import { cookies } from 'next/headers'
import { revalidatePath } from 'next/cache'
import { redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { DatalexError, getAccessToken, listPage, revokeAccessToken, type Source } from '@/lib/datalex'
import { str, type FormState } from '@/lib/forms'

// O token de acesso do dataLEX fica num cookie httpOnly só do backoffice, e só durante a importação.
// A API key e a password nunca são guardadas.
const COOKIE = 'dlx_token'
const HERE = '/backoffice/definicoes/datalex'

export async function connectDatalex(_: FormState, fd: FormData): Promise<FormState> {
  const me = await requireMember()
  if (me.role !== 'socio') return { error: 'Só um sócio pode importar dados do dataLEX.' }
  const key = str(fd, 'api_key'), pass = str(fd, 'api_password')
  if (!key || !pass) return { error: 'Indique a API key e a password da API do dataLEX.' }
  try {
    const t = await getAccessToken(key, pass)
    const expires = t.expiresAt ? Date.parse(t.expiresAt.replace(' ', 'T') + 'Z') : NaN
    const maxAge = Number.isFinite(expires) ? Math.round((expires - Date.now()) / 1000) - 60 : 3600
    ;(await cookies()).set(COOKIE, t.token, {
      httpOnly: true, secure: process.env.NODE_ENV === 'production', sameSite: 'strict', path: '/backoffice',
      maxAge: Math.min(Math.max(maxAge, 300), 4 * 3600),
    })
  } catch (e) {
    return { error: e instanceof DatalexError ? e.message : 'Não foi possível ligar ao dataLEX.' }
  }
  redirect(HERE)
}

export async function disconnectDatalex() {
  const me = await requireMember()
  if (me.role !== 'socio') return
  const jar = await cookies()
  const token = jar.get(COOKIE)?.value
  if (token) await revokeAccessToken(token)
  jar.delete({ name: COOKIE, path: '/backoffice' })
  revalidatePath('/backoffice', 'layout')
  redirect(HERE)
}

export type Counts = { inserted: number; linked: number; skipped: number; failed: number; converted: number }
export type StepResult = {
  ok?: boolean
  error?: string
  /** O dataLEX pediu para abrandar: esperar estes segundos e repetir a mesma página */
  wait?: number
  expired?: boolean
  page?: number
  lastPage?: number
  total?: number | null
  received?: number
  counts?: Partial<Record<'clients' | 'matters' | 'todos' | 'entries', Counts>>
  errors?: { ref: string | null; erro: string }[]
}

const SOURCES: Source[] = ['clients', 'matters', 'tasks']
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

// Importa uma página de uma fonte do dataLEX. O browser chama isto página a página
// (um pedido ao dataLEX de cada vez, para respeitar o limite de 80 pedidos por minuto).
export async function importStep(input: {
  source: Source; page: number; members: Record<string, string>; rates: Record<string, number>
}): Promise<StepResult> {
  const me = await requireMember()
  if (me.role !== 'socio') return { error: 'Só um sócio pode importar dados do dataLEX.' }
  const source = input?.source
  const page = Math.trunc(Number(input?.page))
  if (!SOURCES.includes(source) || !(page >= 1 && page <= 100_000)) return { error: 'Pedido inválido.' }

  const members: Record<string, string> = {}
  for (const [k, v] of Object.entries(input.members ?? {})) if (/^\d+$/.test(k) && UUID.test(String(v))) members[k] = String(v)
  const rates: Record<string, number> = {}
  for (const [k, v] of Object.entries(input.rates ?? {})) {
    const n = Number(v)
    if (/^\d+$/.test(k) && Number.isFinite(n) && n > 0 && n < 10_000) rates[k] = n
  }

  const token = (await cookies()).get(COOKIE)?.value
  if (!token) return { error: 'A ligação ao dataLEX expirou. Volte a ligar para continuar.', expired: true }

  let pg
  try {
    pg = await listPage(token, source, page)
  } catch (e) {
    if (e instanceof DatalexError && e.rateLimited) return { wait: 60 }
    if (e instanceof DatalexError && e.expired) return { error: e.message, expired: true }
    return { error: e instanceof DatalexError ? e.message : 'Erro ao ler o dataLEX.' }
  }

  // No dataLEX, "tarefas" são tanto pendentes (toDo) como tempo registado
  const batches: [keyof NonNullable<StepResult['counts']>, Record<string, unknown>[]][] =
    source === 'tasks'
      ? [
          ['todos', pg.items.filter(t => String(t.state ?? '').toLowerCase() === 'todo')],
          ['entries', pg.items.filter(t => String(t.state ?? '').toLowerCase() !== 'todo')
            .map(t => ({ ...t, _rate: rates[String(t.user_id ?? '')] ?? null }))],
        ]
      : [[source === 'clients' ? 'clients' : 'matters', pg.items]]

  const db = await createClient()
  const counts: StepResult['counts'] = {}
  const errors: NonNullable<StepResult['errors']> = []
  for (const [kind, rows] of batches) {
    const c: Counts = { inserted: 0, linked: 0, skipped: 0, failed: 0, converted: 0 }
    for (let i = 0; i < rows.length; i += 500) {
      const { data, error } = await db.rpc('datalex_import', { p_kind: kind, p_rows: rows.slice(i, i + 500), p_members: members })
      if (error) return { error: error.message || 'Erro ao gravar os dados importados.' }
      c.inserted += data.inserted; c.linked += data.linked; c.skipped += data.skipped; c.failed += data.failed; c.converted += data.converted ?? 0
      for (const er of data.errors ?? []) if (errors.length < 25) errors.push(er)
    }
    counts[kind] = c
  }
  return { ok: true, page: pg.page, lastPage: pg.lastPage, total: pg.total, received: pg.items.length, counts, errors }
}
