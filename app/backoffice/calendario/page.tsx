import type { Metadata } from 'next'
import Link from 'next/link'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { MODE_LABEL, shortDateTime } from '@/lib/booking/format'
import { lisbonDay, lisbonTime, addDays } from '@/lib/calendar/time'
import { isGoogleConfigured, syncIfStale } from '@/lib/calendar/google'
import { FilterSelect } from '@/components/filter-select'
import { SubmitButton } from '@/components/submit-button'
import { PageHead } from '@/components/ui'
import { BOOKING_STATUS } from '../agendamentos/labels'
import { MonthGrid, parseMonth, type CalItem } from './month'
import { EventModal, type EventDraft } from './event-modal'
import { disconnectGoogle, syncGoogleNow } from './actions'

export const metadata: Metadata = { title: 'Calendário' }

type SP = { mes?: string; pessoa?: string; novo?: string; evento?: string; google?: string }
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i
const DAY = /^\d{4}-\d{2}-\d{2}$/

const GOOGLE_MSG: Record<string, { tone: 'info' | 'error'; text: string }> = {
  ligado: { tone: 'info', text: 'Google Calendar ligado. Os eventos já estão sincronizados nos dois sentidos.' },
  cancelado: { tone: 'error', text: 'A ligação ao Google foi cancelada.' },
  permissao: { tone: 'error', text: 'É preciso autorizar o acesso ao calendário para sincronizar. Tente de novo e deixe a opção do calendário marcada.' },
  erro: { tone: 'error', text: 'Não foi possível ligar ao Google. Tente de novo.' },
  config: { tone: 'error', text: 'A ligação ao Google ainda não está configurada no servidor (GOOGLE_CLIENT_ID, GOOGLE_CLIENT_SECRET e CALENDAR_TOKEN_KEY na Vercel).' },
}

type Ev = {
  id: string; owner_id: string; kind: 'bloqueio' | 'marcacao'; title: string; notes: string | null; location: string | null
  client_id: string | null; starts_at: string; ends_at: string; all_day: boolean; google_event_id: string | null
  client: { name: string } | null
}

