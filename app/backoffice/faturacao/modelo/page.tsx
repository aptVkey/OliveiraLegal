import type { Metadata } from 'next'
import { requireMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { getTemplate, PLACEHOLDERS, sampleNote } from '@/lib/billing/note'
import { feeNoteEmail, isEmailConfigured } from '@/lib/billing/email'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { BackLink, Empty, PageHead } from '@/components/ui'
import { saveTemplate } from '../actions'

export const metadata: Metadata = { title: 'Modelo da nota de honorários' }

export default async function Modelo() {
  const me = await requireMember()
  if (!CAN.billing(me.role)) return <Empty title="Sem acesso">A faturação está disponível apenas para sócios e financeiro.</Empty>
  const tpl = await getTemplate(await createClient())
  const email = feeNoteEmail(sampleNote(tpl.vat_rate), tpl, { view: 'https://www.oliveiralegal.com/nota/exemplo', pay: 'https://www.oliveiralegal.com/nota/exemplo/pagar', pixel: null })

  return (
    <>
      <BackLink href="/backoffice/faturacao">Faturação</BackLink>
      <PageHead eyebrow="Faturação" title="Modelo da nota de honorários"
        desc="Texto do PDF e do e-mail que o cliente recebe. Guarde para atualizar as pré-visualizações."
        actions={<a className="btn btn--ghost btn--sm" href="/backoffice/faturacao/modelo/pdf" target="_blank" rel="noopener">Pré-visualizar PDF</a>} />

      <div className="cols">
        <div className="stack">
          <ActionForm action={saveTemplate} className="form">
            <div className="card">
              <h2>PDF</h2>
              <div className="field"><label htmlFor="office_details">Dados do escritório (caixa "De" e rodapé do e-mail)</label>
                <textarea id="office_details" name="office_details" rows={5} defaultValue={tpl.office_details} placeholder={'Nome\nMorada\nNIF · Cédula profissional\nTelefone · E-mail'} /></div>
              <div className="field"><label htmlFor="intro_text">Texto antes da lista de casos</label>
                <textarea id="intro_text" name="intro_text" rows={3} defaultValue={tpl.intro_text} /></div>
              <div className="field"><label htmlFor="footer_text">Texto final (pagamento, IBAN, notas legais)</label>
                <textarea id="footer_text" name="footer_text" rows={4} defaultValue={tpl.footer_text} /></div>
              <div className="field"><label htmlFor="vat_rate">IVA (%)</label>
                <input id="vat_rate" name="vat_rate" inputMode="decimal" defaultValue={String(tpl.vat_rate).replace('.', ',')} style={{ maxWidth: '8rem' }} />
                <p className="small muted">Aplicado às notas novas. 0 = sem IVA na nota.</p></div>
            </div>
            <div className="card">
              <h2>E-mail ao cliente</h2>
              <div className="field"><label htmlFor="email_subject">Assunto</label>
                <input id="email_subject" name="email_subject" defaultValue={tpl.email_subject} maxLength={200} /></div>
              <div className="field"><label htmlFor="email_body">Mensagem</label>
                <textarea id="email_body" name="email_body" rows={9} defaultValue={tpl.email_body} /></div>
              <p className="small muted" style={{ marginBottom: '1rem' }}>
                Campos automáticos: {Object.entries(PLACEHOLDERS).map(([k, v], i) => <span key={k}>{i ? ' · ' : ''}<code>{`{${k}}`}</code> {v.toLowerCase()}</span>)}
              </p>
              <div className="field"><label htmlFor="reply_to">Respostas do cliente para (opcional)</label>
                <input id="reply_to" name="reply_to" type="email" defaultValue={tpl.reply_to ?? ''} placeholder="geral@oliveiralegal.com" /></div>
              <div className="field"><label htmlFor="bcc">Cópia oculta para o escritório (opcional)</label>
                <input id="bcc" name="bcc" type="email" defaultValue={tpl.bcc ?? ''} /></div>
              {!isEmailConfigured && <p className="alert alert--info small">O envio de e-mails ainda não está configurado no servidor: o PDF pode ser descarregado na mesma.</p>}
            </div>
            <div className="form__actions"><SubmitButton>Guardar modelo</SubmitButton></div>
          </ActionForm>
        </div>
        <div className="stack">
          <div className="card">
            <h2>Pré-visualização do e-mail</h2>
            <p className="small muted" style={{ marginBottom: '.75rem' }}><strong>Assunto:</strong> {email.subject} · com o PDF em anexo</p>
            <iframe className="email-preview" title="Pré-visualização do e-mail" srcDoc={email.html} sandbox="" />
          </div>
        </div>
      </div>
    </>
  )
}
