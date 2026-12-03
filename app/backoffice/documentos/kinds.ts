// Onde um documento pode ser anexado (pasta no bucket → coluna e página)
export const DOC_KINDS = {
  clientes: { column: 'client_id', page: '/backoffice/clientes/' },
  casos: { column: 'case_id', page: '/backoffice/casos/' },
  tarefas: { column: 'task_id', page: '/backoffice/tarefas/' },
} as const
export type DocKind = keyof typeof DOC_KINDS

export const DOC_BUCKET = 'documentos'
export const DOC_MAX_BYTES = 50 * 1024 * 1024 // limite do bucket (plano gratuito do Supabase)

export const isDocKind = (k: unknown): k is DocKind => typeof k === 'string' && k in DOC_KINDS
export const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

export function fmtBytes(n: number) {
  if (n < 1024) return `${n} B`
  if (n < 1024 * 1024) return `${Math.round(n / 1024)} KB`
  return `${(n / 1024 / 1024).toLocaleString('pt-PT', { maximumFractionDigits: 1 })} MB`
}
