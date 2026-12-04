import type { Metadata } from 'next'
import { notFound } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { getMembers } from '@/lib/queries'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { BackLink, PageHead } from '@/components/ui'
import { deleteClientRecord, updateClientRecord } from '../../actions'
import { ClientFields } from '../../client-fields'

export const metadata: Metadata = { title: 'Editar cliente' }

export default async function EditarCliente({ params }: { params: Promise<{ id: string }> }) {
  const me = await requireMember()
  const { id } = await params
  const db = await createClient()
  const [{ data: client }, members] = await Promise.all([
    db.from('clients').select('*').eq('id', id).maybeSingle(),
    getMembers(),
  ])
  if (!client) notFound()

  return (
    <>
      <BackLink href="/backoffice/clientes">Clientes</BackLink>
      <PageHead eyebrow={`Cliente nº ${client.number}`} title={<>Editar <em>{client.name}</em></>} />
      <div className="card">
        <ActionForm action={updateClientRecord} className="form">
          <input type="hidden" name="id" value={client.id} />
          <input type="hidden" name="back" value="lista" />
          <ClientFields client={client} members={members} canEditNumber={me.role === 'socio'} />
          <div className="form__actions"><SubmitButton>Guardar alterações</SubmitButton></div>
        </ActionForm>
      </div>

      {me.role === 'socio' && (
        <div className="card danger-zone" style={{ marginTop: '1.25rem' }}>
          <h2>Apagar cliente</h2>
          <p className="small muted">Apaga o cliente, a equipa associada e as notas. Só é possível se não tiver casos nem notas de honorários; caso contrário, arquive-o.</p>
          <ActionForm action={deleteClientRecord}>
            <input type="hidden" name="id" value={client.id} />
            <SubmitButton className="btn btn--danger btn--sm" pendingText="A apagar…"
              confirm={`Apagar definitivamente o cliente "${client.name}"? Esta ação não pode ser desfeita.`}>Apagar cliente</SubmitButton>
          </ActionForm>
        </div>
      )}
    </>
  )
}
