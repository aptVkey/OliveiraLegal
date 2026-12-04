import 'server-only'
import { eur, fmtDate } from '@/lib/format'
import { C, h, isEmailConfigured, nl, send, shell } from '@/lib/booking/email'
import { fill, type BillingTemplate, type FeeNote } from './note'

export { isEmailConfigured }

const FROM = process.env.BOOKING_EMAIL_FROM ?? ''

export function feeNoteVars(note: FeeNote) {
  return {
    cliente: note.client.name,
    numero: note.number,
    total: eur(note.total),
    casos: note.cases.map(c => [c.reference, c.title].filter(Boolean).join(' · ')).join('; '),
    data: fmtDate(note.createdAt),
  }
}

// E-mail ao cliente, a partir do modelo (o texto do modelo é sempre tratado como texto, nunca como HTML)
export function feeNoteEmail(note: FeeNote, tpl: BillingTemplate) {
  const vars = feeNoteVars(note)
  const subject = fill(tpl.email_subject, vars).trim() || `Nota de honorários ${note.number}`
  const summary = `<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="margin:22px 0 4px;background:${C.ivory};border:1px solid ${C.rule};border-radius:14px"><tr>
<td style="padding:16px 20px;font-size:11px;letter-spacing:.14em;text-transform:uppercase;color:${C.muted}">Nota ${h(note.number)}<br><span style="font-size:12px;letter-spacing:0;text-transform:none">${h(vars.data)} · PDF em anexo</span></td>
<td align="right" style="padding:16px 20px;font:400 24px/1 Georgia,'Times New Roman',serif;color:${C.olive}">${h(vars.total)}</td></tr></table>`
  const html = shell({
    title: 'Nota de honorários',
    preheader: `Nota de honorários ${note.number} · ${vars.total}`,
    body: `<p style="margin:0">${nl(fill(tpl.email_body, vars))}</p>${summary}`,
    footer: nl(tpl.office_details),
  })
  const text = `${fill(tpl.email_body, vars)}\n\n— Nota ${note.number} · ${vars.total} (PDF em anexo)`
  return { subject, html, text }
}

export async function sendFeeNoteEmail(note: FeeNote, tpl: BillingTemplate, to: string, pdf: Buffer) {
  if (!isEmailConfigured) return false
  const { subject, html, text } = feeNoteEmail(note, tpl)
  return send({
    from: FROM, to: [to], subject, html, text,
    ...(tpl.reply_to ? { reply_to: tpl.reply_to } : {}),
    ...(tpl.bcc ? { bcc: [tpl.bcc] } : {}),
    attachments: [{ filename: `${note.number}.pdf`, content: pdf.toString('base64') }],
  })
}
