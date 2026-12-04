'use server'

import { revalidatePath } from 'next/cache'
import { redirect, unstable_rethrow } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { bool, dbError, str, type FormState } from '@/lib/forms'

function refresh() {
  revalidatePath('/backoffice', 'layout')
}

// "1:30", "1h30", "90m" ou "1,5" → minutos
function parseDuration(v: string | null): number | null {
  if (!v) return null
  const t = v.trim().toLowerCase().replace(',', '.')
  let m = t.match(/^(\d+)\s*[:h]\s*(\d{1,2})\s*m?$/)
  if (m) return Number(m[1]) * 60 + Number(m[2])
  m = t.match(/^(\d+)\s*m(in)?$/)
  if (m) return Number(m[1])
  m = t.match(/^(\d+(\.\d+)?)\s*h?$/)
  if (m) return Math.round(Number(m[1]) * 60)
  return null
}

export async function startTimer(_: FormState, fd: FormData): Promise<FormState> {
  await requireMember()
  const task_id = str(fd, 'task_id')
  const case_id = task_id ? null : str(fd, 'case_id') // com tarefa, o caso vem da tarefa (no servidor)
  const billable = bool(fd, 'billable')
  if (billable && !case_id && !task_id) return { error: 'Para horas faturáveis, escolha um caso ou uma tarefa.' }
  const db = await createClient()
  const { error } = await db.from('time_entries').insert({ case_id, task_id, billable, description: str(fd, 'description') })
  if (error) return { error: error.code === '23505' ? 'Já tem um cronómetro ativo. Conclua-o primeiro.' : dbError(error) }
  if (task_id) await db.from('tasks').update({ status: 'em_curso' }).eq('id', task_id).in('status', ['por_fazer', 'em_pausa', 'a_aguardar'])
  refresh()
  return { ok: true }
}

// Botão ▶ numa tarefa: o tempo conta para a tarefa, o caso e o cliente
export async function startTaskTimer(_: FormState, fd: FormData): Promise<FormState> {
  await requireMember()
  const task_id = str(fd, 'task_id')
  if (!task_id) return { error: 'Tarefa em falta.' }
  const db = await createClient()
  const { data: task } = await db.from('tasks').select('id, title, case_id, status, billable').eq('id', task_id).maybeSingle()
  if (!task) return { error: 'Tarefa não encontrada.' }
  const { error } = await db.from('time_entries').insert({ task_id, billable: !!task.case_id && task.billable !== false, description: task.title })
  if (error) return { error: error.code === '23505' ? 'Já tem um cronómetro ativo. Conclua-o primeiro.' : dbError(error) }
  if (['por_fazer', 'em_pausa', 'a_aguardar'].includes(task.status)) await db.from('tasks').update({ status: 'em_curso' }).eq('id', task_id)
  refresh()
  return { ok: true }
}

export async function pauseTimer() {
  await requireMember()
  const db = await createClient()
  const { error } = await db.rpc('timer_pause')
  if (error) throw new Error(dbError(error))
  refresh()
}

export async function resumeTimer() {
  await requireMember()
  const db = await createClient()
  const { error } = await db.rpc('timer_resume')
  if (error) throw new Error(dbError(error))
  refresh()
}

// Concluir: guarda o registo (as pausas não contam) e, se pedido, marca a tarefa como concluída
async function stopTimer(fd: FormData) {
  await requireMember()
  const db = await createClient()
  const { data: id, error } = await db.rpc('timer_stop')
  if (error) throw new Error(dbError(error))
  if (id && bool(fd, 'complete_task')) {
    const { data: entry } = await db.from('time_entries').select('task_id').eq('id', id).maybeSingle()
    if (entry?.task_id) await db.from('tasks').update({ status: 'concluida' }).eq('id', entry.task_id)
  }
  refresh()
  return { db, id: id as string | null }
}

// Na página Tempo: mostra o tempo calculado nessa página
export async function finishTimer(fd: FormData) {
  const { id } = await stopTimer(fd)
  redirect(id ? `/backoffice/tempo?registado=${id}` : '/backoffice/tempo')
}

// No cronómetro da barra lateral: fica na página onde está e mostra o tempo guardado
export async function finishTimerHere(_: FormState, fd: FormData): Promise<FormState> {
  try {
    const { db, id } = await stopTimer(fd)
    if (!id) return { ok: true, message: 'Cronómetro parado.' }
    const { data: e } = await db.from('time_entries').select('minutes, billable, amount').eq('id', id).maybeSingle()
    if (!e) return { ok: true, message: 'Tempo registado.' }
    const h = Math.floor((e.minutes ?? 0) / 60), m = (e.minutes ?? 0) % 60
    const dur = h ? `${h}h${m ? ` ${String(m).padStart(2, '0')}m` : ''}` : `${m}m`
    const val = e.billable ? ` · ${new Intl.NumberFormat('pt-PT', { style: 'currency', currency: 'EUR' }).format(Number(e.amount ?? 0))}` : ' · não faturável'
    return { ok: true, message: `Tempo registado: ${dur}${val}` }
  } catch (err) {
    unstable_rethrow(err) // sessão expirada → página de entrada
    return { error: err instanceof Error ? err.message : 'Não foi possível guardar o tempo.' }
  }
}

export async function addManualEntry(_: FormState, fd: FormData): Promise<FormState> {
  await requireMember()
  const date = str(fd, 'date')
  const minutes = parseDuration(str(fd, 'duration'))
  const task_id = str(fd, 'task_id')
  const case_id = task_id ? null : str(fd, 'case_id')
  const billable = bool(fd, 'billable')
  if (!date) return { error: 'Indique a data.' }
  if (!minutes || minutes <= 0 || minutes > 24 * 60) return { error: 'Duração inválida. Use, por exemplo, 1:30 ou 1,5.' }
  if (billable && !case_id && !task_id) return { error: 'Para horas faturáveis, escolha um caso ou uma tarefa.' }
  const start = new Date(`${date}T09:00:00Z`)
  const end = new Date(start.getTime() + minutes * 60000)
  const db = await createClient()
  const { error } = await db.from('time_entries').insert({
    case_id, task_id, billable, description: str(fd, 'description'),
    started_at: start.toISOString(), ended_at: end.toISOString(),
  })
  if (error) return { error: dbError(error) }
  refresh()
  return { ok: true, message: 'Tempo registado.' }
}

export async function deleteEntry(fd: FormData) {
  await requireMember()
  const id = str(fd, 'id')
  if (!id) return
  const db = await createClient()
  const { error } = await db.from('time_entries').delete().eq('id', id)
  if (error) throw new Error(dbError(error))
  refresh()
}
