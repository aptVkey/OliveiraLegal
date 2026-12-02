import type { Metadata } from 'next'
import { cookies } from 'next/headers'
import { requireMember } from '@/lib/auth'
import { getMembers } from '@/lib/queries'
import { createAdminClient, isAdminConfigured } from '@/lib/supabase/admin'
import { DatalexError, listPage } from '@/lib/datalex'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { BackLink, PageHead } from '@/components/ui'
import { connectDatalex, disconnectDatalex } from './actions'
import { Importer, Steps, type DlUser } from './importer'

export const metadata: Metadata = { title: 'Importar do dataLEX' }

const norm = (s: unknown) => String(s ?? '').normalize('NFD').replace(/[̀-ͯ]/g, '').trim().toLowerCase()

export default async function DatalexImport() {
  const me = await requireMember()
  if (me.role !== 'socio') {
    return <><PageHead eyebrow="Administração" title="Importar do dataLEX" /><p className="alert alert--error">Só um sócio pode importar dados.</p></>
  }
  const token = (await cookies()).get('dlx_token')?.value
  const head = <><BackLink href="/backoffice/definicoes">Definições</BackLink>
    <PageHead eyebrow="Administração" title="Importar do dataLEX" desc="Traz clientes, assuntos, tarefas e tempo registado do dataLEX para o backoffice." /></>

  if (!token) {
    return (
      <>
        {head}
        <Steps at={1} />
        <div className="cols">
          <div className="card">
            <h2>Ligar ao dataLEX</h2>
            <ActionForm action={connectDatalex} className="form">
              <div className="field"><label htmlFor="api_key">API key</label>
                <input id="api_key" name="api_key" autoComplete="off" spellCheck={false} required /></div>
              <div className="field"><label htmlFor="api_password">Password da API</label>
                <input id="api_password" name="api_password" type="password" autoComplete="off" required /></div>
              <div className="form__actions"><SubmitButton pendingText="A ligar…">Ligar</SubmitButton></div>
            </ActionForm>
          </div>
          <div className="card">
            <h2>Antes de começar</h2>
            <ol className="small wizard-help">
              <li>No dataLEX (plano Premium), abra as <strong>definições da conta</strong> e ative a <strong>API</strong>.</li>
              <li>Copie a <strong>API key</strong> e a <strong>password da API</strong> geradas pelo dataLEX e cole-as aqui.</li>
              <li>Se a lista de IPs autorizados da API estiver ligada, desligue-a durante a importação.</li>
            </ol>
            <p className="small muted" style={{ marginTop: '1rem' }}>
              As credenciais só são usadas para pedir um acesso temporário ao dataLEX e não ficam guardadas.
              A importação só lê dados: nada é alterado nem apagado no dataLEX.
            </p>
          </div>
        </div>
      </>
    )
  }

  // Pré-visualização: utilizadores e totais de cada lista (4 pedidos ao dataLEX)
  let users, clients, matters, tasks
  try {
    ;[users, clients, matters, tasks] = await Promise.all([
      listPage(token, 'users'), listPage(token, 'clients'), listPage(token, 'matters'), listPage(token, 'tasks'),
    ])
  } catch (e) {
    return (
      <>
        {head}
        <Steps at={1} />
        <div className="card">
          <p className="alert alert--error" role="alert">{e instanceof DatalexError ? e.message : 'Não foi possível ler o dataLEX.'}</p>
          <form action={disconnectDatalex} style={{ marginTop: '1rem' }}><button className="btn btn--sm" type="submit">Voltar a ligar</button></form>
        </div>
      </>
    )
  }

  // Membros do backoffice, com e-mail para encontrar automaticamente a correspondência
  const members = await getMembers()
  const emails = new Map<string, string>()
  if (isAdminConfigured) {
    const { data } = await createAdminClient().auth.admin.listUsers({ page: 1, perPage: 500 })
    for (const u of data?.users ?? []) if (u.email) emails.set(u.id, u.email.toLowerCase())
  }
  const dlUsers: DlUser[] = users.items.map(u => {
    const email = norm(u.email)
    const match = members.find(m => email && emails.get(m.id) === email) ?? members.find(m => norm(m.full_name) === norm(u.name))
    const rate = Number(u.hour_rate)
    return {
      id: String(u.id), name: String(u.name ?? '—'), email: String(u.email ?? ''), active: !/^in/i.test(String(u.status ?? '')),
      rate: Number.isFinite(rate) && rate > 0 ? rate : null, match: match?.id ?? '',
    }
  }).filter(u => /^\d+$/.test(u.id))

  const totals = {
    clients: clients.total ?? clients.items.length,
    matters: matters.total ?? matters.items.length,
    tasks: tasks.total ?? tasks.items.length,
  }

  return (
    <>
      {head}
      <Importer users={dlUsers} members={members.map(m => ({ id: m.id, name: m.full_name }))} me={{ id: me.id, name: me.fullName }}
        totals={totals} disconnect={disconnectDatalex} />
    </>
  )
}
