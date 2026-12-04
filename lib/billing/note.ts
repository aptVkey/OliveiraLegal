import 'server-only'
import type { SupabaseClient } from '@supabase/supabase-js'
import { fetchAll } from '@/lib/paging'

// Modelo da nota de honorários (PDF) e do e-mail ao cliente — tabela billing_template
export type BillingTemplate = {
  office_details: string; intro_text: string; footer_text: string; vat_rate: number
  email_subject: string; email_body: string; reply_to: string | null; bcc: string | null
}

export const TEMPLATE_DEFAULTS: BillingTemplate = {
  office_details: 'Margarida A. Oliveira\nAdvogada\nAlbufeira, Algarve',
  intro_text: 'Serviços jurídicos prestados no âmbito dos processos abaixo indicados.',
  footer_text: 'Pagamento por transferência bancária, indicando o número desta nota.\nIBAN: ',
  vat_rate: 23,
  email_subject: 'Nota de honorários {numero}',
  email_body: 'Exmo(a). Sr(a). {cliente},\n\nEnvio em anexo a nota de honorários {numero}, no valor de {total}, referente a: {casos}.\n\nFico ao dispor para qualquer esclarecimento.\n\nCom os melhores cumprimentos,\nMargarida A. Oliveira',
  reply_to: null, bcc: null,
}

export const PLACEHOLDERS = { cliente: 'Nome do cliente', numero: 'Número da nota', total: 'Total com IVA', casos: 'Casos incluídos', data: 'Data da nota', link: 'Link para ver e pagar online' } as const

export function fill(text: string, vars: Partial<Record<keyof typeof PLACEHOLDERS, string>>) {
  return text.replace(/\{(cliente|numero|total|casos|data|link)\}/g, (_, k: keyof typeof PLACEHOLDERS) => vars[k] ?? '')
}

export async function getTemplate(db: SupabaseClient): Promise<BillingTemplate> {
  const { data } = await db.from('billing_template')
    .select('office_details, intro_text, footer_text, vat_rate, email_subject, email_body, reply_to, bcc').eq('id', 1).maybeSingle()
  return data ? { ...data, vat_rate: Number(data.vat_rate) } : TEMPLATE_DEFAULTS
}

// ── Nota já criada, agrupada por caso e por tarefa ─────────────────────────
export type FeeLine = { key: string; title: string; minutes: number; amount: number; billable: boolean }
export type FeeCase = { id: string; reference: string; title: string; lines: FeeLine[]; minutes: number; amount: number }
export type FeeNote = {
  id: string; number: string; status: string; createdAt: string; notes: string | null
  sentAt: string | null; sentTo: string | null; paidAt: string | null; paidAmount: number | null; paidMethod: string | null; token: string | null
  client: { id: string; name: string; nif: string | null; address: string | null; email: string | null }
  cases: FeeCase[]; minutes: number; subtotal: number; vatRate: number; vat: number; total: number
}

const round2 = (n: number) => Math.round(n * 100) / 100
export const OTHER_SERVICES = 'Outros serviços'

export function totals(subtotal: number, vatRate: number) {
  const vat = round2(subtotal * vatRate / 100)
  return { vat, total: round2(subtotal + vat) }
}

// Registo de tempo já "achatado" (com o caso e a tarefa)
type FlatEntry = { minutes: number | null; amount: number | string | null; billable: boolean; case_id: string | null; task_id: string | null
  case_reference: string | null; case_title: string | null; task_title: string | null }
type InvoiceRow = { id: string; number: string; status: string; total: number | string; vat_rate: number | string | null; notes: string | null
  created_at: string; sent_at: string | null; sent_to: string | null; paid_at?: string | null; paid_amount?: number | string | null; paid_method?: string | null
  public_token?: string | null; client: any }

