import Link from 'next/link'
import { addDays, lisbonDay, lisbonTime } from '@/lib/calendar/time'

export type CalItem = {
  key: string
  type: 'consulta' | 'bloqueio' | 'marcacao' | 'google'
  start: string; end: string; allDay: boolean
  title: string
  meta?: string
  cls?: string        // variantes (presencial, online, pendente, livre…)
  href?: string
  external?: boolean
  tip: string
}

const MONTHS = ['janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho', 'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro']
const DOW = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom']
const pad = (n: number) => String(n).padStart(2, '0')

export function parseMonth(mes?: string) {
  const today = lisbonDay(new Date())
  const m = mes?.match(/^(\d{4})-(\d{2})$/)
  const y = m ? Number(m[1]) : Number(today.slice(0, 4))
  const mo = m && Number(m[2]) >= 1 && Number(m[2]) <= 12 ? Number(m[2]) : Number(today.slice(5, 7))
  return { y, mo, today }
}
export const monthKey = (y: number, mo: number) => {
  const d = new Date(Date.UTC(y, mo - 1, 1))
  return `${d.getUTCFullYear()}-${pad(d.getUTCMonth() + 1)}`
}

// Dias (Lisboa) que um evento ocupa: os de dia inteiro e os que passam a meia-noite aparecem em cada dia
function daysOf(it: CalItem): string[] {
  const first = lisbonDay(it.start)
  const last = lisbonDay(new Date(Date.parse(it.end) - 1))
  if (!it.allDay || last <= first) return [first]
  const out: string[] = []
  for (let d = first; d <= last && out.length < 62; d = addDays(d, 1)) out.push(d)
  return out
}

export function MonthGrid({ y, mo, today, items, hrefFor, newHref, summary }: {
  y: number; mo: number; today: string; items: CalItem[]
  hrefFor: (mes: string) => string
  newHref?: (day: string) => string
  summary: string
}) {
  const first = new Date(Date.UTC(y, mo - 1, 1))
  const daysInMonth = new Date(Date.UTC(y, mo, 0)).getUTCDate()
  const lead = (first.getUTCDay() + 6) % 7 // segunda = 0
  const cells = Math.ceil((lead + daysInMonth) / 7) * 7
  const prefix = `${y}-${pad(mo)}-`

  const byDay = new Map<string, CalItem[]>()
  for (const it of items) for (const d of daysOf(it)) byDay.set(d, [...(byDay.get(d) ?? []), it])
  for (const list of byDay.values()) list.sort((a, b) => Number(b.allDay) - Number(a.allDay) || a.start.localeCompare(b.start))
  const isCurrent = today.startsWith(`${y}-${pad(mo)}`)

  const event = (it: CalItem) => {
    const body = (
      <>
        <span className="cal__time">{it.allDay ? 'Dia inteiro' : lisbonTime(it.start)}</span>
        <span className="cal__name">{it.title}</span>
        {it.meta && <span className="cal__meta">{it.meta}</span>}
      </>
    )
    const cls = `cal__ev cal__ev--${it.type}${it.cls ? ` ${it.cls.split(' ').map(c => `cal__ev--${c}`).join(' ')}` : ''}`
    if (!it.href) return <div key={it.key} className={cls} title={it.tip}>{body}</div>
    return it.external
      ? <a key={it.key} className={cls} href={it.href} target="_blank" rel="noopener noreferrer" title={it.tip}>{body}</a>
      : <Link key={it.key} className={cls} href={it.href} title={it.tip} scroll={false}>{body}</Link>
  }

  return (
    <div className="card cal">
      <div className="cal__head">
        <h2 className="cal__title">{MONTHS[mo - 1]} <span>{y}</span></h2>
        <p className="small muted">{summary}</p>
        <div className="cal__nav">
          {!isCurrent && <Link className="btn btn--sm btn--ghost" href={hrefFor(today.slice(0, 7))}>Hoje</Link>}
          <Link className="cal__arrow" href={hrefFor(monthKey(y, mo - 1))} aria-label="Mês anterior">‹</Link>
          <Link className="cal__arrow" href={hrefFor(monthKey(y, mo + 1))} aria-label="Mês seguinte">›</Link>
        </div>
      </div>

      <div className="cal__grid" role="grid" aria-label={`Calendário de ${MONTHS[mo - 1]} de ${y}`}>
        {DOW.map(d => <div key={d} className="cal__dow" role="columnheader">{d}</div>)}
        {Array.from({ length: cells }, (_, i) => {
          const day = i - lead + 1
          if (day < 1 || day > daysInMonth) return <div key={i} className="cal__cell cal__cell--out" aria-hidden="true" />
          const k = `${prefix}${pad(day)}`
          const evs = byDay.get(k) ?? []
          const weekend = i % 7 >= 5
          return (
            <div key={i} role="gridcell" className={`cal__cell${k === today ? ' is-today' : ''}${k < today ? ' is-past' : ''}${weekend ? ' is-weekend' : ''}${evs.length ? ' has-ev' : ''}`}>
              {newHref && k >= today
                ? <Link className="cal__day cal__day--add" href={newHref(k)} scroll={false} aria-label={`Adicionar a ${day} de ${MONTHS[mo - 1]}`} title="Adicionar bloqueio ou marcação">{day}</Link>
                : <span className="cal__day">{day}</span>}
              {evs.map(event)}
            </div>
          )
        })}
      </div>

      <div className="cal__legend small muted">
        <span><i className="cal__dot cal__dot--presencial" />Consulta presencial</span>
        <span><i className="cal__dot cal__dot--online" />Consulta online</span>
        <span><i className="cal__dot cal__dot--pendente" />A pagar</span>
        <span><i className="cal__dot cal__dot--marcacao" />Marcação</span>
        <span><i className="cal__dot cal__dot--bloqueio" />Bloqueio</span>
        <span><i className="cal__dot cal__dot--google" />Google Calendar</span>
      </div>
    </div>
  )
}
