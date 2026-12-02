import { todayISO } from '@/lib/format'

// Filtro de tarefas pelo prazo (datas de Lisboa): ?prazo=atraso|hoje|amanha|semana
export const DUE_FILTERS = {
  todas: 'Todas',
  atraso: 'Em atraso',
  hoje: 'Hoje',
  amanha: 'Amanhã',
  semana: 'Próximos 7 dias',
} as const
export type DueFilter = keyof typeof DUE_FILTERS

export const dueFilter = (v: string | undefined): DueFilter => (v && v in DUE_FILTERS ? v as DueFilter : 'todas')

// "Próximos 7 dias" = de hoje até daqui a 7 dias (inclui hoje e amanhã)
// (o tipo do pedido do Supabase é demasiado profundo para o TypeScript inferir aqui: devolve o mesmo tipo)
export function applyDue<Q>(query: Q, f: DueFilter): Q {
  const q = query as any // eslint-disable-line @typescript-eslint/no-explicit-any
  const today = todayISO()
  switch (f) {
    case 'atraso': return q.lt('due_date', today)
    case 'hoje': return q.eq('due_date', today)
    case 'amanha': return q.eq('due_date', todayISO(1))
    case 'semana': return q.gte('due_date', today).lte('due_date', todayISO(7))
    default: return query
  }
}
