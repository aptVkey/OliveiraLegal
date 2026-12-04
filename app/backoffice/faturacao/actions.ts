'use server'

import { revalidatePath } from 'next/cache'
import { redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { dbError, num, str, type FormState } from '@/lib/forms'
import { getTemplate, loadFeeNote } from '@/lib/billing/note'
import { renderFeeNotePdf } from '@/lib/billing/pdf'
import { isEmailConfigured, sendFeeNoteEmail } from '@/lib/billing/email'
import { isOnlinePaymentReady, isPublicNoteReady, noteUrl, payUrl, pixelUrl } from '@/lib/billing/links'
import { closeFeeNoteCheckout } from '@/lib/billing/payment'

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i
const EMAIL = /^[^@\s]+@[^@\s]+\.[^@\s]+$/

async function requireManager() {
  const me = await requireMember()
  if (!CAN.billing(me.role)) throw new Error('Não tem permissão para faturar.')
  return me
}

// Nota de honorários com as tarefas escolhidas (e o tempo sem tarefa dos casos escolhidos)
export async function createFeeNote(_: FormState, fd: FormData): Promise<FormState> {
  await requireManager()
  const client = str(fd, 'client_id')
  if (!client || !UUID.test(client)) return { error: 'Cliente em falta.' }
  const ids = (k: string) => [...new Set(fd.getAll(k).map(String).filter(v => UUID.test(v)))]
  const tasks = ids('task'), cases = ids('case_other')
  if (!tasks.length && !cases.length) return { error: 'Escolha pelo menos uma tarefa.' }
  const vat = num(fd, 'vat_rate')
  if (vat == null || vat < 0 || vat > 100) return { error: 'Escolha a taxa de IVA.' }
  const db = await createClient()
  const { data, error } = await db.rpc('create_fee_note', { p_client: client, p_tasks: tasks, p_cases: cases, p_notes: str(fd, 'notes'), p_vat: vat })
  if (error) return { error: dbError(error) }
  revalidatePath('/backoffice', 'layout')
  redirect(`/backoffice/faturacao/${data}`)
}

export async function saveTemplate(_: FormState, fd: FormData): Promise<FormState> {
  await requireManager()
  const text = (k: string, max = 4000) => (String(fd.get(k) ?? '')).replace(/\r\n/g, '\n').trim().slice(0, max)
  const vat = num(fd, 'vat_rate')
  if (vat == null || vat < 0 || vat > 100) return { error: 'IVA inválido (0 a 100).' }
  const reply = str(fd, 'reply_to'), bcc = str(fd, 'bcc')
  if (reply && !EMAIL.test(reply)) return { error: 'O e-mail de resposta não é válido.' }
  if (bcc && !EMAIL.test(bcc)) return { error: 'O e-mail de cópia não é válido.' }
  const subject = text('email_subject', 200)
  if (!subject) return { error: 'O assunto do e-mail não pode ficar vazio.' }
  const db = await createClient()
  const { error } = await db.from('billing_template').update({
    office_details: text('office_details'), intro_text: text('intro_text'), footer_text: text('footer_text'),
    vat_rate: vat, email_subject: subject, email_body: text('email_body', 8000),
    reply_to: reply, bcc, updated_at: new Date().toISOString(),
  }).eq('id', 1)
  if (error) return { error: dbError(error) }
  revalidatePath('/backoffice/faturacao/modelo')
  return { ok: true, message: 'Modelo guardado.' }
}

export async function sendFeeNote(_: FormState, fd: FormData): Promise<FormState> {
  await requireManager()
  const id = str(fd, 'id'), to = str(fd, 'to')
  if (!id || !UUID.test(id)) return { error: 'Nota em falta.' }
  if (!to || !EMAIL.test(to)) return { error: 'Indique um e-mail válido.' }
  if (!isEmailConfigured) return { error: 'O envio de e-mails não está configurado no servidor.' }
  const db = await createClient()
  const [note, tpl] = await Promise.all([loadFeeNote(db, id), getTemplate(db)])
  if (!note) return { error: 'Nota não encontrada.' }
  if (note.status === 'anulada') return { error: 'Esta nota foi anulada.' }
  // Links da página online (acompanhamento) e do pagamento: no e-mail e dentro do PDF
  const tok = isPublicNoteReady ? note.token : null
  const pay = tok && isOnlinePaymentReady && !note.paidAt && note.total > 0
  const pdf = await renderFeeNotePdf(note, tpl, tok ? { view: noteUrl(tok, 'pdf'), pay: pay ? payUrl(tok, 'pdf') : null } : undefined)
  const ok = await sendFeeNoteEmail(note, tpl, to, pdf,
    tok ? { view: noteUrl(tok, 'email'), pay: pay ? payUrl(tok, 'email') : null, pixel: pixelUrl(tok) } : undefined)
  if (!ok) return { error: 'Não foi possível enviar o e-mail. Tente novamente.' }
  const { error } = await db.rpc('mark_fee_note_sent', { p_invoice: id, p_to: to })
  if (error) console.error('[nota enviada]', error)
  revalidatePath(`/backoffice/faturacao/${id}`)
  revalidatePath('/backoffice/faturacao')
  return { ok: true, message: `Enviada para ${to}.` }
}

export async function markIssued(fd: FormData) {
  await requireManager()
  const id = str(fd, 'id')
  if (!id) return
  const db = await createClient()
  const { error } = await db.from('invoices').update({ status: 'emitida' }).eq('id', id).eq('status', 'rascunho')
  if (error) throw new Error(dbError(error))
  revalidatePath('/backoffice/faturacao')
  revalidatePath(`/backoffice/faturacao/${id}`)
}

export async function cancelPreInvoice(fd: FormData) {
  await requireManager()
  const id = str(fd, 'id')
  if (!id) return
  const db = await createClient()
  const { error } = await db.rpc('cancel_pre_invoice', { p_invoice: id })
  if (error) throw new Error(dbError(error))
  await closeFeeNoteCheckout(id) // o link de pagamento deixa de aceitar pagamentos
  revalidatePath('/backoffice', 'layout')
}

// Pagamento recebido fora do Stripe (transferência, numerário, MB WAY…)
export async function markFeeNotePaid(_: FormState, fd: FormData): Promise<FormState> {
  await requireManager()
  const id = str(fd, 'id'), method = str(fd, 'method'), date = str(fd, 'date'), amount = num(fd, 'amount')
  if (!id || !UUID.test(id)) return { error: 'Nota em falta.' }
  if (!date || !/^\d{4}-\d{2}-\d{2}$/.test(date)) return { error: 'Indique a data do pagamento.' }
  if (amount == null || amount <= 0) return { error: 'Indique o valor recebido.' }
  const db = await createClient()
  const { error } = await db.rpc('mark_fee_note_paid', { p_invoice: id, p_method: method, p_date: date, p_amount: amount })
  if (error) return { error: dbError(error) }
  await closeFeeNoteCheckout(id) // o link de pagamento deixa de aceitar pagamentos
  revalidatePath('/backoffice/faturacao')
  revalidatePath(`/backoffice/faturacao/${id}`)
  return { ok: true, message: 'Pagamento registado. A nota está paga.' }
}

export async function undoFeeNotePayment(fd: FormData) {
  await requireManager()
  const id = str(fd, 'id')
  if (!id || !UUID.test(id)) return
  const db = await createClient()
  const { error } = await db.rpc('undo_fee_note_payment', { p_invoice: id })
  if (error) throw new Error(dbError(error))
  revalidatePath('/backoffice/faturacao')
  revalidatePath(`/backoffice/faturacao/${id}`)
}
