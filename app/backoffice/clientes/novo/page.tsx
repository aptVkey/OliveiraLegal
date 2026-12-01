import type { Metadata } from 'next'
import { requireMember } from '@/lib/auth'
import { getMembers } from '@/lib/queries'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { BackLink, PageHead } from '@/components/ui'
import { createClientRecord } from '../actions'
import { ClientFields } from '../client-fields'

export const metadata: Metadata = { title: 'Novo cliente' }

export default async function NovoCliente() {
  const me = await requireMember()
  const members = await getMembers()
  return (
    <>
      <BackLink href="/backoffice/clientes">Clientes</BackLink>
      <PageHead eyebrow="Escritório" title={<>Novo <em>cliente</em></>} />
      <div className="card">
        <ActionForm action={createClientRecord} className="form">
          <ClientFields client={null} members={members} meId={me.id} canEditNumber={me.role === 'socio'} />
          <div className="form__actions"><SubmitButton>Criar cliente</SubmitButton></div>
        </ActionForm>
      </div>
    </>
  )
}
