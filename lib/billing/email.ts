import 'server-only'
import { eur, fmtDate } from '@/lib/format'
import { C, h, isEmailConfigured, nl, send, shell } from '@/lib/booking/email'
import { fill, type BillingTemplate, type FeeNote } from './note'

export { isEmailConfigured }

const FROM = process.env.BOOKING_EMAIL_FROM ?? ''
const SANS = "'Helvetica Neue',Helvetica,Arial,sans-serif"

export type EmailLinks = { view: string; pay: string | null; pixel: string | null }

export function feeNoteVars(note: FeeNote, link = '') {
  return {
    cliente: note.client.name,
    numero: note.number,
    total: eur(note.total),
    casos: note.cases.map(c => [c.reference, c.title].filter(Boolean).join(' · ')).join('; '),
    data: fmtDate(note.createdAt),
    link,
  }
}

const btn = (href: string, label: string, solid = true) =>
  `<table role="presentation" cellpadding="0" cellspacing="0" style="display:inline-table;margin:0 8px 10px 0"><tr><td style="border-radius:999px;${solid ? `background:${C.olive}` : `border:1px solid ${C.olive}`}">
<a href="${h(href)}" style="display:inline-block;padding:13px 24px;font:400 14px/1 ${SANS};letter-spacing:.03em;color:${solid ? C.ivory : C.olive};text-decoration:none;border-radius:999px">${label}</a></td></tr></table>`

// E-mail ao cliente, a partir do modelo (o texto do modelo é sempre tratado como texto, nunca como HTML)
export function feeNoteEmail(note: FeeNote, tpl: BillingTemplate, links?: EmailLinks) {
  const vars = feeNoteVars(note, links?.view ?? '')
  const subject = fill(tpl.email_subject, vars).trim() || `Nota de honorários ${note.number}`
  const summary = `<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="margin:22px 0 18px;background:${C.ivory};border:1px solid ${C.rule};border-radius:14px"><tr>
<td style="padding:16px 20px;font-size:11px;letter-spacing:.14em;text-transform:uppercase;color:${C.muted}">Nota ${h(note.number)}<br><span style="font-size:12px;letter-spacing:0;text-transform:none">${h(vars.data)} · PDF em anexo</span></td>
<td align="right" style="padding:16px 20px;font:400 24px/1 Georgia,'Times New Roman',serif;color:${C.olive}">${h(vars.total)}</td></tr></table>`
  const actions = links ? `<div style="margin:0 0 6px">${links.pay ? btn(links.pay, `Pagar online · ${h(vars.total)}`) : ''}${btn(links.view, 'Ver a nota online', !links.pay)}</div>
${links.pay ? `<p style="margin:4px 0 0;font-size:12px;color:${C.muted}">Pagamento seguro por cartão, MB WAY ou Multibanco, processado pela Stripe.</p>` : ''}` : ''
  const pixel = links?.pixel ? `<img src="${h(links.pixel)}" width="1" height="1" alt="" style="display:block;width:1px;height:1px;border:0;opacity:0">` : ''
  const html = shell({
    title: 'Nota de honorários',
    preheader: `Nota de honorários ${note.number} · ${vars.total}`,
    body: `<p style="margin:0">${nl(fill(tpl.email_body, vars))}</p>${summary}${actions}${pixel}`,
    footer: nl(tpl.office_details),
  })
  const text = `${fill(tpl.email_body, vars)}\n\n— Nota ${note.number} · ${vars.total} (PDF em anexo)` +
    (links ? `\nVer a nota online: ${links.view}${links.pay ? `\nPagar online: ${links.pay}` : ''}` : '')
  return { subject, html, text }
}

export async function sendFeeNoteEmail(note: FeeNote, tpl: BillingTemplate, to: string, pdf: Buffer, links?: EmailLinks) {
  if (!isEmailConfigured) return false
  const { subject, html, text } = feeNoteEmail(note, tpl, links)
  return send({
    from: FROM, to: [to], subject, html, text,
    ...(tpl.reply_to ? { reply_to: tpl.reply_to } : {}),
    ...(tpl.bcc ? { bcc: [tpl.bcc] } : {}),
    attachments: [{ filename: `${note.number}.pdf`, content: pdf.toString('base64') }],
  })
}
