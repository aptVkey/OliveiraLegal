import { getMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { getTemplate, sampleNote } from '@/lib/billing/note'
import { renderFeeNotePdf } from '@/lib/billing/pdf'

export const dynamic = 'force-dynamic'
export const runtime = 'nodejs'

// Pré-visualização do modelo com uma nota de exemplo
export async function GET() {
  const me = await getMember()
  if (!me || me.mustChangePassword || !CAN.billing(me.role)) return new Response('Sem acesso', { status: 403 })
  const tpl = await getTemplate(await createClient())
  const pdf = await renderFeeNotePdf(sampleNote(tpl.vat_rate), tpl, { view: 'https://www.oliveiralegal.com/nota/exemplo', pay: 'https://www.oliveiralegal.com/nota/exemplo/pagar' })
  return new Response(new Uint8Array(pdf), {
    headers: { 'Content-Type': 'application/pdf', 'Content-Disposition': 'inline; filename="exemplo.pdf"', 'Cache-Control': 'private, no-store' },
  })
}
