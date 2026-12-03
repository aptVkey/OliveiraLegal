import { createClient } from '@/lib/supabase/server'
import type { Member } from '@/lib/auth'
import { DOC_KINDS, type DocKind } from './kinds'
import { DocumentsPanel, type DocRow } from './documents-panel'

const HINT: Record<DocKind, string> = {
  clientes: 'Documentos gerais do cliente: identificação, procurações, contratos…',
  casos: 'Peças, requerimentos, sentenças e outros documentos deste caso.',
  tarefas: 'Documentos de trabalho desta tarefa.',
}

// Lista de documentos de um cliente, caso ou tarefa (a RLS limita o que cada membro vê)
export async function DocumentsCard({ kind, targetId, me }: { kind: DocKind; targetId: string; me: Member }) {
  const db = await createClient()
  const { data } = await db.from('documents')
    .select('id, name, size, mime, created_at, uploaded_by, uploader:profiles!documents_uploaded_by_fkey(full_name)')
    .eq(DOC_KINDS[kind].column, targetId).order('created_at', { ascending: false }).limit(500)
  const docs: DocRow[] = (data ?? []).map(d => ({
    id: d.id, name: d.name, size: Number(d.size ?? 0), mime: d.mime, created_at: d.created_at,
    by: (d.uploader as unknown as { full_name?: string } | null)?.full_name ?? null,
    canDelete: d.uploaded_by === me.id || me.role === 'socio',
  }))
  return <DocumentsPanel kind={kind} targetId={targetId} docs={docs} hint={HINT[kind]} />
}
