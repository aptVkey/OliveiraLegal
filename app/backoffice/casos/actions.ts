'use server'

import { revalidatePath } from 'next/cache'
import { redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { dbError, num, str, type FormState } from '@/lib/forms'

const TIERS = ['normal', 'prioritaria', 'desconto']
// Taxa horária do caso: só o sócio a define (o campo vem desativado para os outros e a base de dados confirma)
function rateTier(fd: FormData, role: string): { rate_tier?: string } {
  const t = str(fd, 'rate_tier')
  return role === 'socio' && t && TIERS.includes(t) ? { rate_tier: t } : {}
}

function caseFields(fd: FormData) {
  const status = str(fd, 'status') ?? 'aberto'
  return {
    title: str(fd, 'title'),
    client_id: str(fd, 'client_id'),
    area_id: str(fd, 'area_id'),
    opposing_party: str(fd, 'opposing_party'),
    status,
    billing_type: str(fd, 'billing_type') ?? 'hora',
    fixed_fee: num(fd, 'fixed_fee'),
    responsible_id: str(fd, 'responsible_id'),
    description: str(fd, 'description'),
    opened_at: str(fd, 'opened_at') ?? undefined,
    closed_at: status === 'fechado' ? str(fd, 'closed_at') ?? new Date().toISOString().slice(0, 10) : null,
  }
}

export async function createCase(_: FormState, fd: FormData): Promise<FormState> {
  const me = await requireMember()
  const f = { ...caseFields(fd), ...rateTier(fd, me.role) }
  if (!f.title) return { error: 'Indique o assunto do caso.' }
  if (!f.client_id) return { error: 'Escolha o cliente.' }
  const db = await createClient()
  const { data, error } = await db.from('cases').insert(f).select('id').single()
  if (error) return { error: dbError(error) }
  revalidatePath('/backoffice/casos')
  redirect(`/backoffice/casos/${data.id}`)
}

export async function updateCase(_: FormState, fd: FormData): Promise<FormState> {
  const me = await requireMember()
  const id = str(fd, 'id')
  const f: ReturnType<typeof caseFields> & { client_seq?: number; rate_tier?: string } = { ...caseFields(fd), ...rateTier(fd, me.role) }
  if (!id || !f.title || !f.client_id) return { error: 'Preencha o assunto e o cliente.' }
  // Nº do caso (4 dígitos da Ref.): só o sócio altera; o campo vem desativado para os outros
  const seqRaw = str(fd, 'client_seq')
  if (seqRaw && me.role === 'socio') {
    if (!/^\d{1,4}$/.test(seqRaw) || Number(seqRaw) < 1) return { error: 'O nº do caso tem de ser entre 0001 e 9999.' }
    f.client_seq = Number(seqRaw)
  }
  const db = await createClient()
  const { error } = await db.from('cases').update(f).eq('id', id)
  if (error) {
    if (error.code === '23505' && /client_seq/.test(error.message))
      return { error: `Este cliente já tem um caso com o nº ${String(f.client_seq).padStart(4, '0')}.` }
    return { error: dbError(error) }
  }
  revalidatePath('/backoffice/casos')
  revalidatePath(`/backoffice/casos/${id}`)
  if (str(fd, 'back') === 'lista') redirect(`/backoffice/casos?editado=${encodeURIComponent(f.title)}`)
  return { ok: true, message: 'Caso atualizado.' }
}

// Só o sócio apaga. As tarefas e a equipa do caso vão junto; com tempo registado não se apaga (fecha-se).
export async function deleteCase(_: FormState, fd: FormData): Promise<FormState> {
  const me = await requireMember()
  if (me.role !== 'socio') return { error: 'Só um sócio pode apagar casos.' }
  const id = str(fd, 'id')
  if (!id) return { error: 'Caso em falta.' }
  const db = await createClient()
  const [{ data: k }, { count: entries }] = await Promise.all([
    db.from('cases').select('reference, title').eq('id', id).maybeSingle(),
    db.from('time_entries').select('id', { count: 'exact', head: true }).eq('case_id', id),
  ])
  if (!k) return { error: 'Caso não encontrado.' }
  const blocked = (n?: number | null) =>
    `Não é possível apagar: o caso tem ${n ? `${n} ${n === 1 ? 'registo' : 'registos'} de tempo` : 'tempo registado'}. Marque-o como concluído em vez disso.`
  if (entries) return { error: blocked(entries) }
  const { error } = await db.from('cases').delete().eq('id', id)
  if (error) return { error: error.code === '23503' ? blocked() : dbError(error) }
  revalidatePath('/backoffice', 'layout')
  redirect(`/backoffice/casos?apagado=${encodeURIComponent(`${k.reference} · ${k.title}`)}`)
}

export async function addCaseMember(_: FormState, fd: FormData): Promise<FormState> {
  await requireMember()
  const case_id = str(fd, 'case_id'), member_id = str(fd, 'member_id')
  if (!case_id || !member_id) return { error: 'Escolha um membro.' }
  const db = await createClient()
  const { error } = await db.from('case_members').insert({ case_id, member_id })
  if (error) return { error: error.code === '23505' ? 'Este membro já está na equipa.' : dbError(error) }
  revalidatePath(`/backoffice/casos/${case_id}`)
  return { ok: true }
}

export async function removeCaseMember(fd: FormData) {
  await requireMember()
  const case_id = str(fd, 'case_id'), member_id = str(fd, 'member_id')
  if (!case_id || !member_id) return
  const db = await createClient()
  const { error } = await db.from('case_members').delete().eq('case_id', case_id).eq('member_id', member_id)
  if (error) throw new Error(dbError(error))
  revalidatePath(`/backoffice/casos/${case_id}`)
}

const CASE_STATUSES = ['aberto', 'em_curso', 'suspenso', 'fechado']

// Estado do caso mudado diretamente nas tabelas (sem abrir a edição). A RLS decide quem pode.
export async function setCaseStatus(fd: FormData): Promise<FormState> {
  await requireMember()
  const id = str(fd, 'id'), status = str(fd, 'status')
  if (!id || !status || !CASE_STATUSES.includes(status)) return { error: 'Estado inválido.' }
  const db = await createClient()
  const { data, error } = await db.from('cases')
    .update({ status, closed_at: status === 'fechado' ? new Date().toISOString().slice(0, 10) : null })
    .eq('id', id).select('id, client_id')
  if (error) return { error: dbError(error) }
  if (!data?.length) return { error: 'Só a equipa do caso ou um sócio pode mudar o estado.' }
  revalidatePath('/backoffice/casos')
  revalidatePath(`/backoffice/casos/${id}`)
  if (data[0].client_id) revalidatePath(`/backoffice/clientes/${data[0].client_id}`)
  return { ok: true }
}
