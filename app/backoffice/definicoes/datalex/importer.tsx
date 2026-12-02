'use client'

import { useEffect, useRef, useState } from 'react'
import Link from 'next/link'
import { importStep, type Counts, type StepResult } from './actions'

export type DlUser = { id: string; name: string; email: string; active: boolean; rate: number | null; match: string }
type Kind = 'clients' | 'matters' | 'todos' | 'entries'
type Source = 'clients' | 'matters' | 'tasks'

const SOURCES: { key: Source; label: string }[] = [
  { key: 'clients', label: 'Clientes' },
  { key: 'matters', label: 'Assuntos → Casos' },
  { key: 'tasks', label: 'Tarefas e tempo registado' },
]
const KINDS: { key: Kind; label: string }[] = [
  { key: 'clients', label: 'Clientes' },
  { key: 'matters', label: 'Casos' },
  { key: 'todos', label: 'Tarefas por fazer' },
  { key: 'entries', label: 'Registos de tempo' },
]
const ZERO: Counts = { inserted: 0, linked: 0, skipped: 0, failed: 0, converted: 0 }
const MIN_GAP = 900 // ms entre pedidos: abaixo do limite de 80 por minuto do dataLEX
const sleep = (ms: number) => new Promise(r => setTimeout(r, ms))

export function Steps({ at }: { at: 1 | 2 | 3 | 4 }) {
  const steps = ['Ligar ao dataLEX', 'Rever e corresponder', 'Importar', 'Concluído']
  return (
    <ol className="wizard-steps" aria-label="Passos">
      {steps.map((s, i) => <li key={s} aria-current={i + 1 === at ? 'step' : undefined} className={i + 1 < at ? 'is-done' : undefined}><span>{i + 1}</span>{s}</li>)}
    </ol>
  )
}

