'use client'

import Link from 'next/link'
import { usePathname } from 'next/navigation'
import { useActionState, useEffect, useState } from 'react'
import type { FormState } from '@/lib/forms'
import type { Role } from '@/lib/roles'
import { Elapsed } from '@/components/elapsed'
import { SECTIONS } from './sections'
import { signOut } from './actions'
import { finishTimerHere, pauseTimer, resumeTimer } from './tempo/actions'

type Running = { started_at: string; paused_at: string | null; paused_seconds: number; label: string } | null

export function Sidebar({ name, role, roleLabel, running, children }: {
  name: string; role: Role; roleLabel: string; running: Running; children: React.ReactNode
}) {
  const pathname = usePathname()
  const [open, setOpen] = useState(false)
  // Concluir o cronómetro sem sair da página; o aviso desaparece sozinho
  const [finished, finishAction, finishing] = useActionState(finishTimerHere, {} as FormState)
  const [notice, setNotice] = useState<FormState | null>(null)
  useEffect(() => {
    if (!finished.ok && !finished.error) return
    setNotice(finished)
    const t = setTimeout(() => setNotice(null), 6000)
    return () => clearTimeout(t)
  }, [finished])
  let lastGroup = ''

  return (
    <div className={`bo${open ? ' is-open' : ''}`}>
      <aside className="side">
        <Link className="side__brand" href="/backoffice">
          <img src="/assets/brand/novos-logos/monograma-marfim.svg" alt="" />
          <span>Backoffice</span>
        </Link>
        <button className="menu-toggle" type="button" aria-expanded={open} onClick={() => setOpen(o => !o)}>
          {open ? 'Fechar' : 'Menu'}
        </button>
        <nav className="side__nav" aria-label="Backoffice">
          {SECTIONS.filter(s => !s.roles || s.roles.includes(role)).map(s => {
            const href = s.slug ? `/backoffice/${s.slug}` : '/backoffice'
            const active = s.slug ? pathname.startsWith(href) : pathname === href
            const heading = s.group !== lastGroup ? <p className="side__group">{s.group}</p> : null
            lastGroup = s.group
            return (
              <div key={href}>
                {heading}
                <Link className="side__link" href={href} aria-current={active ? 'page' : undefined} onClick={() => setOpen(false)}>
                  <svg viewBox="0 0 24 24" aria-hidden="true"><path d={s.icon} fill="none" stroke="currentColor" strokeWidth="1.3" strokeLinecap="round" strokeLinejoin="round" /></svg>
                  {s.label}
                </Link>
              </div>
            )
          })}
        </nav>
        <div className="side__foot">
          {running && (
            <div className={`side__timer${running.paused_at ? ' is-paused' : ''}`}>
              <Link href="/backoffice/tempo">
                <b><span className="dot-live" /><Elapsed since={running.started_at} pausedSeconds={running.paused_seconds} pausedAt={running.paused_at} />{running.paused_at && <em>Em pausa</em>}</b>
                <span>{running.label}</span>
              </Link>
              <div className="side__timer-actions">
                {running.paused_at
                  ? <form action={resumeTimer}><button type="submit">Continuar</button></form>
                  : <form action={pauseTimer}><button type="submit">Pausar</button></form>}
                <form action={finishAction}><button type="submit" className="is-primary" disabled={finishing}>{finishing ? 'A guardar…' : 'Concluir'}</button></form>
              </div>
            </div>
          )}
          {notice && (
            <p className={`side__notice${notice.error ? ' is-error' : ''}`} role="status">
              {notice.error ?? notice.message}
              {!notice.error && <> · <Link href="/backoffice/tempo">Ver</Link></>}
            </p>
          )}
          <div className="side__user"><strong>{name}</strong><span>{roleLabel}</span></div>
          <form action={signOut}><button className="side__logout" type="submit">Terminar sessão</button></form>
        </div>
      </aside>
      <main className="main">{children}</main>
    </div>
  )
}
