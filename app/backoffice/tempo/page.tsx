import type { Metadata } from 'next'
import Link from 'next/link'
import { requireMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { getMembers } from '@/lib/queries'
import { ENTRY_STATUS, label } from '@/lib/labels'
import { eur, fmtDate, fmtMinutes, todayISO } from '@/lib/format'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { Elapsed } from '@/components/elapsed'
import { Badge, Empty, PageHead } from '@/components/ui'
import { addManualEntry, deleteEntry, finishTimer, pauseTimer, resumeTimer, startTimer } from './actions'

import { Pagination } from '@/components/pagination'
import { SearchSelect } from '@/components/search-select'
import { fetchAll, paging, slicePage } from '@/lib/paging'

export const metadata: Metadata = { title: 'Tempo' }

const hm = (iso: string) => new Intl.DateTimeFormat('pt-PT', { hour: '2-digit', minute: '2-digit', timeZone: 'Europe/Lisbon' }).format(new Date(iso))

const PERIODS = { hoje: 'Hoje', semana: 'Esta semana', mes: 'Este mês', anterior: 'Mês anterior' } as const

// Meia-noite em Lisboa (inverno UTC+0, verão UTC+1) do dia indicado, como instante ISO
function lisbonMidnight(y: number, m: number, d: number): string {
  const utc = new Date(Date.UTC(y, m, d))
  const off = new Intl.DateTimeFormat('en-US', { timeZone: 'Europe/Lisbon', timeZoneName: 'shortOffset' })
    .formatToParts(utc).find(x => x.type === 'timeZoneName')?.value.match(/GMT([+-]\d+)?/)?.[1]
  return new Date(utc.getTime() - Number(off ?? 0) * 3600000).toISOString()
}

function periodRange(p: string): [string, string | null] {
  const today = new Date(`${todayISO()}T00:00:00Z`)
  const y = today.getUTCFullYear(), m = today.getUTCMonth(), d = today.getUTCDate()
  if (p === 'hoje') return [lisbonMidnight(y, m, d), null]
  if (p === 'mes') return [lisbonMidnight(y, m, 1), null]
  if (p === 'anterior') return [lisbonMidnight(y, m - 1, 1), lisbonMidnight(y, m, 1)]
  const dow = (today.getUTCDay() + 6) % 7
  return [lisbonMidnight(y, m, d - dow), null]
}

export default async function Tempo({ searchParams }: { searchParams: Promise<{ periodo?: string; membro?: string; caso?: string; tarefa?: string; registado?: string; pagina?: string; por?: string }> }) {
  const me = await requireMember()
  const sp = await searchParams
  const { periodo = 'semana', membro, caso, tarefa, registado } = sp
  const pg = paging(sp)
  const manager = CAN.billing(me.role)
  const who = manager && membro ? membro : manager && membro === undefined ? me.id : me.id
  const db = await createClient()
  const [from, to] = periodRange(periodo)

  // Todos os registos do período (em blocos): os totais contam tudo; a tabela mostra uma página
  const entriesQ = fetchAll((a, b) => {
    let q = db.from('time_entries')
      .select('id, started_at, minutes, billable, rate, amount, status, description, member_id, task:tasks(title), case:cases(id, reference, title), member:profiles!time_entries_member_id_fkey(full_name)')
      .not('ended_at', 'is', null).gte('started_at', from).order('started_at', { ascending: false }).order('id')
    if (to) q = q.lt('started_at', to)
    if (!(manager && membro === 'todos')) q = q.eq('member_id', who)
    return q.range(a, b)
  }).then(data => ({ data }))

  const [{ data: running }, { data: entries }, members, { data: preTask }, { data: preCase }, { data: saved }] = await Promise.all([
    db.from('time_entries').select('id, started_at, paused_at, paused_seconds, description, task_id, billable, task:tasks(title), case:cases(id, reference, title)').eq('member_id', me.id).is('ended_at', null).maybeSingle(),
    entriesQ, manager ? getMembers() : Promise.resolve([]),
    // As listas de tarefas e casos são pedidas só quando o campo é aberto; aqui só o texto do valor inicial (?tarefa=, ?caso=)
    tarefa ? db.from('tasks').select('reference, title').eq('id', tarefa).maybeSingle() : Promise.resolve({ data: null }),
    caso ? db.from('cases').select('reference, title').eq('id', caso).maybeSingle() : Promise.resolve({ data: null }),
    registado
      ? db.from('time_entries').select('minutes, billable, amount, paused_seconds, task:tasks(title, status), case:cases(reference)').eq('id', registado).maybeSingle()
      : Promise.resolve({ data: null }),
  ])
  const taskLabel = preTask ? `${preTask.reference} · ${preTask.title}` : undefined
  const caseLabel = preCase ? `${preCase.reference} · ${preCase.title}` : undefined

  const sum = (f: (e: any) => boolean, k: 'minutes' | 'amount') => (entries ?? []).filter(f).reduce((s, e) => s + Number(e[k] ?? 0), 0)
  const memberParam = (manager && membro ? `&membro=${membro}` : '') + (pg.size !== 25 ? `&por=${pg.size}` : '')
  const { rows: pageRows, info } = slicePage(entries ?? [], pg)

  return (
    <>
      <PageHead eyebrow="Escritório" title="Tempo" desc="Cronómetro e registo de horas faturáveis e não faturáveis." />

      {saved && (
        <p className="alert alert--info" role="status" style={{ marginBottom: '1.25rem' }}>
          Tempo registado: <strong>{fmtMinutes(saved.minutes)}</strong>
          {saved.billable ? <> · {eur(saved.amount)}</> : ' · não faturável'}
          {(saved.case as any)?.reference ? <> · {(saved.case as any).reference}</> : null}
          {(saved.task as any)?.title ? <> · {(saved.task as any).title}{(saved.task as any).status === 'concluida' ? ' (tarefa concluída)' : ''}</> : null}
          {saved.paused_seconds > 0 ? <> · {fmtMinutes(Math.round(saved.paused_seconds / 60))} em pausa não contados</> : null}
        </p>
      )}

      {running ? (
        <div className={`timer${running.paused_at ? ' is-paused' : ''}`} style={{ marginBottom: '1.25rem' }}>
          <div>
            <p className="timer__meta"><span className="dot-live" />{running.paused_at
              ? <>Em pausa desde {hm(running.paused_at)}</>
              : <>A contar desde {hm(running.started_at)}</>}</p>
            <p className="timer__time"><Elapsed since={running.started_at} pausedSeconds={running.paused_seconds} pausedAt={running.paused_at} /></p>
            <p className="timer__meta">
              {(running.task as any)?.title ? `Tarefa: ${(running.task as any).title} · ` : ''}
              {(running.case as any) ? `${(running.case as any).reference} · ${(running.case as any).title}` : 'Tempo interno'}
              {running.description ? ` — ${running.description}` : ''} · {running.billable ? 'Faturável' : 'Não faturável'}
            </p>
          </div>
          <div className="timer__actions">
            {running.paused_at
              ? <form action={resumeTimer}><SubmitButton className="btn btn--ghost" pendingText="A retomar…">Continuar</SubmitButton></form>
              : <form action={pauseTimer}><SubmitButton className="btn btn--ghost" pendingText="A pausar…">Pausar</SubmitButton></form>}
            <form action={finishTimer} className="timer__finish">
              {running.task_id && <label className="check"><input type="checkbox" name="complete_task" /> Marcar a tarefa como concluída</label>}
              <SubmitButton className="btn" pendingText="A guardar…">Concluir e guardar</SubmitButton>
            </form>
          </div>
        </div>
      ) : (
        <div className="card" style={{ marginBottom: '1.25rem' }}>
          <h2>Iniciar cronómetro</h2>
          <ActionForm action={startTimer} className="inline-form">
            <div className="field"><label htmlFor="s-task">Tarefa</label>
              <SearchSelect id="s-task" name="task_id" source="tarefas" defaultValue={tarefa ?? ''} defaultLabel={taskLabel} emptyLabel="— Sem tarefa —" placeholder="Pesquisar tarefa (ref., título, caso)…" /></div>
            <div className="field"><label htmlFor="s-case">Caso (se não houver tarefa)</label>
              <SearchSelect id="s-case" name="case_id" source="casos" defaultValue={caso ?? ''} defaultLabel={caseLabel} emptyLabel="Tempo interno (sem caso)" placeholder="Pesquisar caso (ref., título, cliente)…" /></div>
            <div className="field field--grow"><label htmlFor="s-desc">Descrição</label><input id="s-desc" name="description" placeholder="Ex.: Análise do contrato" /></div>
            <label className="check" style={{ height: '3rem' }}><input type="checkbox" name="billable" defaultChecked /> Faturável</label>
            <SubmitButton className="btn" pendingText="A iniciar…">Iniciar</SubmitButton>
          </ActionForm>
        </div>
      )}

      <details className="card" style={{ marginBottom: '1.25rem' }}>
        <summary>Registar tempo manualmente</summary>
        <ActionForm action={addManualEntry} className="inline-form" resetOnSuccess>
          <div className="field"><label htmlFor="m-date">Data</label><input id="m-date" name="date" type="date" required defaultValue={todayISO()} /></div>
          <div className="field"><label htmlFor="m-dur">Duração</label><input id="m-dur" name="duration" required placeholder="1:30" /></div>
          <div className="field"><label htmlFor="m-task">Tarefa</label>
            <SearchSelect id="m-task" name="task_id" source="tarefas" defaultValue={tarefa ?? ''} defaultLabel={taskLabel} emptyLabel="— Sem tarefa —" placeholder="Pesquisar tarefa (ref., título, caso)…" /></div>
          <div className="field"><label htmlFor="m-case">Caso (se não houver tarefa)</label>
            <SearchSelect id="m-case" name="case_id" source="casos" defaultValue={caso ?? ''} defaultLabel={caseLabel} emptyLabel="Tempo interno (sem caso)" placeholder="Pesquisar caso (ref., título, cliente)…" /></div>
          <div className="field field--grow"><label htmlFor="m-desc">Descrição</label><input id="m-desc" name="description" /></div>
          <label className="check" style={{ height: '3rem' }}><input type="checkbox" name="billable" defaultChecked /> Faturável</label>
          <SubmitButton className="btn" pendingText="A guardar…">Registar</SubmitButton>
        </ActionForm>
      </details>

      <div className="toolbar">
        <nav className="tabs" aria-label="Período">
          {Object.entries(PERIODS).map(([k, v]) => <Link key={k} href={`/backoffice/tempo?periodo=${k}${memberParam}`} aria-current={periodo === k ? 'page' : undefined}>{v}</Link>)}
        </nav>
        {manager && (
          <form>
            <input type="hidden" name="periodo" value={periodo} />
            {pg.size !== 25 && <input type="hidden" name="por" value={pg.size} />}
            <select name="membro" defaultValue={membro ?? me.id} aria-label="Membro">
              <option value="todos">Toda a equipa</option>
              {members.map(m => <option key={m.id} value={m.id}>{m.full_name || '—'}</option>)}
            </select>
            <button className="btn btn--ghost btn--sm" type="submit" style={{ marginLeft: '.5rem' }}>Ver</button>
          </form>
        )}
      </div>

      <div className="totals">
        <div><p>Faturável</p><p>{fmtMinutes(sum(e => e.billable, 'minutes'))}</p></div>
        <div><p>Não faturável</p><p>{fmtMinutes(sum(e => !e.billable, 'minutes'))}</p></div>
        <div><p>Valor faturável</p><p>{eur(sum(() => true, 'amount'))}</p></div>
      </div>

      {!entries?.length ? <Empty title="Sem registos neste período" /> : (
        <div className="card table-wrap">
          <table className="table">
            <thead><tr><th>Data</th>{manager && <th>Membro</th>}<th>Caso</th><th>Tarefa / descrição</th><th className="num">Tempo</th><th className="num">Taxa</th><th className="num">Valor</th><th>Estado</th><th></th></tr></thead>
            <tbody>{pageRows.map(e => (
              <tr key={e.id}>
                <td className="small">{fmtDate(e.started_at)}</td>
                {manager && <td className="small">{(e.member as any)?.full_name ?? '—'}</td>}
                <td className="small">{(e.case as any) ? <Link className="row-link" data-aside href={`/backoffice/casos/${(e.case as any).id}`}><span className="ref">{(e.case as any).reference}</span></Link> : <span className="muted">Interno</span>}</td>
                <td className="small">{(e.task as any)?.title && <strong style={{ fontWeight: 400 }}>{(e.task as any).title}</strong>}{e.description && e.description !== (e.task as any)?.title ? <>{(e.task as any)?.title ? ' — ' : ''}{e.description}</> : !(e.task as any)?.title ? '—' : null}{!e.billable && <> <Badge tone="off">Não faturável</Badge></>}</td>
                <td className="num">{fmtMinutes(e.minutes)}</td>
                <td className="num small">{e.billable ? eur(e.rate) : '—'}</td>
                <td className="num">{e.billable ? eur(e.amount) : '—'}</td>
                <td><Badge tone={e.status === 'faturado' ? 'ok' : undefined}>{label(ENTRY_STATUS, e.status)}</Badge></td>
                <td>{e.status === 'por_faturar' && (e.member_id === me.id || me.role === 'socio') && (
                  <form action={deleteEntry}><input type="hidden" name="id" value={e.id} />
                    <SubmitButton className="icon-btn" pendingText="…" confirm="Apagar este registo de tempo?">×</SubmitButton></form>
                )}</td>
              </tr>
            ))}</tbody>
          </table>
        </div>
      )}
      <Pagination info={info} path="/backoffice/tempo" label="registos" params={{ periodo, membro: manager ? membro : undefined }} />
    </>
  )
}
