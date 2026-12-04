import type { Metadata } from 'next'
import { notFound } from 'next/navigation'
import { connection } from 'next/server'
import { createAdminClient } from '@/lib/supabase/admin'
import { loadPublicFeeNote } from '@/lib/billing/note'
import { isOnlinePaymentReady, isPublicNoteReady, originOf, TOKEN } from '@/lib/billing/links'
import { PublicNote } from './view'

export const metadata: Metadata = { title: 'Nota de honorários', robots: { index: false, follow: false }, referrer: 'no-referrer' }

// Página que o cliente abre a partir do e-mail ou do PDF (link secreto, sem sessão)
export default async function NotaPublica({ params, searchParams }: {
  params: Promise<{ token: string }>; searchParams: Promise<{ o?: string; pago?: string; pagamento?: string }>
}) {
  await connection()
  const { token } = await params
  const sp = await searchParams
  if (!isPublicNoteReady || !TOKEN.test(token)) notFound()
  const data = await loadPublicFeeNote(createAdminClient(), token)
  if (!data) notFound()
  const { note, tpl } = data
  const canPay = isOnlinePaymentReady && !note.paidAt && note.status !== 'anulada' && note.total > 0
  return <PublicNote note={note} tpl={tpl} token={token} origin={originOf(sp.o)} canPay={canPay} sp={sp} />
}