export default async function Calendario({ searchParams }: { searchParams: Promise<SP> }) {
  const me = await requireMember()
  const sp = await searchParams
  const db = await createClient()

  // Traz as alterações do Google antes de mostrar (sem esperar mais de alguns segundos)
  if (isGoogleConfigured) await Promise.race([syncIfStale(me.id, 60_000), new Promise(r => setTimeout(r, 6000))])

  const { y, mo, today } = parseMonth(sp.mes)
  const from = new Date(Date.UTC(y, mo - 1, 1) - 2 * 864e5).toISOString()
  const to = new Date(Date.UTC(y, mo, 1) + 2 * 864e5).toISOString()

  const [{ data: members }, { data: agendaOwner }, { data: myGoogle }] = await Promise.all([
    db.from('profiles').select('id, full_name').eq('active', true).order('full_name'),
    db.rpc('calendar_agenda_owner'),
    db.rpc('calendar_my_google'),
  ])
  const people = (members ?? []).map(m => ({ id: m.id as string, name: (m.full_name as string) || '—' }))
  const nameOf = new Map(people.map(p => [p.id, p.name]))
  const ownerId = (agendaOwner as string | null) ?? null
  const google = ((myGoogle ?? []) as { google_email: string | null; connected_at: string; last_synced_at: string | null; last_error: string | null }[])[0] ?? null

  const pessoa = sp.pessoa === 'equipa' ? 'equipa' : sp.pessoa && UUID.test(sp.pessoa) && nameOf.has(sp.pessoa) ? sp.pessoa : me.id
  const team = pessoa === 'equipa'
  const showBookings = team || pessoa === ownerId
  const showGoogle = team || pessoa === me.id

  let evQ = db.from('calendar_events')
    .select('id, owner_id, kind, title, notes, location, client_id, starts_at, ends_at, all_day, google_event_id, client:clients(name)')
    .lt('starts_at', to).gt('ends_at', from).order('starts_at').limit(1000)
  if (!team) evQ = evQ.eq('owner_id', pessoa)
  const [{ data: evs }, { data: bookings }, { data: gEvents }] = await Promise.all([
    evQ,
    showBookings
      ? db.from('bookings').select('id, reference, name, mode, starts_at, ends_at, status, lead_id')
          .in('status', ['pago', 'conflito', 'pendente']).gte('starts_at', from).lt('starts_at', to).order('starts_at').limit(500)
      : Promise.resolve({ data: [] }),
    showGoogle
      ? db.from('google_events').select('id, google_id, title, location, starts_at, ends_at, all_day, busy, html_link')
          .lt('starts_at', to).gt('ends_at', from).order('starts_at').limit(1000)
      : Promise.resolve({ data: [] }),
  ])

  const base = (extra: Record<string, string | undefined> = {}) => {
    const q = new URLSearchParams()
    if (sp.mes) q.set('mes', sp.mes)
    if (sp.pessoa) q.set('pessoa', sp.pessoa)
    for (const [k, v] of Object.entries(extra)) if (v) q.set(k, v); else q.delete(k)
    const s = q.toString()
    return `/backoffice/calendario${s ? `?${s}` : ''}`
  }
  const initials = (id: string) => (nameOf.get(id) ?? '').split(/\s+/).filter(Boolean).map(w => w[0]).slice(0, 2).join('').toUpperCase()
  const canEdit = (ownerOf: string) => me.role === 'socio' || ownerOf === me.id

  const items: CalItem[] = []
  for (const b of (bookings ?? []) as { id: string; reference: string; name: string; mode: string | null; starts_at: string; ends_at: string | null; status: string; lead_id: string | null }[]) {
    const st = BOOKING_STATUS[b.status]
    items.push({
      key: `b-${b.id}`, type: 'consulta', start: b.starts_at, end: b.ends_at ?? b.starts_at, allDay: false,
      title: b.name, meta: `${b.mode ? MODE_LABEL[b.mode] : 'Consulta'}${b.status !== 'pago' && st ? ` · ${st.label}` : ''}`,
      cls: [b.mode ?? 'online', b.status !== 'pago' ? b.status : ''].filter(Boolean).join(' '),
      href: b.lead_id ? `/backoffice/leads/${b.lead_id}` : undefined,
      tip: `Consulta ${b.reference} · ${shortDateTime(b.starts_at)} · ${b.name}`,
    })
  }
  for (const e of (evs ?? []) as unknown as Ev[]) {
    const who = team ? `${initials(e.owner_id)} · ` : ''
    items.push({
      key: `e-${e.id}`, type: e.kind, start: e.starts_at, end: e.ends_at, allDay: e.all_day,
      title: e.title, meta: `${who}${e.kind === 'bloqueio' ? 'Bloqueio' : e.client?.name ?? 'Marcação'}${e.google_event_id ? ' · Google' : ''}`,
      href: canEdit(e.owner_id) ? base({ evento: e.id, novo: undefined }) : undefined,
      tip: `${e.title} · ${nameOf.get(e.owner_id) ?? ''}${e.location ? ` · ${e.location}` : ''}`,
    })
  }
  for (const g of (gEvents ?? []) as { id: string; title: string; location: string | null; starts_at: string; ends_at: string; all_day: boolean; busy: boolean; html_link: string | null }[]) {
    items.push({
      key: `g-${g.id}`, type: 'google', start: g.starts_at, end: g.ends_at, allDay: g.all_day,
      title: g.title, meta: `${team ? `${initials(me.id)} · ` : ''}Google${g.busy ? '' : ' · livre'}`, cls: g.busy ? undefined : 'livre',
      href: g.html_link ?? undefined, external: true,
      tip: `${g.title}${g.location ? ` · ${g.location}` : ''} (Google Calendar${g.busy ? '' : ', marcado como livre'})`,
    })
  }

  const prefix = `${y}-${String(mo).padStart(2, '0')}`
  const nCons = items.filter(i => i.type === 'consulta' && !i.cls?.includes('pendente') && lisbonDay(i.start).startsWith(prefix)).length
  const nOther = items.filter(i => i.type !== 'consulta' && lisbonDay(i.start).startsWith(prefix)).length
  const summary = [nCons ? `${nCons} ${nCons === 1 ? 'consulta' : 'consultas'}` : '', nOther ? `${nOther} ${nOther === 1 ? 'evento' : 'eventos'}` : ''].filter(Boolean).join(' · ') || 'Sem eventos este mês'

  // Janela de criação / edição
  let draft: EventDraft | null = null
  if (sp.evento && UUID.test(sp.evento)) {
    const e = ((evs ?? []) as unknown as Ev[]).find(x => x.id === sp.evento)
      ?? (await db.from('calendar_events').select('id, owner_id, kind, title, notes, location, client_id, starts_at, ends_at, all_day, google_event_id, client:clients(name)').eq('id', sp.evento).maybeSingle()).data as unknown as Ev | null
    if (e && canEdit(e.owner_id)) draft = {
      id: e.id, kind: e.kind, ownerId: e.owner_id, title: e.title,
      day: lisbonDay(e.starts_at), until: e.all_day ? addDays(lisbonDay(e.ends_at), -1) : lisbonDay(e.starts_at),
      start: lisbonTime(e.starts_at), end: lisbonTime(e.ends_at), allDay: e.all_day,
      location: e.location ?? '', notes: e.notes ?? '', clientId: e.client_id ?? '', clientLabel: e.client?.name ?? '',
    }
  } else if (sp.novo !== undefined) {
    const day = sp.novo && DAY.test(sp.novo) && sp.novo >= today ? sp.novo : today
    draft = {
      kind: 'bloqueio', ownerId: !team && pessoa !== me.id && me.role === 'socio' ? pessoa : me.id, title: '',
      day, until: day, start: '09:00', end: '10:00', allDay: false, location: '', notes: '', clientId: '', clientLabel: '',
    }
  }

  const others = people.filter(p => p.id !== me.id)
  const gMsg = sp.google ? GOOGLE_MSG[sp.google] : null

  return (
    <>
      <PageHead
        eyebrow="Crescimento"
        title="Calendário"
        desc="Consultas do site, bloqueios, marcações e o seu Google Calendar num só sítio."
        actions={<Link className="btn btn--sm" href={base({ novo: today, evento: undefined })} scroll={false}>Novo evento</Link>}
      />

      {gMsg && <p className={`alert alert--${gMsg.tone}`} role="status" style={{ marginBottom: '1.25rem' }}>{gMsg.text}</p>}

      <div className="card gcal">
        <svg className="gcal__icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 6h16v14H4zM4 10h16M8 3v5M16 3v5" fill="none" stroke="currentColor" strokeWidth="1.3" strokeLinecap="round" /></svg>
        <div className="gcal__text">
          <h2>Google Calendar</h2>
          {google ? (
            <p className="small">
              Ligado{google.google_email ? <> como <strong>{google.google_email}</strong></> : ''}.{' '}
              {google.last_synced_at ? `Última sincronização: ${shortDateTime(google.last_synced_at)}.` : 'A sincronizar…'}
              {google.last_error && <span className="gcal__err"> {google.last_error}</span>}
            </p>
          ) : (
            <p className="small muted">
              Ligue a sua conta Google: os seus eventos aparecem aqui e os bloqueios, marcações{me.id === ownerId ? ' e consultas pagas' : ''} da app aparecem no Google.
              {me.id === ownerId && ' Os eventos «ocupado» do seu Google retiram vagas à marcação de consultas do site.'}
            </p>
          )}
        </div>
        <div className="gcal__actions">
          {google ? (
            <>
              <form action={syncGoogleNow}><SubmitButton className="btn btn--sm btn--ghost" pendingText="A sincronizar…">Sincronizar agora</SubmitButton></form>
              <form action={disconnectGoogle}><SubmitButton className="btn btn--sm btn--danger" pendingText="A desligar…"
                confirm="Desligar o Google Calendar? Os seus eventos do Google deixam de aparecer aqui e os bloqueios e marcações da app saem do seu Google. As consultas pagas ficam no Google.">Desligar</SubmitButton></form>
            </>
          ) : (
            // Link normal (não prefetch): sai para o Google
            <a className="btn btn--sm" href="/backoffice/calendario/google/ligar">Ligar Google Calendar</a>
          )}
        </div>
      </div>

      <div className="toolbar">
        <FilterSelect param="pessoa" label="Calendário de" allLabel={`O meu calendário (${nameOf.get(me.id) ?? 'eu'})`}
          options={[{ value: 'equipa', label: 'Toda a equipa' }, ...others.map(p => ({ value: p.id, label: `${p.name}${p.id === ownerId ? ' · agenda do site' : ''}` }))]} />
        {ownerId && (
          <p className="small muted">
            Agenda da marcação online: <strong>{nameOf.get(ownerId) ?? '—'}</strong>. Os bloqueios e marcações desta pessoa (e os eventos «ocupado» do seu Google) retiram vagas no site.
          </p>
        )}
        {!ownerId && <p className="small" style={{ color: 'var(--danger)' }}>Escolha em Agendamentos → Configurar agenda de quem é a agenda do site.</p>}
      </div>

      <MonthGrid y={y} mo={mo} today={today} items={items} summary={summary}
        hrefFor={mes => base({ mes, novo: undefined, evento: undefined })}
        newHref={day => base({ novo: day, evento: undefined })} />

      <p className="small muted" style={{ marginTop: '1rem' }}>
        Clique num dia para bloquear um horário ou criar uma marcação. Os eventos do Google são visíveis só para si; os bloqueios e marcações da app são visíveis para a equipa.
      </p>

      {draft && (
        <EventModal key={draft.id ?? `novo-${draft.day}`} draft={draft} members={people} canChooseOwner={me.role === 'socio'} agendaOwnerId={ownerId}
          closeHref={base({ novo: undefined, evento: undefined })} />
      )}
    </>
  )
}
