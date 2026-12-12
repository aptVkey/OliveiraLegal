'use server'

import { revalidatePath } from 'next/cache'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { bool, dbError, str, type FormState } from '@/lib/forms'
import { addDays, lisbonToDate } from '@/lib/calendar/time'
import { deleteGoogleCopy, disconnect, isGoogleConfigured, pushSoon, sync } from '@/lib/calendar/google'

const PATH = '/backoffice/calendario'
const DAY = /^\d{4}-\d{2}-\d{2}$/
const TIME = /^([01]\d|2[0-3]):[0-5]\d$/
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

// Cria ou altera um bloqueio / marcação. Cada pessoa gere os seus; um sócio gere os de todos (também na base de dados).
export async function saveEvent(_: FormState, fd: FormData): Promise<FormState> {
  const me = await requireMember()
  const id = str(fd, 'id')
  const kind = str(fd, 'kind') === 'marcacao' ? 'marcacao' : 'bloqueio'
  const owner = me.role === 'socio' ? (str(fd, 'owner_id') ?? me.id) : me.id
  const allDay = bool(fd, 'all_day')
  const day = str(fd, 'day'), until = str(fd, 'until') ?? day
  const start = str(fd, 'start'), end = str(fd, 'end')
  const clientId = kind === 'marcacao' ? str(fd, 'client_id') : null
  if (id && !UUID.test(id)) return { error: 'Evento inválido.' }
  if (!UUID.test(owner)) return { error: 'Escolha a pessoa.' }
  if (clientId && !UUID.test(clientId)) return { error: 'Cliente inválido.' }
  if (!day || !DAY.test(day)) return { error: 'Indique o dia.' }

  let startsAt: Date, endsAt: Date
  if (allDay) {
    if (!until || !DAY.test(until) || until < day) return { error: 'O último dia tem de ser igual ou depois do primeiro.' }
    if (until > addDays(day, 119)) return { error: 'Um bloqueio pode ter no máximo 120 dias.' }
    startsAt = lisbonToDate(day); endsAt = lisbonToDate(addDays(until, 1))
  } else {
    if (!start || !end || !TIME.test(start) || !TIME.test(end)) return { error: 'Indique as horas no formato 09:30.' }
    if (end <= start) return { error: 'A hora de fim tem de ser depois da hora de início.' }
    startsAt = lisbonToDate(day, start); endsAt = lisbonToDate(day, end)
  }
  const row = {
    kind, owner_id: owner,
    title: (str(fd, 'title') ?? (kind === 'bloqueio' ? 'Indisponível' : 'Marcação')).slice(0, 160),
    location: str(fd, 'location')?.slice(0, 300) ?? null,
    notes: str(fd, 'notes')?.slice(0, 2000) ?? null,
    client_id: clientId,
    starts_at: startsAt.toISOString(), ends_at: endsAt.toISOString(), all_day: allDay,
  }

  const db = await createClient()
  let before: string | null = null
  if (id) {
    const { data: old } = await db.from('calendar_events').select('owner_id').eq('id', id).maybeSingle()
    if (!old) return { error: 'Evento não encontrado.' }
    before = old.owner_id
    const { data: upd, error } = await db.from('calendar_events').update(row).eq('id', id).select('id')
    if (error) return { error: dbError(error) }
    if (!upd?.length) return { error: 'Não tem permissão para alterar este evento.' }
  } else {
    const { error } = await db.from('calendar_events').insert({ ...row, created_by: me.id })
    if (error) return { error: dbError(error) }
  }
  await pushSoon([owner, before]).catch(e => console.error('[google enviar]', e))
  revalidatePath(PATH)
  return { ok: true, message: id ? 'Evento atualizado.' : kind === 'bloqueio' ? 'Bloqueio criado.' : 'Marcação criada.' }
}

export async function deleteEvent(_: FormState, fd: FormData): Promise<FormState> {
  await requireMember()
  const id = str(fd, 'id')
  if (!id || !UUID.test(id)) return { error: 'Evento inválido.' }
  const db = await createClient()
  const { data: ev } = await db.from('calendar_events').select('id, google_event_id, google_owner_id').eq('id', id).maybeSingle()
  if (!ev) return { error: 'Evento não encontrado.' }
  const { data: del, error } = await db.from('calendar_events').delete().eq('id', id).select('id')
  if (error) return { error: dbError(error) }
  if (!del?.length) return { error: 'Não tem permissão para apagar este evento.' }
  await deleteGoogleCopy(ev.google_owner_id, ev.google_event_id)
  revalidatePath(PATH)
  return { ok: true, message: 'Evento apagado.' }
}

export async function syncGoogleNow(): Promise<void> {
  const me = await requireMember()
  if (isGoogleConfigured) await sync(me.id)
  revalidatePath(PATH)
}

export async function disconnectGoogle(): Promise<void> {
  const me = await requireMember()
  await disconnect(me.id)
  revalidatePath(PATH)
}
