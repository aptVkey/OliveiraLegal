import type { Metadata } from 'next'
import Link from 'next/link'
import { notFound } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { INVOICE_STATUS, label } from '@/lib/labels'
import { eur, fmtDate, fmtDateTime, fmtMinutes } from '@/lib/format'
import { loadFeeNote } from '@/lib/billing/note'
import { isEmailConfigured } from '@/lib/billing/email'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { Badge, BackLink, Empty, PageHead } from '@/components/ui'
import { cancelPreInvoice, markIssued, sendFeeNote } from '../actions'

export const metadata: Metadata = { title: 'Nota de honorários' }

export default async function NotaHonorarios({ params }: { params: Promise<{ id: string }> }) {
  const me = await requireMember()
  if (!CAN.billing(me.role)) return <Empty title="Sem acesso">A faturação está disponível apenas para sócios e financeiro.</Empty>
  const { id } = await params
  if (!/^[0-9a-f-]{36}$/i.test(id)) notFound()
  const note = await loadFeeNote(await createClient(), id)
  if (!note) notFound()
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
              {note.sentAt && <p className="small" style={{ marginBottom: '.75rem' }}><Badge tone="ok">Enviada</Badge> para {note.sentTo} · {fmtDateTime(note.sentAt)}</p>}
              {isEmailConfigured ? (
                <ActionForm action={sendFeeNote} className="form">
                  <input type="hidden" name="id" value={note.id} />
                  <div className="field"><label htmlFor="to">E-mail do cliente</label>
                    <input id="to" name="to" type="email" required defaultValue={note.client.email ?? ''} /></div>
                  <p className="small muted">Vai o e-mail do <Link className="link" href="/backoffice/faturacao/modelo">modelo</Link> com o PDF em anexo.</p>
                  <div className="form__actions">
                    <SubmitButton pendingText="A enviar…" confirm={`Enviar a nota ${note.number} (${eur(note.total)}) ao cliente?`}>{note.sentAt ? 'Enviar de novo' : 'Enviar por e-mail'}</SubmitButton>
                  </div>
                </ActionForm>
              ) : <p className="small muted">O envio de e-mails não está configurado no servidor. Descarregue o PDF e envie-o pelo seu e-mail.</p>}
            </div>
          )}
        </div>
      </div>
    </>
  )
}
