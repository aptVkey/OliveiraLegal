import { getMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { getClientsLite, getOpenCasesLite } from '@/lib/queries'
import { fetchAll } from '@/lib/paging'

export const dynamic = 'force-dynamic'

// Opções das seleções com pesquisa, pedidas pelo browser só quando o campo é aberto.
// Só para membros com sessão; a RLS limita o que cada um vê.
export async function GET(req: Request) {
  const me = await getMember()
  if (!me) return Response.json({ error: 'Sem sessão' }, { status: 401 })
  const tipo = new URL(req.url).searchParams.get('tipo')
  let options: { value: string; label: string; hint?: string }[]

  if (tipo === 'casos') {
    options = (await getOpenCasesLite()).map(c => ({ value: c.id, label: `${c.reference} · ${c.title}`, hint: c.client ?? undefined }))
  } else if (tipo === 'clientes') {
    options = (await getClientsLite()).map(c => ({ value: c.id, label: c.name, hint: `Cliente nº ${c.number}` }))
  } else if (tipo === 'tarefas') {
    // As minhas tarefas em aberto
    const db = await createClient()
    const rows = await fetchAll((a, b) => db.from('tasks').select('id, reference, title, case:cases(reference, title)')
      .eq('assignee_id', me.id).not('status', 'in', '(concluida,cancelada)')
      .order('due_date', { nullsFirst: false }).order('id').range(a, b))
    options = rows.map(t => {
      const k = t.case as unknown as { reference: string; title: string } | null
      return { value: t.id, label: `${t.reference} · ${t.title}`, hint: k ? `${k.reference} · ${k.title}` : 'Tarefa interna' }
    })
  } else {
    return Response.json({ error: 'Tipo inválido' }, { status: 400 })
  }
  // Fica em cache no browser por 2 minutos (dados privados: nunca em caches partilhadas)
  return Response.json(options, { headers: { 'Cache-Control': 'private, max-age=120' } })
}
