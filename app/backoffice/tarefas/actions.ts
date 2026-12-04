'use server'

import { revalidatePath } from 'next/cache'
import { redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { bool, dbError, str, type FormState } from '@/lib/forms'
import { isTaskStatus } from '@/lib/labels'

function refresh(caseId?: string | null) {
  revalidatePath('/backoffice/tarefas', 'layout') // lista, detalhe e edição
  revalidatePath('/backoffice')
  if (caseId) revalidatePath(`/backoffice/casos/${caseId}`)
}

export async function createTask(_: FormState, fd: FormData): Promise<FormState> {
  const me = await requireMember()
  const title = str(fd, 'title')
  if (!title) return { error: 'Indique a tarefa.' }
  const case_id = str(fd, 'case_id')
  const db = await createClient()
  const { error } = await db.from('tasks').insert({
    title,
    case_id,
    description: str(fd, 'description'),
    assignee_id: str(fd, 'assignee_id') ?? me.id,
    due_date: str(fd, 'due_date'),
    priority: str(fd, 'priority') ?? 'media',
    billable: bool(fd, 'billable'),
    created_by: me.id,
  })
  if (error) return { error: dbError(error) }
  refresh(case_id)
  return { ok: true, message: 'Tarefa criada.' }
}

export async function setTaskStatus(fd: FormData) {
  await requireMember()
  const id = str(fd, 'id'), status = str(fd, 'status')
  if (!id || !isTaskStatus(status)) return
  const db = await createClient()
  const { data, error } = await db.from('tasks').update({ status }).eq('id', id).select('case_id').single()
  if (error) throw new Error(dbError(error))
  refresh(data?.case_id)
}

// Volta para onde estava (lista de tarefas, com os filtros, ou ficha do caso) com o aviso do que foi feito.
// Só aceita caminhos do backoffice.
function backTo(fd: FormData, key: 'editada' | 'apagada', value: string) {
  let url: URL
  try { url = new URL(str(fd, 'voltar') ?? '', 'http://local') } catch { url = new URL('http://local/backoffice/tarefas') }
  if (url.origin !== 'http://local' || !/^\/backoffice(\/|$)/.test(url.pathname)) url = new URL('http://local/backoffice/tarefas')
  url.searchParams.delete('editada'); url.searchParams.delete('apagada')
  url.searchParams.set(key, value)
  return url.pathname + url.search
}

export async function updateTask(_: FormState, fd: FormData): Promise<FormState> {
  await requireMember()
  const id = str(fd, 'id'), title = str(fd, 'title')
  if (!id) return { error: 'Tarefa em falta.' }
  if (!title) return { error: 'Indique a tarefa.' }
  const seqRaw = str(fd, 'seq')
  if (seqRaw && (!/^\d{1,4}$/.test(seqRaw) || Number(seqRaw) < 1)) return { error: 'O nº da tarefa tem de ser entre 0001 e 9999.' }
  const status = str(fd, 'status') ?? 'por_fazer'
  if (!isTaskStatus(status)) return { error: 'Estado inválido.' }
  const db = await createClient()
  const { data: before } = await db.from('tasks').select('case_id').eq('id', id).maybeSingle()
  if (!before) return { error: 'Tarefa não encontrada.' }
  const { data, error } = await db.from('tasks').update({
    title,
    case_id: str(fd, 'case_id'),
    ...(seqRaw ? { seq: Number(seqRaw) } : {}),
    description: str(fd, 'description'),
    assignee_id: str(fd, 'assignee_id'),
    due_date: str(fd, 'due_date'),
    priority: str(fd, 'priority') ?? 'media',
    billable: bool(fd, 'billable'),
    status,
  }).eq('id', id).select('reference, case_id').maybeSingle()
  if (error) {
    if (error.code === '23505' && /seq/.test(error.message)) return { error: `Já existe uma tarefa com o nº ${seqRaw?.padStart(4, '0')} neste caso.` }
    return { error: dbError(error) }
  }
  if (!data) return { error: 'Não tem permissão para editar esta tarefa.' }
  refresh(before.case_id); refresh(data.case_id)
  redirect(backTo(fd, 'editada', `${data.reference} · ${title}`))
}

// Apagar: o sócio ou quem criou a tarefa. O tempo registado fica no caso (deixa de estar ligado à tarefa).
export async function deleteTask(_: FormState, fd: FormData): Promise<FormState> {
  await requireMember()
  const id = str(fd, 'id')
  if (!id) return { error: 'Tarefa em falta.' }
  const db = await createClient()
  const { data: t } = await db.from('tasks').select('case_id, reference, title, status').eq('id', id).maybeSingle()
  if (!t) return { error: 'Tarefa não encontrada.' }
  if (t.status === 'concluida') return { error: 'Uma tarefa concluída não pode ser apagada. Reabra-a primeiro.' }
  const { data, error } = await db.from('tasks').delete().eq('id', id).select('id')
  if (error) return { error: dbError(error) }
  if (!data?.length) return { error: 'Só um sócio ou quem criou a tarefa a pode apagar.' }
  refresh(t.case_id)
  redirect(backTo(fd, 'apagada', `${t.reference} · ${t.title}`))
}
