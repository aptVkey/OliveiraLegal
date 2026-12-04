import type { Metadata } from 'next'
import Link from 'next/link'
import { notFound } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { INVOICE_STATUS, label } from '@/lib/labels'
import { eur, fmtDate, fmtDateTime, fmtMinutes, todayISO } from '@/lib/format'
import { loadFeeNote } from '@/lib/billing/note'
import { isEmailConfigured } from '@/lib/billing/email'
import { syncFeeNotePayment } from '@/lib/billing/payment'
import { isOnlinePaymentReady, isPublicNoteReady, noteUrl } from '@/lib/billing/links'
import { CopyButton } from '@/components/copy-button'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { Badge, BackLink, Empty, PageHead } from '@/components/ui'
import { cancelPreInvoice, markIssued, sendFeeNote, undoFeeNotePayment } from '../actions'
import { MarkPaidButton } from './pay-modal'

export const metadata: Metadata = { title: 'Nota de honorários' }

const EVENT: Record<string, string> = {
  enviada: 'Enviada por e-mail', email_aberto: 'E-mail aberto (indicativo)', visualizada: 'Nota aberta pelo cliente',
  pdf_descarregado: 'PDF descarregado', pagamento_iniciado: 'Clicou em pagar', paga: 'Pagamento recebido',
  pagamento_anulado: 'Pagamento desfeito', pagamento_duplicado: 'Pagamento a mais reembolsado',
}
const ORIGIN: Record<string, string> = { email: 'pelo e-mail', pdf: 'pelo PDF', pagina: 'na página', link: 'pelo link', stripe: 'Stripe',
  transferencia: 'transferência', numerario: 'numerário', mbway: 'MB WAY', outro: 'outro meio' }
const METHOD: Record<string, string> = { transferencia: 'transferência bancária', numerario: 'numerário', mbway: 'MB WAY', outro: 'outro meio' }

function fmtSeconds(s: number) {
  if (!s) return '0 s'
  const m = Math.floor(s / 60), r = s % 60
  return m >= 60 ? `${Math.floor(m / 60)} h ${m % 60} min` : m ? `${m} min${r ? ` ${r} s` : ''}` : `${r} s`
}

function Tile({ label, value, hint }: { label: string; value: string | null; hint?: string }) {
  return (
    <div className={value ? undefined : 'is-off'}>
      <p className="track__label">{label}</p>
      <p className="track__value">{value ?? '—'}</p>
      {hint && value && <p className="track__hint">{hint}</p>}
    </div>
  )
}