function buildFeeNote(inv: InvoiceRow, entries: FlatEntry[]): FeeNote {
  const byCase = new Map<string, FeeCase & { _lines: Map<string, FeeLine> }>()
  for (const e of entries) {
    const cid = e.case_id ?? 'sem-caso'
    let c = byCase.get(cid)
    if (!c) {
      c = { id: cid, reference: e.case_reference ?? '', title: e.case_title ?? 'Sem caso', lines: [], minutes: 0, amount: 0, _lines: new Map() }
      byCase.set(cid, c)
    }
    const key = e.task_id ?? 'outros'
    let l = c._lines.get(key)
    if (!l) { l = { key, title: e.task_id ? (e.task_title ?? 'Tarefa') : OTHER_SERVICES, minutes: 0, amount: 0, billable: false }; c._lines.set(key, l) }
    l.minutes += e.minutes ?? 0
    l.amount = round2(l.amount + Number(e.amount ?? 0))
    if (e.billable) l.billable = true
    c.minutes += e.minutes ?? 0
    c.amount = round2(c.amount + Number(e.amount ?? 0))
  }
  const cases = [...byCase.values()]
    .sort((a, b) => a.reference.localeCompare(b.reference, 'pt', { numeric: true }))
    .map(({ _lines, ...c }) => ({
      ...c,
      // Tarefas pela ordem do primeiro registo; "Outros serviços" no fim
      lines: [..._lines.values()].sort((a, b) => Number(a.key === 'outros') - Number(b.key === 'outros')),
    }))
  const subtotal = Number(inv.total)
  const vatRate = Number(inv.vat_rate ?? 0)
  const client = inv.client ?? {}
  return {
    id: inv.id, number: inv.number, status: inv.status, createdAt: inv.created_at, notes: inv.notes,
    sentAt: inv.sent_at, sentTo: inv.sent_to, paidAt: inv.paid_at ?? null,
    paidAmount: inv.paid_amount == null ? null : Number(inv.paid_amount), paidMethod: inv.paid_method ?? null, token: inv.public_token ?? null,
    client: { id: client.id, name: client.name ?? '—', nif: client.nif ?? null, address: client.address ?? null, email: client.email ?? null },
    cases, minutes: cases.reduce((s, c) => s + c.minutes, 0), subtotal, vatRate, ...totals(subtotal, vatRate),
  }
}

// Backoffice (sessão da equipa, RLS)
export async function loadFeeNote(db: SupabaseClient, id: string): Promise<FeeNote | null> {
  const [{ data: inv }, entries] = await Promise.all([
    db.from('invoices').select('id, number, status, total, vat_rate, notes, created_at, sent_at, sent_to, paid_at, paid_amount, paid_method, public_token, client:clients(id, name, nif, address, email)').eq('id', id).maybeSingle(),
    fetchAll((a, b) => db.from('time_entries')
      .select('minutes, amount, billable, started_at, case_id, task_id, case:cases(reference, title), task:tasks(title)')
      .eq('invoice_id', id).order('started_at').order('id').range(a, b)),
  ])
  if (!inv) return null
  return buildFeeNote(inv as InvoiceRow, (entries as any[]).map(e => ({
    minutes: e.minutes, amount: e.amount, billable: e.billable, case_id: e.case_id, task_id: e.task_id,
    case_reference: e.case?.reference ?? null, case_title: e.case?.title ?? null, task_title: e.task?.title ?? null,
  })))
}

// Página pública da nota (link secreto): função reservada ao servidor
export async function loadPublicFeeNote(admin: SupabaseClient, token: string): Promise<{ note: FeeNote; tpl: BillingTemplate } | null> {
  if (!/^[0-9a-f]{40,128}$/.test(token)) return null
  const { data, error } = await admin.rpc('fee_note_public', { p_token: token })
  if (error) { console.error('[nota pública]', error); return null }
  if (!data) return null
  const j = data as InvoiceRow & { entries: FlatEntry[]; template: any }
  const tpl: BillingTemplate = j.template ? { ...TEMPLATE_DEFAULTS, ...j.template, vat_rate: Number(j.template.vat_rate) } : TEMPLATE_DEFAULTS
  return { note: buildFeeNote(j, j.entries ?? []), tpl }
}

// Exemplo para pré-visualizar o modelo
export function sampleNote(vatRate: number): FeeNote {
  const subtotal = 1230
  return {
    id: 'exemplo', number: `NH-${new Date().getFullYear()}-0001`, status: 'rascunho', createdAt: new Date().toISOString(), notes: null,
    sentAt: null, sentTo: null, paidAt: null, paidAmount: null, paidMethod: null, token: null,
    client: { id: '', name: 'Cliente Exemplo, Lda.', nif: '500 000 000', address: 'Rua Exemplo, 1\n8200-000 Albufeira', email: 'cliente@exemplo.pt' },
    cases: [
      { id: 'a', reference: '120.0001', title: 'Ação de despejo', minutes: 570, amount: 1050, lines: [
        { key: '1', title: 'Análise de documentação e contrato', minutes: 120, amount: 240, billable: true },
        { key: '2', title: 'Petição inicial', minutes: 300, amount: 600, billable: true },
        { key: '3', title: 'Reunião interna de preparação', minutes: 45, amount: 0, billable: false },
        { key: 'outros', title: OTHER_SERVICES, minutes: 105, amount: 210, billable: true },
      ] },
      { id: 'b', reference: '120.0002', title: 'Contrato de arrendamento', minutes: 90, amount: 180, lines: [
        { key: '4', title: 'Revisão do contrato', minutes: 90, amount: 180, billable: true },
      ] },
    ],
    minutes: 660, subtotal, vatRate, ...totals(subtotal, vatRate),
  }
}
