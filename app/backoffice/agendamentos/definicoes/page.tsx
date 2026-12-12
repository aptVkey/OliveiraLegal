import type { Metadata } from 'next'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import Link from 'next/link'
import { fmtDate } from '@/lib/format'
import { lisbonDay, lisbonTime } from '@/lib/calendar/time'
import { isAdminConfigured } from '@/lib/supabase/admin'
import { isStripeConfigured, isWebhookConfigured, stripeMode } from '@/lib/booking/server'
import { isEmailConfigured } from '@/lib/booking/email'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { BackLink, Badge, PageHead } from '@/components/ui'
import { addHours, removeHours, saveAgendaOwner, saveBookingSettings } from '../actions'
import { WEEKDAYS } from '../labels'

export const metadata: Metadata = { title: 'Definições da agenda' }

export default async function DefinicoesAgenda() {
  const me = await requireMember()
  const isSocio = me.role === 'socio'
  const db = await createClient()
  const [{ data: s }, { data: hours }, { data: members }] = await Promise.all([
    db.from('booking_settings').select('*').eq('id', 1).maybeSingle(),
    db.from('booking_hours').select('id, weekday, start_time, end_time').order('weekday').order('start_time'),
    db.from('profiles').select('id, full_name').eq('active', true).order('full_name'),
  ])
  // Próximos bloqueios e marcações da agenda do site
  const { data: blocks } = s?.owner_id
    ? await db.from('calendar_events').select('id, title, starts_at, ends_at, all_day').eq('owner_id', s.owner_id)
        .gt('ends_at', new Date().toISOString()).order('starts_at').limit(12)
    : { data: [] as { id: string; title: string; starts_at: string; ends_at: string; all_day: boolean }[] }
  const eur = (c?: number | null) => (c == null ? '' : (c / 100).toFixed(2).replace('.', ','))
  const hhmm = (t: string) => t.slice(0, 5)
  const dis = !isSocio

  const checks = [
    { ok: isAdminConfigured, label: 'Chave secreta do Supabase', hint: 'SUPABASE_SECRET_KEY' },
    { ok: isStripeConfigured, label: `Stripe${stripeMode ? ` (modo ${stripeMode})` : ''}`, hint: 'STRIPE_SECRET_KEY' },
    { ok: isWebhookConfigured, label: 'Webhook do Stripe', hint: 'STRIPE_WEBHOOK_SECRET' },
    { ok: isEmailConfigured, label: 'E-mails de confirmação (Resend)', hint: 'RESEND_API_KEY e BOOKING_EMAIL_FROM' },
  ]

  return (
    <>
      <BackLink href="/backoffice/agendamentos">Agendamentos</BackLink>
      <PageHead eyebrow="Agendamentos" title="Definições da agenda"
        desc="Preços, formato, horário e agenda do site. As alterações aparecem no site de imediato." />
      <div className="cols">
        <div className="stack">
          <div className="card">
            <h2>Marcação online</h2>
            <ActionForm action={saveBookingSettings} className="form">
              <label className="check full"><input type="checkbox" name="enabled" defaultChecked={!!s?.enabled} disabled={dis} /> Mostrar a secção “Agendar” no site</label>
              <div className="field full"><label htmlFor="title">Título</label><input id="title" name="title" maxLength={120} defaultValue={s?.title ?? ''} disabled={dis} /></div>
              <div className="field full"><label htmlFor="intro">Texto de apresentação</label><textarea id="intro" name="intro" maxLength={600} defaultValue={s?.intro ?? ''} disabled={dis}
                placeholder="Escolha o dia, a hora e o formato que lhe for mais conveniente…" /></div>

              <label className="check"><input type="checkbox" name="presencial_enabled" defaultChecked={!!s?.presencial_enabled} disabled={dis} /> Presencial</label>
              <label className="check"><input type="checkbox" name="online_enabled" defaultChecked={!!s?.online_enabled} disabled={dis} /> Online</label>
              <div className="field"><label htmlFor="price_presencial">Preço presencial (€)</label><input id="price_presencial" name="price_presencial" inputMode="decimal" defaultValue={eur(s?.price_presencial)} disabled={dis} /></div>
              <div className="field"><label htmlFor="price_online">Preço online (€)</label><input id="price_online" name="price_online" inputMode="decimal" defaultValue={eur(s?.price_online)} disabled={dis} /></div>

              <div className="field"><label htmlFor="duration_min">Duração (min)</label><input id="duration_min" name="duration_min" type="number" min={15} max={240} step={5} defaultValue={s?.duration_min ?? 60} disabled={dis} /></div>
              <div className="field"><label htmlFor="step_min">Intervalo entre horários (min)</label><input id="step_min" name="step_min" type="number" min={15} max={240} step={5} defaultValue={s?.step_min ?? 60} disabled={dis} /></div>
              <div className="field"><label htmlFor="min_notice_hours">Antecedência mínima (horas)</label><input id="min_notice_hours" name="min_notice_hours" type="number" min={0} max={720} defaultValue={s?.min_notice_hours ?? 24} disabled={dis} /></div>
              <div className="field"><label htmlFor="max_days_ahead">Marcar até (dias)</label><input id="max_days_ahead" name="max_days_ahead" type="number" min={1} max={180} defaultValue={s?.max_days_ahead ?? 30} disabled={dis} /></div>

              <div className="field full"><label htmlFor="address">Morada (consultas presenciais)</label><input id="address" name="address" maxLength={300} defaultValue={s?.address ?? ''} disabled={dis} placeholder="Rua …, 8200-000 Albufeira" /></div>
              <div className="field full"><label htmlFor="online_instructions">Link / instruções (consultas online)</label><textarea id="online_instructions" name="online_instructions" maxLength={600} defaultValue={s?.online_instructions ?? ''} disabled={dis}
                placeholder="https://meet.google.com/… ou https://teams.microsoft.com/… — vai no e-mail e no convite do calendário (não aparece no site)." /></div>
              <div className="field full"><label htmlFor="notify_email">E-mail do advogado / escritório</label><input id="notify_email" name="notify_email" type="email" defaultValue={s?.notify_email ?? ''} disabled={dis} placeholder="Recebe cada marcação com o convite .ics" /></div>
              {isSocio && <div className="form__actions full"><SubmitButton>Guardar</SubmitButton></div>}
            </ActionForm>
          </div>
        </div>

        <div className="stack">
          <div className="card">
            <h2>Ligações</h2>
            <ul className="list">
              {checks.map(c => (
                <li className="list__item" key={c.hint}>
                  <span>{c.label}<div className="small muted">{c.hint}</div></span>
                  <Badge tone={c.ok ? 'ok' : 'warn'}>{c.ok ? 'Ligado' : 'Em falta'}</Badge>
                </li>
              ))}
            </ul>
          </div>

          <div className="card">
            <h2>Horário semanal</h2>
            <p className="small muted" style={{ marginBottom: '.75rem' }}>Hora de Lisboa. Os horários são gerados dentro destes períodos.</p>
            <div className="list">
              {!(hours ?? []).length && <p className="small muted">Sem períodos — o site não mostra horários.</p>}
              {(hours ?? []).map(r => (
                <div className="list__item" key={r.id}>
                  <span>{WEEKDAYS[r.weekday]} · {hhmm(r.start_time)}–{hhmm(r.end_time)}</span>
                  {isSocio && (
                    <form action={removeHours}><input type="hidden" name="id" value={r.id} />
                      <button className="link small" type="submit" style={{ background: 'none', border: 0, cursor: 'pointer' }}>Remover</button></form>
                  )}
                </div>
              ))}
            </div>
            {isSocio && (
              <ActionForm action={addHours} className="inline-form" resetOnSuccess>
                <div className="field" style={{ marginTop: '1rem' }}><label htmlFor="weekday">Dia</label>
                  <select id="weekday" name="weekday" defaultValue="1">{WEEKDAYS.slice(1).map((d, i) => <option key={d} value={i + 1}>{d}</option>)}</select></div>
                <div className="field"><label htmlFor="start_time">Das</label><input id="start_time" name="start_time" type="time" defaultValue="09:30" /></div>
                <div className="field"><label htmlFor="end_time">Às</label><input id="end_time" name="end_time" type="time" defaultValue="12:30" /></div>
                <SubmitButton className="btn btn--sm">Adicionar</SubmitButton>
              </ActionForm>
            )}
          </div>

          <div className="card">
            <h2>Agenda e bloqueios</h2>
            <p className="small muted" style={{ marginTop: 0 }}>
              As vagas do site seguem o calendário desta pessoa: os seus bloqueios, marcações e eventos «ocupado» do Google Calendar deixam de aparecer como disponíveis.
            </p>
            <ActionForm action={saveAgendaOwner} className="inline-form">
              <div className="field field--grow"><label htmlFor="owner_id">Agenda das consultas do site</label>
                <select id="owner_id" name="owner_id" defaultValue={s?.owner_id ?? ''} disabled={dis} required>
                  <option value="" disabled>Escolher…</option>
                  {(members ?? []).map(m => <option key={m.id} value={m.id}>{m.full_name || '—'}</option>)}
                </select></div>
              {isSocio && <SubmitButton className="btn btn--sm">Guardar</SubmitButton>}
            </ActionForm>
            <div className="list" style={{ marginTop: '1rem' }}>
              {!(blocks ?? []).length && <p className="small muted">Sem bloqueios marcados.</p>}
              {(blocks ?? []).map(b => (
                <div className="list__item" key={b.id}>
                  <span>{b.all_day ? fmtDate(lisbonDay(b.starts_at)) : `${fmtDate(lisbonDay(b.starts_at))}, ${lisbonTime(b.starts_at)}–${lisbonTime(b.ends_at)}`}
                    <span className="muted"> · {b.title}</span></span>
                </div>
              ))}
            </div>
            <p style={{ marginTop: '1rem' }}><Link className="btn btn--sm btn--ghost" href="/backoffice/calendario">Bloquear horários no Calendário</Link></p>
          </div>
        </div>
      </div>
    </>
  )
}
