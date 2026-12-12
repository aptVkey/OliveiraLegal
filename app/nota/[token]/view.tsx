import type { BillingTemplate, FeeNote } from '@/lib/billing/note'
import { eur, fmtDate, fmtMinutes } from '@/lib/format'
import { NoteTracker, PdfLink } from './tracker'
import { BrandLogo } from '@/components/brand-logo'

const lines = (s: string | null | undefined) => (s ?? '').split(/\r?\n/).filter(l => l.trim())

export function PublicNote({ note, tpl, token, origin, canPay, sp }: {
  note: FeeNote; tpl: BillingTemplate; token: string; origin: string; canPay: boolean
  sp: { pago?: string; pagamento?: string }
}) {
  const cancelled = note.status === 'anulada'
  const justPaid = sp.pago === '1' && !note.paidAt // o webhook pode chegar uns segundos depois
  return (
    <div className="pnote">
      <NoteTracker token={token} origin={origin} />
      <header className="pnote__band">
        <BrandLogo className="pnote__logo" />
        <div className="pnote__id">
          <p>Nota de honorários</p>
          <h1>{note.number}</h1>
          <p>{fmtDate(note.createdAt)}</p>
        </div>
      </header>

      <main className="pnote__main">
        {cancelled && <p className="alert alert--error" role="status">Esta nota de honorários foi anulada e não pode ser paga.</p>}
        {note.paidAt && (
          <section className="pnote__done" role="status" aria-labelledby="pnote-done">
            <span className="pnote__done-mark" aria-hidden="true">
              <svg viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round"><path d="M5 12.5l4.5 4.5L19 7.5" /></svg>
            </span>
            <div>
              <h2 id="pnote-done">Esta nota já está paga</h2>
              <p>Pagamento de {eur(note.paidAmount ?? note.total)} recebido a {fmtDate(note.paidAt)}{note.paidMethod === 'stripe' || !note.paidMethod ? ' (pagamento online)' : ''}. Obrigado.</p>
              <p>Enviaremos o recibo nos próximos dias{note.client.email ? ', para o seu e-mail' : ''}.</p>
              <p className="small muted">O link de pagamento já não está ativo e não é necessário pagar novamente.</p>
            </div>
          </section>
        )}
        {justPaid && <p className="alert alert--info" role="status">Pagamento concluído. A confirmação pode demorar alguns instantes a aparecer aqui.</p>}
        {sp.pagamento === 'pendente' && !note.paidAt && <p className="alert alert--info" role="status">Já existe um pagamento desta nota a aguardar confirmação (por exemplo, uma referência Multibanco). Assim que for pago, a nota fica marcada como paga.</p>}
        {sp.pagamento === 'indisponivel' && !note.paidAt && !cancelled && <p className="alert alert--info" role="status">O pagamento online não está disponível neste momento. Pode pagar por transferência bancária, com os dados indicados na nota.</p>}
        {sp.pagamento === 'erro' && !note.paidAt && <p className="alert alert--error">Não foi possível abrir o pagamento. Tente novamente dentro de instantes.</p>}

        <div className="pnote__grid">
          <div className="pnote__doc">
            <div className="pnote__parties">
              <div><p className="pnote__label">De</p>{lines(tpl.office_details).map((l, i) => <p key={i}>{l}</p>)}</div>
              <div><p className="pnote__label">Cliente</p><p><strong>{note.client.name}</strong></p>
                {note.client.nif && <p>NIF {note.client.nif}</p>}
                {lines(note.client.address).map((l, i) => <p key={i}>{l}</p>)}</div>
            </div>
            {tpl.intro_text.trim() && <p className="pnote__intro">{tpl.intro_text}</p>}

            {note.cases.map(c => (
              <section className="pnote__case" key={c.id}>
                <h2><span>{c.reference}</span> {c.title}</h2>
                <table>
                  <thead><tr><th>Tarefa</th><th className="num">Tempo</th><th className="num">Valor</th></tr></thead>
                  <tbody>{c.lines.map(l => (
                    <tr key={l.key}>
                      <td>{l.title}{!l.billable && <small>Não faturável</small>}</td>
                      <td className="num">{fmtMinutes(l.minutes)}</td>
                      <td className="num">{eur(l.amount)}</td>
                    </tr>
                  ))}</tbody>
                  <tfoot><tr><td>Total do caso</td><td className="num">{fmtMinutes(c.minutes)}</td><td className="num">{eur(c.amount)}</td></tr></tfoot>
                </table>
              </section>
            ))}
            {note.notes && <p className="pnote__notes">{note.notes}</p>}
            {tpl.footer_text.trim() && <div className="pnote__footer">{lines(tpl.footer_text).map((l, i) => <p key={i}>{l}</p>)}</div>}
          </div>

          <aside className="pnote__aside">
            <div className="pnote__total">
              <dl>
                <dt>Tempo total</dt><dd>{fmtMinutes(note.minutes)}</dd>
                <dt>Honorários</dt><dd>{eur(note.subtotal)}</dd>
                {note.vatRate > 0 && <><dt>IVA ({String(note.vatRate).replace('.', ',')}%)</dt><dd>{eur(note.vat)}</dd></>}
              </dl>
              <p className="pnote__grand"><span>Total</span><span>{eur(note.total)}</span></p>
              {canPay && <>
                <a className="btn pnote__pay" href={`/nota/${token}/pagar?o=pagina`}>Pagar online</a>
                <p className="small muted">Cartão, MB WAY ou Multibanco. Pagamento seguro processado pela Stripe.</p>
              </>}
              {note.paidAt && <p className="pnote__paid">Paga</p>}
              <PdfLink className="btn btn--ghost pnote__pdf" href={`/nota/${token}/pdf?o=pagina`}>Descarregar PDF</PdfLink>
            </div>
          </aside>
        </div>
        <p className="pnote__privacy small muted">Esta página é privada e acessível apenas através do link enviado. Para acompanhamento do envio, registamos a abertura da página, o tempo de leitura e o dispositivo usado (sem guardar o endereço IP).</p>
      </main>
    </div>
  )
}
