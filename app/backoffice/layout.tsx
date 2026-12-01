import { requireMember } from '@/lib/auth'
import { ROLES } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { ResponsiveTables } from '@/components/responsive-tables'
import { RowClick } from '@/components/row-click'
import { Sidebar } from './sidebar'

export default async function BackofficeLayout({ children }: { children: React.ReactNode }) {
  const member = await requireMember()
  const db = await createClient()
  const { data: running } = await db.from('time_entries')
    .select('started_at, paused_at, paused_seconds, description, task:tasks(title), case:cases(reference)')
    .eq('member_id', member.id).is('ended_at', null).maybeSingle()

  return (
    <Sidebar
      name={member.fullName}
      role={member.role}
      roleLabel={ROLES[member.role]}
      running={running ? { started_at: running.started_at, paused_at: running.paused_at, paused_seconds: running.paused_seconds, label: [(running.case as any)?.reference, (running.task as any)?.title ?? running.description].filter(Boolean).join(' · ') || 'Tempo interno' } : null}
    >
      <RowClick />
      <ResponsiveTables />
      {children}
    </Sidebar>
  )
}
