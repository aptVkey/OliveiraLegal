export const LEAD_STAGES = { novo: 'Novo', contactado: 'Contactado', reuniao: 'Reunião', proposta: 'Proposta', ganho: 'Ganho', perdido: 'Perdido' } as const
export const LEAD_SOURCES = { site: 'Site', indicacao: 'Indicação', redes_sociais: 'Redes sociais', telefone: 'Telefone', outro: 'Outro' } as const
export const CASE_STATUS = { aberto: 'Aberto', em_curso: 'Em curso', suspenso: 'Suspenso', fechado: 'Concluído' } as const
export const BILLING = { hora: 'À hora', fixo: 'Valor fixo', avenca: 'Avença' } as const
/** Taxa horária do membro que se aplica num caso */
export const RATE_TIER = { normal: 'Normal', prioritaria: 'Prioritária', desconto: 'Com desconto' } as const
export const PRIORITY = { baixa: 'Baixa', media: 'Média', alta: 'Alta' } as const
export const TASK_STATUS = { por_fazer: 'Por começar', em_curso: 'Em curso', em_pausa: 'Em pausa', a_aguardar: 'A aguardar resposta', concluida: 'Concluída', cancelada: 'Cancelada' } as const
/** Estados em que a tarefa já não está pendente */
export const TASK_CLOSED = ['concluida', 'cancelada'] as const
export const isTaskStatus = (v: string | null | undefined): v is keyof typeof TASK_STATUS => !!v && v in TASK_STATUS
export const ENTRY_STATUS = { por_faturar: 'Por faturar', faturado: 'Faturado' } as const
export const INVOICE_STATUS = { rascunho: 'Aberta', emitida: 'Fatura emitida', anulada: 'Anulada' } as const
export const CLIENT_KIND = { particular: 'Particular', empresa: 'Empresa' } as const

export function label(map: Record<string, string>, key: string | null | undefined) {
  return key ? map[key] ?? key : '—'
}
