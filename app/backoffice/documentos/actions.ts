'use server'

import { revalidatePath } from 'next/cache'
import { getMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { DOC_BUCKET, DOC_KINDS, DOC_MAX_BYTES, UUID, isDocKind, type DocKind } from './kinds'

type Result<T = object> = ({ ok: true } & T) | { ok: false; error: string }

// Nome seguro para a chave no bucket (o nome original fica guardado na tabela)
function safeKey(name: string) {
  const base = name.normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/[^A-Za-z0-9._-]+/g, '-')
    .replace(/-+/g, '-').replace(/^[-.]+|-+$/g, '')
  return (base || 'ficheiro').slice(-80)
}

const cleanName = (name: unknown) => String(name ?? '').replace(/[\u0000-\u001f\\/]/g, ' ').trim().slice(0, 255)

// 1) Pede ao Supabase um link de envio de uso único (a RLS do Storage confirma que o membro tem acesso ao destino)
export async function prepareDocumentUpload(kind: DocKind, targetId: string, name: string, size: number): Promise<Result<{ path: string; token: string }>> {
  const me = await getMember()
  if (!me) return { ok: false, error: 'Sessão terminada. Entre novamente.' }
  if (!isDocKind(kind) || !UUID.test(targetId)) return { ok: false, error: 'Destino inválido.' }
  const n = cleanName(name)
  if (!n) return { ok: false, error: 'Ficheiro sem nome.' }
  if (!(size > 0)) return { ok: false, error: `"${n}" está vazio.` }
  if (size > DOC_MAX_BYTES) return { ok: false, error: `"${n}" tem mais de 50 MB.` }
  const db = await createClient()
  const { data: ok } = await db.rpc('can_access_documents', { p_kind: kind, p_id: targetId })
  if (!ok) return { ok: false, error: 'Sem acesso a este registo.' }
  const path = `${kind}/${targetId}/${crypto.randomUUID()}-${safeKey(n)}`
  const { data, error } = await db.storage.from(DOC_BUCKET).createSignedUploadUrl(path)
  if (error || !data) {
    console.error('[documentos] link de envio', error)
    return { ok: false, error: 'Não foi possível preparar o envio. Tente novamente.' }
  }
  return { ok: true, path: data.path, token: data.token }
}

// 2) Depois do envio, regista o documento (só se o ficheiro existir mesmo no bucket, na pasta certa)
export async function confirmDocumentUpload(kind: DocKind, targetId: string, path: string, name: string, size: number, mime: string): Promise<Result> {
  const me = await getMember()
  if (!me) return { ok: false, error: 'Sessão terminada. Entre novamente.' }
  if (!isDocKind(kind) || !UUID.test(targetId) || !path.startsWith(`${kind}/${targetId}/`) || path.split('/').length !== 3)
    return { ok: false, error: 'Destino inválido.' }
  const db = await createClient()
  const bucket = db.storage.from(DOC_BUCKET)
  const { data: info, error: infoErr } = await bucket.info(path)
  if (infoErr || !info) return { ok: false, error: 'O ficheiro não chegou ao servidor. Tente novamente.' }
  const { error } = await db.from('documents').insert({
    [DOC_KINDS[kind].column]: targetId,
    name: cleanName(name) || 'ficheiro',
    path,
    size: Number(info.size ?? size) || 0,
    mime: (info.contentType ?? mime ?? '').slice(0, 120) || null,
    uploaded_by: me.id,
  })
  if (error) {
    await bucket.remove([path]) // não deixa ficheiros sem registo
    console.error('[documentos] registo', error)
    return { ok: false, error: 'Não foi possível guardar o documento.' }
  }
  revalidatePath(`${DOC_KINDS[kind].page}${targetId}`)
  return { ok: true }
}

// Apagar: a RLS só deixa a quem enviou ou a um sócio; o ficheiro sai do bucket a seguir
export async function deleteDocument(id: string): Promise<Result> {
  const me = await getMember()
  if (!me) return { ok: false, error: 'Sessão terminada. Entre novamente.' }
  if (!UUID.test(id)) return { ok: false, error: 'Documento inválido.' }
  const db = await createClient()
  const { data: rows, error } = await db.from('documents').delete().eq('id', id).select('path, client_id, case_id, task_id')
  if (error) return { ok: false, error: 'Não foi possível apagar.' }
  const d = rows?.[0]
  if (!d) return { ok: false, error: 'Só quem enviou o documento ou um sócio o pode apagar.' }
  const { error: e2 } = await db.storage.from(DOC_BUCKET).remove([d.path])
  if (e2) console.error('[documentos] remover ficheiro', e2)
  const [kind, target] = d.client_id ? ['clientes', d.client_id] : d.case_id ? ['casos', d.case_id] : ['tarefas', d.task_id]
  revalidatePath(`${DOC_KINDS[kind as DocKind].page}${target}`)
  return { ok: true }
}