export function Importer({ users, members, me, totals, disconnect }: {
  users: DlUser[]
  members: { id: string; name: string }[]
  me: { id: string; name: string }
  totals: Record<Source, number>
  disconnect: () => Promise<void>
}) {
  const [map, setMap] = useState<Record<string, string>>(() => Object.fromEntries(users.map(u => [u.id, u.match])))
  const [phase, setPhase] = useState<'review' | 'running' | 'stopped' | 'done'>('review')
  const [pos, setPos] = useState<{ source: number; page: number }>({ source: 0, page: 1 })
  const [done, setDone] = useState<Record<Source, number>>({ clients: 0, matters: 0, tasks: 0 })
  const [counts, setCounts] = useState<Record<Kind, Counts>>({ clients: ZERO, matters: ZERO, todos: ZERO, entries: ZERO })
  const [errors, setErrors] = useState<{ ref: string | null; erro: string }[]>([])
  const [message, setMessage] = useState<{ tone: 'error' | 'info'; text: string; expired?: boolean } | null>(null)
  const stop = useRef(false)

  // Avisa antes de sair a meio
  useEffect(() => {
    if (phase !== 'running') return
    const h = (e: BeforeUnloadEvent) => { e.preventDefault() }
    window.addEventListener('beforeunload', h)
    return () => window.removeEventListener('beforeunload', h)
  }, [phase])

  async function run(from = pos) {
    stop.current = false
    setPhase('running'); setMessage(null)
    const members = Object.fromEntries(Object.entries(map).filter(([, v]) => v))
    const rates = Object.fromEntries(users.filter(u => u.rate).map(u => [u.id, u.rate as number]))
    let { source, page } = from
    while (source < SOURCES.length) {
      if (stop.current) { setPos({ source, page }); setPhase('stopped'); setMessage({ tone: 'info', text: 'Importação em pausa. Pode continuar quando quiser.' }); return }
      const started = Date.now()
      let r: StepResult
      try {
        r = await importStep({ source: SOURCES[source].key, page, members, rates })
      } catch {
        r = { error: 'Falhou a ligação ao servidor.' }
      }
      if (r.wait) {
        for (let s = r.wait; s > 0 && !stop.current; s--) {
          setMessage({ tone: 'info', text: `O dataLEX pediu para abrandar. A continuar dentro de ${s} s…` })
          await sleep(1000)
        }
        continue
      }
      if (r.error || !r.ok) {
        setPos({ source, page }); setPhase('stopped')
        setMessage({ tone: 'error', text: r.error ?? 'Erro inesperado.', expired: r.expired })
        return
      }
      const src = SOURCES[source].key
      setDone(d => ({ ...d, [src]: d[src] + (r.received ?? 0) }))
      setCounts(c => {
        const n = { ...c }
        for (const [k, v] of Object.entries(r.counts ?? {}) as [Kind, Counts][]) {
          n[k] = { inserted: n[k].inserted + v.inserted, linked: n[k].linked + v.linked, skipped: n[k].skipped + v.skipped, failed: n[k].failed + v.failed, converted: n[k].converted + (v.converted ?? 0) }
        }
        return n
      })
      if (r.errors?.length) setErrors(e => [...e, ...r.errors!].slice(0, 100))
      if (!r.received || (r.page ?? page) >= (r.lastPage ?? page)) { source++; page = 1 } else page++
      setPos({ source, page })
      const gap = MIN_GAP - (Date.now() - started)
      if (gap > 0) await sleep(gap)
    }
    setPhase('done'); setMessage(null)
  }

  const step = phase === 'review' ? 2 : phase === 'done' ? 4 : 3
  const sum = (k: keyof Counts) => KINDS.reduce((a, x) => a + counts[x.key][k], 0)

  return (
    <>
      <Steps at={step} />

      {phase === 'review' && (
        <div className="stack">
          <div className="card">
            <h2>O que foi encontrado no dataLEX</h2>
            <div className="table-wrap">
              <table className="table">
                <thead><tr><th data-primary>Dados</th><th className="num">Registos</th><th>Destino no backoffice</th></tr></thead>
                <tbody>
                  <tr><td>Clientes</td><td className="num">{totals.clients}</td><td className="small">Clientes (com o mesmo NIF, liga ao cliente que já existe)</td></tr>
                  <tr><td>Assuntos</td><td className="num">{totals.matters}</td><td className="small">Casos, com a referência do backoffice</td></tr>
                  <tr><td>Tarefas</td><td className="num">{totals.tasks}</td><td className="small">Por fazer → Tarefas · com duração → Tempo (minutos, taxa e estado de faturação do dataLEX) · sem tempo → Tarefas concluídas</td></tr>
                </tbody>
              </table>
            </div>
            <p className="small muted" style={{ marginTop: '.75rem' }}>
              Ficam para uma fase seguinte: documentos, notas de honorários e conta-corrente (Wallet). Prazos e eventos não estão disponíveis na API do dataLEX.
            </p>
          </div>

          <div className="card">
            <h2>Utilizadores do dataLEX</h2>
            <p className="small muted" style={{ marginBottom: '1rem' }}>
              Escolha a que membro da equipa corresponde cada utilizador. Responsáveis, tarefas e tempo de quem não tiver correspondência ficam em seu nome ({me.name}).
            </p>
            {users.length ? (
              <div className="table-wrap">
                <table className="table">
                  <thead><tr><th data-primary>Utilizador dataLEX</th><th>E-mail</th><th className="num">Taxa</th><th>Membro no backoffice</th></tr></thead>
                  <tbody>
                    {users.map(u => (
                      <tr key={u.id}>
                        <td>{u.name}{!u.active && <span className="muted small"> · inativo</span>}</td>
                        <td className="small">{u.email || '—'}</td>
                        <td className="num small nowrap">{u.rate ? `${u.rate.toLocaleString('pt-PT', { minimumFractionDigits: 2 })} €/h` : '—'}</td>
                        <td>
                          <select className="input-sm" aria-label={`Membro para ${u.name}`} value={map[u.id] ?? ''}
                            onChange={e => setMap(m => ({ ...m, [u.id]: e.target.value }))}>
                            <option value="">{me.name} (quem importa)</option>
                            {members.filter(m => m.id !== me.id).map(m => <option key={m.id} value={m.id}>{m.name}</option>)}
                          </select>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            ) : <p className="small muted">O dataLEX não devolveu utilizadores.</p>}
            <p className="small muted" style={{ marginTop: '.75rem' }}>
              O tempo importado usa a taxa horária do utilizador no dataLEX; sem taxa, usa a do membro no backoffice.
            </p>
          </div>

          <div className="card wizard-go">
            <p className="small">
              Pode correr a importação as vezes que quiser: o que já foi importado é reconhecido e não é duplicado, e o que editar aqui não é substituído.
            </p>
            <div className="wizard-go__actions">
              <form action={disconnect}><button className="btn btn--ghost btn--sm" type="submit">Cancelar</button></form>
              <button className="btn" type="button" onClick={() => run({ source: 0, page: 1 })}>Importar</button>
            </div>
          </div>
        </div>
      )}

      {phase !== 'review' && (
        <div className="stack">
          <div className="card">
            <h2>{phase === 'done' ? 'Importação concluída' : phase === 'running' ? 'A importar…' : 'Importação parada'}</h2>
            <div className="wizard-progress">
              {SOURCES.map((s, i) => {
                const total = totals[s.key] || 0
                const pct = phase === 'done' || pos.source > i ? 100 : total ? Math.min(99, Math.round(done[s.key] / total * 100)) : 0
                return (
                  <div key={s.key} className="wizard-progress__row">
                    <span className="small">{s.label}</span>
                    <div className="wizard-progress__bar" role="progressbar" aria-valuenow={pct} aria-valuemin={0} aria-valuemax={100} aria-label={s.label}>
                      <i style={{ width: `${pct}%` }} />
                    </div>
                    <span className="small muted nowrap">{done[s.key]} / {total}</span>
                  </div>
                )
              })}
            </div>
            {message && <p className={`alert alert--${message.tone} form-msg`} role={message.tone === 'error' ? 'alert' : 'status'}>{message.text}</p>}
            <div className="wizard-go__actions" style={{ marginTop: '1rem' }}>
              {phase === 'running' && <button className="btn btn--ghost btn--sm" type="button" onClick={() => { stop.current = true }}>Pausar</button>}
              {phase === 'stopped' && !message?.expired && <button className="btn btn--sm" type="button" onClick={() => run()}>Continuar</button>}
              {phase === 'stopped' && message?.expired && <form action={disconnect}><button className="btn btn--sm" type="submit">Voltar a ligar</button></form>}
              {phase === 'done' && <>
                <Link className="btn btn--ghost btn--sm" href="/backoffice/clientes">Ver clientes</Link>
                <form action={disconnect}><button className="btn btn--sm" type="submit">Terminar e desligar do dataLEX</button></form>
              </>}
            </div>
          </div>

          <div className="card">
            <h2>Resultado</h2>
            <div className="table-wrap">
              <table className="table">
                <thead><tr><th data-primary>Tipo</th><th className="num">Importados</th><th className="num">Ligados</th><th className="num">Já existiam / ignorados</th><th className="num">Falharam</th></tr></thead>
                <tbody>
                  {KINDS.map(k => (
                    <tr key={k.key}><td>{k.label}</td><td className="num">{counts[k.key].inserted}</td><td className="num">{counts[k.key].linked || '—'}</td>
                      <td className="num">{counts[k.key].skipped}</td><td className="num">{counts[k.key].failed}</td></tr>
                  ))}
                  {counts.entries.converted > 0 && (
                    <tr><td>Atos sem tempo → Tarefas concluídas</td><td className="num">{counts.entries.converted}</td><td className="num">—</td><td className="num">—</td><td className="num">—</td></tr>
                  )}
                  <tr><td><strong style={{ fontWeight: 500 }}>Total</strong></td><td className="num">{sum('inserted') + counts.entries.converted}</td><td className="num">{sum('linked')}</td><td className="num">{sum('skipped')}</td><td className="num">{sum('failed')}</td></tr>
                </tbody>
              </table>
            </div>
            <p className="small muted" style={{ marginTop: '.75rem' }}>
              Ligados = clientes que já existiam aqui com o mesmo NIF. Ignorados = já importados antes (não são duplicados).
            </p>
            {errors.length > 0 && (
              <details style={{ marginTop: '1rem' }}>
                <summary className="small">Ver {errors.length} erro{errors.length > 1 ? 's' : ''}</summary>
                <ul className="small wizard-errors">{errors.map((e, i) => <li key={i}><strong style={{ fontWeight: 500 }}>{e.ref ?? '—'}</strong>: {e.erro}</li>)}</ul>
              </details>
            )}
          </div>
        </div>
      )}
    </>
  )
}
