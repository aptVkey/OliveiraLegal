'use server'

import { revalidatePath } from 'next/cache'
import { redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { bool, dbError, str, type FormState } from '@/lib/forms'

function clientFields(fd: FormData) {
  const consent = bool(fd, 'rgpd_consent')
  return {
    kind: str(fd, 'kind') ?? 'particular',
    name: str(fd, 'name'),
    nif: str(fd, 'nif'),
    email: str(fd, 'email'),
    phone: str(fd, 'phone'),
    address: str(fd, 'address'),
    notes: str(fd, 'notes'),
    rgpd_consent: consent,
    responsible_id: str(fd, 'responsible_id'),
  }
}

// Nº de cliente: só um sócio o define; vazio = automático (ao criar) ou sem alteração (ao editar)
function clientNumber(fd: FormData, isSocio: boolean): { value?: number; error?: string } {
  const raw = str(fd, 'number')
  if (!isSocio || !raw) return {}
  if (!/^\d{1,9}$/.test(raw) || Number(raw) < 1) return { error: 'O nº de cliente tem de ser um número inteiro positivo.' }
  return { value: Number(raw) }
}

function numberTaken(error: { code?: string; message?: string }) {
  return error.code === '23505' && /number/.test(error.message ?? '')
}

function validNif(nif: string | null) {
  return !nif || /^[0-9A-Z]{6,14}$/i.test(nif.replace(/\s/g, ''))
}

export async function createClientRecord(_: FormState, fd: FormData): Promise<FormState> {
  const me = await requireMember()
  const f = clientFields(fd)
  if (!f.name) return { error: 'Indique o nome do cliente.' }
  if (!validNif(f.nif)) return { error: 'O NIF parece inválido.' }
  const num = clientNumber(fd, me.role === 'socio')
  if (num.error) return { error: num.error }
  const db = await createClient()
  const { data, error } = await db.from('clients')
    .insert({ ...f, ...(num.value ? { number: num.value } : {}), consent_at: f.rgpd_consent ? new Date().toISOString() : null })
    .select('id').single()
  if (error) return { error: numberTaken(error) ? `Já existe um cliente com o nº ${num.value}.` : dbError(error) }
  revalidatePath('/backoffice/clientes')
  redirect(`/backoffice/clientes/${data.id}`)
}

export async function updateClientRecord(_: FormState, fd: FormData): Promise<FormState> {
  const me = await requireMember()
  const id = str(fd, 'id')
  const f = clientFields(fd)
  if (!id || !f.name) return { error: 'Indique o nome do cliente.' }
  if (!validNif(f.nif)) return { error: 'O NIF parece inválido.' }
  const db = await createClient()
  const { data: prev } = await db.from('clients').select('rgpd_consent').eq('id', id).single()
  const consent_at = f.rgpd_consent && !prev?.rgpd_consent ? new Date().toISOString()
    : !f.rgpd_consent ? null : undefined
  const num = clientNumber(fd, me.role === 'socio')
  if (num.error) return { error: num.error }
  const { error } = await db.from('clients')
    .update({ ...f, ...(num.value ? { number: num.value } : {}), ...(consent_at !== undefined ? { consent_at } : {}) }).eq('id', id)
  if (error) return { error: numberTaken(error) ? `Já existe um cliente com o nº ${num.value}.` : dbError(error) }
  revalidatePath('/backoffice/clientes')
  revalidatePath(`/backoffice/clientes/${id}`)
  if (str(fd, 'back') === 'lista') redirect(`/backoffice/clientes?editado=${encodeURIComponent(f.name)}`)
  return { ok: true, message: 'Cliente atualizado.' }
}

export async function toggleArchiveClient(fd: FormData) {
  await requireMember()
  const id = str(fd, 'id')
  if (!id) return
  const db = await createClient()
  const { error } = await db.from('clients').update({ archived: bool(fd, 'archived') }).eq('id', id)
  if (error) throw new Error(dbError(error))
  revalidatePath('/backoffice/clientes')
  revalidatePath(`/backoffice/clientes/${id}`)
}

export async function addClientMember(_: FormState, fd: FormData): Promise<FormState> {
  await requireMember()
  const client_id = str(fd, 'client_id'), member_id = str(fd, 'member_id')
  if (!client_id || !member_id) return { error: 'Escolha um membro.' }
  const db = await createClient()
  const { error } = await db.from('client_members').insert({ client_id, member_id })
  if (error) return { error: error.code === '23505' ? 'Este membro já está associado.' : dbError(error) }
  revalidatePath(`/backoffice/clientes/${client_id}`)
  revalidatePath('/backoffice/clientes')
  return { ok: true }
}

export async function removeClientMember(_: FormState, fd: FormData): Promise<FormState> {
  await requireMember()
  const client_id = str(fd, 'client_id'), member_id = str(fd, 'member_id')
  if (!client_id || !member_id) return {}
  const db = await createClient()
  const { error } = await db.from('client_members').delete().eq('client_id', client_id).eq('member_id', member_id)
  if (error) return { error: dbError(error) }
  revalidatePath(`/backoffice/clientes/${client_id}`)
  revalidatePath('/backoffice/clientes')
  return { ok: true }
}

// Só sócios apagam clientes (a base de dados aplica a mesma regra).
// Clientes com casos ou notas de honorários não podem ser apagados: o histórico tem de ficar — arquive-os.
export async function deleteClientRecord(_: FormState, fd: FormData): Promise<FormState> {
  const me = await requireMember()
  if (me.role !== 'socio') return { error: 'Só um sócio pode apagar clientes.' }
  const id = str(fd, 'id')
  if (!id) return { error: 'Cliente em falta.' }
  const db = await createClient()
  const [{ data: client }, { count: cases }, { count: invoices }] = await Promise.all([
    db.from('clients').select('name').eq('id', id).maybeSingle(),
    db.from('cases').select('id', { count: 'exact', head: true }).eq('client_id', id),
    db.from('invoices').select('id', { count: 'exact', head: true }).eq('client_id', id),
  ])
  if (!client) return { error: 'Cliente não encontrado.' }
  if (cases || invoices) {
    const what = [cases ? `${cases} ${cases === 1 ? 'caso' : 'casos'}` : '', invoices ? `${invoices} ${invoices === 1 ? 'nota de honorários' : 'notas de honorários'}` : '']
      .filter(Boolean).join(' e ')
    return { error: `Não é possível apagar: o cliente tem ${what}. Arquive-o em vez disso.` }
  }
  const { error } = await db.from('clients').delete().eq('id', id)
  if (error) return { error: dbError(error) }
  revalidatePath('/backoffice/clientes')
  redirect(`/backoffice/clientes?apagado=${encodeURIComponent(client.name)}`)
}
