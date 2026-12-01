import 'server-only'
import { bookingDb } from './server'
import { sendBookingEmails, sendCancellationEmails, type CancelContext, type EmailContext } from './email'

// Envia os e-mails de uma marcação paga e regista o envio (usado pelo webhook e pelo backoffice)
export async function deliverBookingEmails(id: string): Promise<{ ok: boolean; reason?: string }> {
  const db = bookingDb()
  const { data, error } = await db.rpc('booking_email_context', { p_id: id })
  if (error || !data) return { ok: false, reason: 'Marcação não encontrada ou ainda não paga.' }
  const sent = await sendBookingEmails(data as EmailContext)
  if (!sent.client || !sent.office) return { ok: false, reason: 'O envio de e-mail não está configurado ou falhou.' }
  await db.rpc('booking_mark_emailed', { p_id: id })
  return { ok: true }
}

// E-mail ao cliente (e cópia ao escritório) quando uma consulta é cancelada, com ou sem reembolso
export async function deliverCancellationEmails(id: string): Promise<{ ok: boolean; reason?: string }> {
  const { data, error } = await bookingDb().rpc('booking_cancel_context', { p_id: id })
  if (error || !data) return { ok: false, reason: 'Marcação não encontrada ou não cancelada.' }
  const sent = await sendCancellationEmails(data as CancelContext)
  if (!sent.client) return { ok: false, reason: 'O envio de e-mail não está configurado ou falhou.' }
  return { ok: true }
}
