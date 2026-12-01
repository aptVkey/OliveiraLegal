'use server'

import { revalidatePath } from 'next/cache'
import { redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'

export async function signOut() {
  const supabase = await createClient()
  await supabase.auth.signOut()
  redirect('/login')
}

// Guarda as colunas escondidas de uma tabela na conta do utilizador
const TABLES: Record<string, string[]> = {
  casos: ['ref', 'cliente', 'responsavel', 'tarefas', 'estado'],
  clientes: ['numero', 'telemovel', 'email', 'responsavel', 'casos', 'horas', 'cobrado', 'por_faturar', 'total', 'custo', 'rgpd'],
}

export async function saveTableColumns(table: string, hidden: string[]): Promise<{ error?: string }> {
  const me = await requireMember()
  const allowed = TABLES[table]
  if (!allowed) return { error: 'Tabela desconhecida.' }
  const clean = [...new Set(hidden)].filter(k => allowed.includes(k))
  const db = await createClient()
  const { error } = await db.from('table_prefs')
    .upsert({ member_id: me.id, table_key: table, hidden: clean, updated_at: new Date().toISOString() })
  if (error) return { error: 'Não foi possível guardar. Tente novamente.' }
  revalidatePath(`/backoffice/${table}`)
  return {}
}
