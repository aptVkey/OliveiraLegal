import 'server-only'
import { createClient } from '@/lib/supabase/server'
import { fetchAll } from '@/lib/paging'

export async function getMembers() {
  const db = await createClient()
  const { data } = await db.from('profiles').select('id, full_name, role, active').eq('active', true).order('full_name')
  return (data ?? []) as { id: string; full_name: string; role: string; active: boolean }[]
}

export async function getAreas() {
  const db = await createClient()
  const { data } = await db.from('practice_areas').select('id, name, active').order('name')
  return (data ?? []) as { id: string; name: string; active: boolean }[]
}

// Listas completas para seleções (o Supabase devolve no máximo 1000 linhas por pedido: lê em blocos)
export async function getClientsLite() {
  const db = await createClient()
  const data = await fetchAll((a, b) => db.from('clients').select('id, name, number').eq('archived', false).order('name').order('id').range(a, b))
  return data as { id: string; name: string; number: number }[]
}

export type CaseLite = { id: string; reference: string; title: string; client?: string | null }
export async function getOpenCasesLite(): Promise<CaseLite[]> {
  const db = await createClient()
  const data = await fetchAll((a, b) => db.from('cases').select('id, reference, title, client_seq, client:clients(name, number)')
    .neq('status', 'fechado').order('id').range(a, b))
  // Pela Ref.: nº do cliente e depois nº do caso
  return (data as any[])
    .sort((x, y) => (x.client?.number ?? 0) - (y.client?.number ?? 0) || x.client_seq - y.client_seq)
    .map(k => ({ id: k.id, reference: k.reference, title: k.title, client: k.client?.name ?? null }))
}

// Colunas escondidas e ordem das colunas de uma tabela (preferências guardadas na conta)
export async function getTablePrefs(table: string): Promise<{ hidden: Set<string>; order: string[] }> {
  const db = await createClient()
  const { data } = await db.from('table_prefs').select('hidden, col_order').eq('table_key', table).maybeSingle()
  return { hidden: new Set((data?.hidden as string[] | undefined) ?? []), order: (data?.col_order as string[] | undefined) ?? [] }
}

export async function getHiddenColumns(table: string): Promise<Set<string>> {
  return (await getTablePrefs(table)).hidden
}