export default async function NotaHonorarios({ params }: { params: Promise<{ id: string }> }) {
  const me = await requireMember()
  if (!CAN.billing(me.role)) return <Empty title="Sem acesso">A faturação está disponível apenas para sócios e financeiro.</Empty>
  const { id } = await params
  if (!/^[0-9a-f-]{36}$/i.test(id)) notFound()
  const db = await createClient()
  const load = () => Promise.all([
    loadFeeNote(db, id),
    db.from('fee_note_views').select('id, started_at, last_seen_at, active_seconds, max_scroll, origin, device, browser, os, city, country')
      .eq('invoice_id', id).order('started_at', { ascending: false }).limit(200),
    db.from('fee_note_events').select('id, kind, origin, at').eq('invoice_id', id).order('at', { ascending: false }).limit(300),
  ])
  let [note, { data: views }, { data: events }] = await load()
  if (!note) notFound()
  // Pagamento iniciado mas ainda sem confirmação do webhook: confirma no Stripe
  if (!note.paidAt && note.status !== 'anulada' && (events ?? []).some(e => e.kind === 'pagamento_iniciado') && await syncFeeNotePayment(id)) {
    ;[note, { data: views }, { data: events }] = await load()
    if (!note) notFound()
  }
  const ev = events ?? [], vs = views ?? []
  const first = (k: string) => ev.filter(e => e.kind === k).at(-1)?.at ?? null
  const count = (k: string) => ev.filter(e => e.kind === k).length
  const readSeconds = vs.reduce((s, v) => s + v.active_seconds, 0)
  const maxScroll = vs.reduce((m, v) => Math.max(m, v.max_scroll), 0)
  const link = isPublicNoteReady && note.token ? noteUrl(note.token, 'link') : null
  const pdf = `/backoffice/faturacao/${note.id}/pdf`

  return (
    <>
      <BackLink href="/backoffice/faturacao?vista=notas">Faturação</BackLink>
      <PageHead
        eyebrow={`Nota de honorários · ${label(INVOICE_STATUS, note.status)}`}
        title={note.number}
        desc={`${note.client.name}${note.client.nif ? ` · NIF ${note.client.nif}` : ''} · ${fmtDate(note.createdAt)}`}
        actions={<>
          <a className="btn btn--ghost btn--sm" href={pdf} target="_blank" rel="noopener">Ver PDF</a>
          <a className="btn btn--ghost btn--sm" href={`${pdf}?d=1`}>Descarregar PDF</a>
          {note.status === 'rascunho' && <>
            <form action={markIssued}><input type="hidden" name="id" value={note.id} />
              <SubmitButton className="btn btn--ghost btn--sm" confirm="Confirma que a fatura oficial já foi emitida no software certificado?">Marcar fatura emitida</SubmitButton></form>
            <form action={cancelPreInvoice}><input type="hidden" name="id" value={note.id} />
              <SubmitButton className="btn btn--danger btn--sm" confirm="Anular esta nota? O tempo volta a ficar por faturar.">Anular</SubmitButton></form>
          </>}
        </>}
      />
      {note.status === 'anulada' && <p className="alert alert--error" style={{ marginBottom: '1rem' }}>Nota anulada. O tempo voltou a ficar por faturar.</p>}

      <div className="cols">
        <div className="stack">
          {note.cases.map(c => (
            <div className="card table-wrap" key={c.id}>
              <h2><span className="ref">{c.reference}</span> {c.title}</h2>
              <table className="table">
                <thead><tr><th>Tarefa</th><th className="num">Tempo</th><th className="num">Valor</th></tr></thead>
                <tbody>{c.lines.map(l => (
                  <tr key={l.key}>
                    <td>{l.title}{!l.billable && <span className="small muted"> · não faturável</span>}</td>
                    <td className="num">{fmtMinutes(l.minutes)}</td>
                    <td className="num">{eur(l.amount)}</td>
                  </tr>
                ))}</tbody>
                <tfoot><tr><td>Total do caso</td><td className="num">{fmtMinutes(c.minutes)}</td><td className="num">{eur(c.amount)}</td></tr></tfoot>
              </table>
            </div>
          ))}
          {!note.cases.length && <p className="small muted">Sem tarefas.</p>}
          <div className="card">
            <h2>Acompanhamento</h2>
            <div className="track">
              <Tile label="Enviada" value={note.sentAt ? fmtDateTime(note.sentAt) : null} />
              <Tile label="E-mail aberto" value={first('email_aberto') ? fmtDateTime(first('email_aberto')) : null} hint="Indicativo" />
              <Tile label="Visualizações" value={vs.length ? `${vs.length}×` : null} hint={vs.length ? `1.ª a ${fmtDateTime(vs.at(-1)!.started_at)}` : undefined} />
              <Tile label="Tempo de leitura" value={readSeconds ? fmtSeconds(readSeconds) : null} />
              <Tile label="Scroll máximo" value={vs.length ? `${maxScroll}%` : null} />
              <Tile label="PDF descarregado" value={count('pdf_descarregado') ? `${count('pdf_descarregado')}×` : null} />
              <Tile label="Pagamento" value={note.paidAt ? `Paga · ${eur(note.paidAmount)}` : count('pagamento_iniciado') ? `Iniciado ${count('pagamento_iniciado')}×` : null}
                hint={note.paidAt ? fmtDateTime(note.paidAt) : undefined} />
            </div>
            {link && (
              <div className="field">
                <label htmlFor="note-link">Link da nota (ver e pagar online)</label>
                <div className="inline-form" style={{ flexWrap: 'nowrap' }}>
                  <input id="note-link" readOnly value={link} style={{ flex: 1, minWidth: 0 }} />
                  <CopyButton text={link} />
                  <a className="btn btn--ghost btn--sm" href={link} target="_blank" rel="noopener noreferrer">Abrir</a>
                </div>
                <p className="small muted">Pode enviá-lo também por WhatsApp ou SMS. As suas próprias visitas a este link também ficam registadas.</p>
              </div>
            )}
            {!isPublicNoteReady && <p className="small muted">O acompanhamento precisa da chave de servidor do Supabase configurada na Vercel.</p>}
            {isPublicNoteReady && !isOnlinePaymentReady && <p className="small muted">O pagamento online fica disponível quando o Stripe e o webhook estiverem configurados.</p>}
            <div className="track-cols">
              <section>
                <h3 className="track__section">Visitas do cliente{vs.length ? ` · ${vs.length}` : ''}</h3>
                {vs.length ? (
                  <ul className="visits">{vs.slice(0, 12).map(v => (
                    <li key={v.id}>
                      <div className="visits__top">
                        <span>{fmtDateTime(v.started_at)}{ORIGIN[v.origin ?? ''] ? <span className="muted"> · {ORIGIN[v.origin ?? '']}</span> : null}</span>
                        <span className="nowrap">{fmtSeconds(v.active_seconds)}</span>
                      </div>
                      <div className="visits__meta">
                        <span>{[[v.device, v.browser, v.os].filter(Boolean).join(' · '), [v.city, v.country].filter(Boolean).join(', ')].filter(Boolean).join(' · ') || '—'}</span>
                        <span className="nowrap"><span className="scrollbar"><span style={{ width: `${v.max_scroll}%` }} /></span>{v.max_scroll}%</span>
                      </div>
                    </li>
                  ))}</ul>
                ) : <p className="small muted">O cliente ainda não abriu a nota.</p>}
                {vs.length > 12 && <p className="small muted" style={{ marginTop: '.4rem' }}>+ {vs.length - 12} visitas anteriores</p>}
              </section>
              <section>
                <h3 className="track__section">Linha do tempo</h3>
                {ev.length ? (
                  <ul className="timeline">{ev.slice(0, 40).map(e => (
                    <li key={e.id}><span>{EVENT[e.kind] ?? e.kind}{e.origin && ORIGIN[e.origin] ? <span className="muted"> · {ORIGIN[e.origin]}</span> : null}</span><span className="muted nowrap">{fmtDateTime(e.at)}</span></li>
                  ))}</ul>
                ) : <p className="small muted">Ainda sem acontecimentos.</p>}
              </section>
            </div>
          </div>
        </div>

        <div className="stack">
          <div className="card">
            <h2>Total</h2>
            <dl className="dl">
              <dt>Tempo total</dt><dd>{fmtMinutes(note.minutes)}</dd>
              <dt>Honorários</dt><dd>{eur(note.subtotal)}</dd>
              {note.vatRate > 0 && <><dt>IVA ({String(note.vatRate).replace('.', ',')}%)</dt><dd>{eur(note.vat)}</dd></>}
              <dt><strong>Total</strong></dt><dd><strong>{eur(note.total)}</strong></dd>
            </dl>
            {note.notes && <p className="small" style={{ marginTop: '1rem' }}>{note.notes}</p>}
            {note.status === 'emitida' && <p style={{ marginTop: '1rem' }}><Badge tone="ok">Fatura oficial emitida</Badge></p>}
          </div>

          {note.status !== 'anulada' && (
            <div className="card">
              <h2>Enviar ao cliente</h2>
              {note.sentAt && <p className="send-form__sent"><Badge tone="ok">Enviada</Badge> <span>para {note.sentTo} · {fmtDateTime(note.sentAt)}</span></p>}
              {isEmailConfigured ? (
                <ActionForm action={sendFeeNote} className="send-form">
                  <input type="hidden" name="id" value={note.id} />
                  <div className="field"><label htmlFor="to">E-mail do cliente</label>
                    <input id="to" name="to" type="email" required autoComplete="off" defaultValue={note.client.email ?? ''} placeholder="cliente@exemplo.pt" /></div>
                  <div className="send-form__foot">
                    <div className="send-form__att">
                      <span className="send-form__file">
                        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M14 3H7a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V8z" /><path d="M14 3v5h5" /></svg>
                        {note.number}.pdf
                      </span>
                      <Link className="link small" href="/backoffice/faturacao/modelo">Ver modelo do e-mail</Link>
                    </div>
                    <SubmitButton className="btn btn--sm" pendingText="A enviar…" confirm={`Enviar a nota ${note.number} (${eur(note.total)}) ao cliente?`}>{note.sentAt ? 'Enviar de novo' : 'Enviar por e-mail'}</SubmitButton>
                  </div>
                </ActionForm>
              ) : <p className="small muted">O envio de e-mails não está configurado no servidor. Descarregue o PDF e envie-o pelo seu e-mail.</p>}
            </div>
          )}

          {(note.paidAt || note.status !== 'anulada') && (
            <div className="card">
              <h2>Pagamento</h2>
              {note.paidAt ? (
                <>
                  <p className="small" style={{ marginBottom: '.75rem' }}>
                    <Badge tone="ok">Paga</Badge> {eur(note.paidAmount)} · {fmtDateTime(note.paidAt)}
                    {' · '}{note.paidMethod === 'stripe' || !note.paidMethod ? 'online (Stripe)' : (METHOD[note.paidMethod] ?? note.paidMethod)}
                  </p>
                  {note.paidMethod && note.paidMethod !== 'stripe' && (
                    <form action={undoFeeNotePayment}><input type="hidden" name="id" value={note.id} />
                      <SubmitButton className="btn btn--ghost btn--sm" pendingText="A desfazer…" confirm="Desfazer o registo deste pagamento? A nota volta a ficar por pagar.">Desfazer pagamento</SubmitButton></form>
                  )}
                </>
              ) : (
                <div className="pay-due">
                  <p className="small"><Badge tone="warn">Por pagar</Badge> {eur(note.total)}</p>
                  <MarkPaidButton noteId={note.id} number={note.number} total={note.total} today={todayISO()} />
                </div>
              )}
            </div>
          )}
        </div>
      </div>
    </>
  )
}
