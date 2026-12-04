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

// Guarda as colunas escondidas e a ordem das colunas de uma tabela na conta do utilizador
const TABLES: Record<string, { all: string[]; locked: string[] }> = {
  casos: { all: ['ref', 'assunto', 'cliente', 'responsavel', 'tarefas', 'estado'], locked: ['assunto'] },
  faturacao: { all: ['ref', 'cliente', 'casos', 'tarefas', 'registos', 'tempo', 'valor', 'pronto'], locked: ['cliente'] },
  clientes: { all: ['numero', 'cliente', 'telemovel', 'email', 'responsavel', 'casos', 'horas', 'cobrado', 'por_faturar', 'total', 'custo', 'rgpd'], locked: ['cliente'] },
}

export async function saveTableColumns(table: string, hidden: string[], order: string[] = []): Promise<{ error?: string }> {
  const me = await requireMember()
  const t = TABLES[table]
  if (!t) return { error: 'Tabela desconhecida.' }
  const clean = [...new Set(hidden)].filter(k => t.all.includes(k) && !t.locked.includes(k))
  const seq = [...new Set(order)].filter(k => t.all.includes(k))
  const db = await createClient()
  const { error } = await db.from('table_prefs')
    .upsert({ member_id: me.id, table_key: table, hidden: clean, col_order: seq, updated_at: new Date().toISOString() })
  if (error) return { error: 'Não foi possível guardar. Tente novamente.' }
  revalidatePath(`/backoffice/${table}`)
  return {}
}
