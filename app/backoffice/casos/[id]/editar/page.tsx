import type { Metadata } from 'next'
import { notFound } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { getAreas, getMembers } from '@/lib/queries'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { BackLink, PageHead } from '@/components/ui'
import { deleteCase, updateCase } from '../../actions'
import { CaseFields } from '../../case-fields'

export const metadata: Metadata = { title: 'Editar caso' }

export default async function EditarCaso({ params }: { params: Promise<{ id: string }> }) {
  const me = await requireMember()
  const { id } = await params
  const db = await createClient()
  const [{ data: k }, members, areas] = await Promise.all([
    db.from('cases').select('*, client:clients(number, name)').eq('id', id).maybeSingle(),
    getMembers(), getAreas(),
  ])
  if (!k) notFound()

  return (
    <>
      <BackLink href="/backoffice/casos">Casos</BackLink>
      <PageHead eyebrow={`Caso ${k.reference}`} title={<>Editar <em>{k.title}</em></>} />
      <div className="card">
        <ActionForm action={updateCase} className="form">
          <input type="hidden" name="id" value={k.id} />
          <input type="hidden" name="back" value="lista" />
          <CaseFields value={k} clientLabel={(k.client as { name?: string } | null)?.name} members={members} areas={areas} canEditSeq={me.role === 'socio'} canEditRate={me.role === 'socio'} />
          <div className="form__actions"><SubmitButton>Guardar alterações</SubmitButton></div>
        </ActionForm>
      </div>

      {me.role === 'socio' && (
        <div className="card danger-zone" style={{ marginTop: '1.25rem' }}>
          <h2>Apagar caso</h2>
          <p className="small muted">Apaga o caso, as tarefas e a equipa do caso. Só é possível se não tiver tempo registado; caso contrário, marque-o como concluído.</p>
          <ActionForm action={deleteCase}>
            <input type="hidden" name="id" value={k.id} />
            <SubmitButton className="btn btn--danger btn--sm" pendingText="A apagar…"
              confirm={`Apagar definitivamente o caso ${k.reference} "${k.title}" e as suas tarefas? Esta ação não pode ser desfeita.`}>Apagar caso</SubmitButton>
          </ActionForm>
        </div>
      )}
    </>
  )
}
