import 'server-only'
import { Document, G, Link, Page, Path, StyleSheet, Svg, Text, View, renderToBuffer } from '@react-pdf/renderer'
import { eur, fmtDate, fmtMinutes } from '@/lib/format'
import type { BillingTemplate, FeeNote } from './note'
import { LOGO, LOGO_VIEWBOX, type LogoNode } from './logo'

// Cores da marca (iguais às do site e dos e-mails)
const LOGO_W = 160 // pt
const C = { olive: '#626A43', ivory: '#F3EFE5', paper: '#FBF9F4', rule: '#E6E1D6', ink: '#3f4530', muted: '#7a7f66' }

// As fontes base do PDF não têm os espaços finos que o Intl usa nos números ("1 230,00 €")
const t = (s: string | null | undefined) => (s ?? '').replace(/[   ]/g, ' ')
const money = (v: number) => t(eur(v))

// Texto com várias linhas: uma <Text> por linha (as quebras dentro de uma só <Text> deixam espaços a mais)
function Lines({ text, style }: { text: string | null | undefined; style?: any }) {
  return <View>{t(text).split(/\r?\n/).map((l, i) => <Text key={i} style={style}>{l || ' '}</Text>)}</View>
}

const s = StyleSheet.create({
  page: { paddingTop: 0, paddingBottom: 54, paddingHorizontal: 0, fontFamily: 'Helvetica', fontSize: 9.5, color: C.ink, backgroundColor: '#ffffff' },
  band: { backgroundColor: C.olive, paddingVertical: 24, paddingHorizontal: 44, flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  logo: { width: LOGO_W, height: LOGO_W * LOGO_VIEWBOX.height / LOGO_VIEWBOX.width },
  bandRight: { alignItems: 'flex-end' },
  docTitle: { fontSize: 8, letterSpacing: 2, color: C.ivory, textTransform: 'uppercase' },
  docNumber: { fontFamily: 'Times-Roman', fontSize: 20, color: C.ivory, marginTop: 4 },
  docDate: { fontSize: 8.5, color: C.ivory, marginTop: 3, opacity: 0.85 },
  body: { paddingHorizontal: 44, paddingTop: 26 },
  parties: { flexDirection: 'row', gap: 24, marginBottom: 20 },
  party: { flex: 1, padding: 12, borderWidth: 1, borderColor: C.rule, borderRadius: 6, backgroundColor: C.paper },
  label: { fontSize: 7, letterSpacing: 1.5, textTransform: 'uppercase', color: C.muted, marginBottom: 5 },
  strong: { fontFamily: 'Helvetica-Bold' },
  intro: { marginBottom: 14 },
  caseHead: { flexDirection: 'row', alignItems: 'baseline', marginTop: 10, paddingBottom: 6, borderBottomWidth: 1, borderBottomColor: C.olive },
  caseRef: { fontSize: 8.5, color: C.muted, marginRight: 8 },
  caseTitle: { fontFamily: 'Times-Roman', fontSize: 13, color: C.olive, flex: 1 },
  thead: { flexDirection: 'row', paddingVertical: 5, borderBottomWidth: 1, borderBottomColor: C.rule },
  th: { fontSize: 7, letterSpacing: 1.2, textTransform: 'uppercase', color: C.muted },
  row: { flexDirection: 'row', paddingVertical: 6, borderBottomWidth: 1, borderBottomColor: C.rule },
  cTask: { flex: 1, paddingRight: 8 },
  cTime: { width: 70, textAlign: 'right' },
  cAmount: { width: 80, textAlign: 'right' },
  hint: { fontSize: 7.5, color: C.muted, marginTop: 1 },
  caseTotal: { flexDirection: 'row', paddingVertical: 6 },
  totals: { marginTop: 18, marginLeft: 'auto', width: 230, borderWidth: 1, borderColor: C.rule, borderRadius: 6, padding: 12, backgroundColor: C.paper },
  totalRow: { flexDirection: 'row', justifyContent: 'space-between', marginBottom: 4 },
  grand: { flexDirection: 'row', justifyContent: 'space-between', borderTopWidth: 1, borderTopColor: C.olive, paddingTop: 6, marginTop: 4 },
  grandText: { fontFamily: 'Times-Roman', fontSize: 14, color: C.olive },
  notes: { marginTop: 16 },
  payRow: { marginTop: 14, flexDirection: 'row', justifyContent: 'flex-end', alignItems: 'center', gap: 12 },
  payHint: { fontSize: 7.5, color: C.muted, textAlign: 'right', maxWidth: 200 },
  payBtn: { backgroundColor: C.olive, color: C.ivory, borderRadius: 14, paddingVertical: 8, paddingHorizontal: 16, fontSize: 9.5, textDecoration: 'none' },
  paid: { marginTop: 14, marginLeft: 'auto', paddingVertical: 6, paddingHorizontal: 12, borderRadius: 12, borderWidth: 1, borderColor: C.olive, color: C.olive, fontSize: 9 },
  viewLink: { color: C.olive, textDecoration: 'none' },
  footerText: { marginTop: 18, paddingTop: 10, borderTopWidth: 1, borderTopColor: C.rule, color: C.ink },
  pageFoot: { position: 'absolute', bottom: 22, left: 44, right: 44, flexDirection: 'row', justifyContent: 'space-between', fontSize: 7.5, color: C.muted },
})

// ── Logótipo em vetor ──
// As letras finas do logótipo (MARGARIDA A., ADVOGADA) quase desaparecem num PDF pequeno:
// um contorno da mesma cor engrossa os traços sem mudar o desenho.
// Espessura do contorno em unidades do logótipo (820 de largura), por bloco de texto.
const STROKE: Record<string, number> = { 'MARGARIDA A.': 1.6, OLIVEIRA: 1.2, ADVOGADA: 1.4, monograma: 0.9 }
const scaleOf = (tr?: string) => Math.abs(Number(tr?.match(/scale\(\s*(-?[\d.]+)/)?.[1] ?? 1)) || 1

function LogoNodes({ nodes, label }: { nodes: LogoNode[]; label: string }) {
  return <>{nodes.map((n, i) => n.t === 'g'
    ? <G key={i} transform={n.transform}><LogoNodes nodes={n.c ?? []} label={n.label ?? label} /></G>
    : <Path key={i} d={n.d!} transform={n.transform} fill={C.ivory} fillRule={n.rule === 'evenodd' ? 'evenodd' : undefined}
        stroke={C.ivory} strokeWidth={(STROKE[label] ?? 1) / scaleOf(n.transform) / (label === 'monograma' ? 1.3 : 1)} strokeLinejoin="round" />)}</>
}

function Logo() {
  return (
    <Svg style={s.logo} viewBox={`0 0 ${LOGO_VIEWBOX.width} ${LOGO_VIEWBOX.height}`}>
      <LogoNodes nodes={LOGO} label="monograma" />
    </Svg>
  )
}

export type PdfLinks = { view: string; pay: string | null }

function FeeNoteDoc({ note, tpl, links }: { note: FeeNote; tpl: BillingTemplate; links?: PdfLinks }) {
  return (
    <Document title={`Nota de honorários ${note.number}`} author="Margarida A. Oliveira" language="pt-PT">
      <Page size="A4" style={s.page}>
        <View style={s.band}>
          <Logo />
          <View style={s.bandRight}>
            <Text style={s.docTitle}>Nota de honorários</Text>
            <Text style={s.docNumber}>{note.number}</Text>
            <Text style={s.docDate}>{t(fmtDate(note.createdAt))}</Text>
          </View>
        </View>

        <View style={s.body}>
          <View style={s.parties}>
            <View style={s.party}>
              <Text style={s.label}>De</Text>
              <Lines text={tpl.office_details} style={{ marginBottom: 2 }} />
            </View>
            <View style={s.party}>
              <Text style={s.label}>Cliente</Text>
              <Text style={[s.strong, { marginBottom: 2 }]}>{t(note.client.name)}</Text>
              {note.client.nif && <Text>NIF {t(note.client.nif)}</Text>}
              {note.client.address && <Lines text={note.client.address} style={{ marginBottom: 2 }} />}
            </View>
          </View>

          {tpl.intro_text.trim() && <View style={s.intro}><Lines text={tpl.intro_text} style={{ marginBottom: 2 }} /></View>}

          {note.cases.map(c => (
            <View key={c.id} wrap>
              <View style={s.caseHead} wrap={false}>
                {c.reference ? <Text style={s.caseRef}>{c.reference}</Text> : null}
                <Text style={s.caseTitle}>{t(c.title)}</Text>
              </View>
              <View style={s.thead} wrap={false}>
                <Text style={[s.th, s.cTask]}>Tarefa</Text>
                <Text style={[s.th, s.cTime]}>Tempo</Text>
                <Text style={[s.th, s.cAmount]}>Valor</Text>
              </View>
              {c.lines.map(l => (
                <View key={l.key} style={s.row} wrap={false}>
                  <View style={s.cTask}>
                    <Text>{t(l.title)}</Text>
                    {!l.billable && <Text style={s.hint}>Não faturável</Text>}
                  </View>
                  <Text style={s.cTime}>{fmtMinutes(l.minutes)}</Text>
                  <Text style={s.cAmount}>{money(l.amount)}</Text>
                </View>
              ))}
              <View style={s.caseTotal} wrap={false}>
                <Text style={[s.cTask, s.strong]}>Total do caso</Text>
                <Text style={[s.cTime, s.strong]}>{fmtMinutes(c.minutes)}</Text>
                <Text style={[s.cAmount, s.strong]}>{money(c.amount)}</Text>
              </View>
            </View>
          ))}

          <View style={s.totals} wrap={false}>
            <View style={s.totalRow}><Text style={{ color: C.muted }}>Tempo total</Text><Text>{fmtMinutes(note.minutes)}</Text></View>
            <View style={s.totalRow}><Text style={{ color: C.muted }}>Honorários</Text><Text>{money(note.subtotal)}</Text></View>
            {note.vatRate > 0 && <View style={s.totalRow}><Text style={{ color: C.muted }}>IVA ({t(String(note.vatRate).replace('.', ','))}%)</Text><Text>{money(note.vat)}</Text></View>}
            <View style={s.grand}><Text style={s.grandText}>Total</Text><Text style={s.grandText}>{money(note.total)}</Text></View>
          </View>

          {note.paidAt
            ? <Text style={s.paid}>Paga online a {t(fmtDate(note.paidAt))}</Text>
            : links?.pay && note.status !== 'anulada' && note.total > 0 && (
              <View style={s.payRow} wrap={false}>
                <Text style={s.payHint}>Pagamento seguro por cartão, MB WAY ou Multibanco (Stripe)</Text>
                <Link src={links.pay} style={s.payBtn}>Pagar online · {money(note.total)}</Link>
              </View>
            )}

          {note.notes && <View style={s.notes}><Lines text={note.notes} style={{ marginBottom: 2 }} /></View>}
          {tpl.footer_text.trim() && <View style={s.footerText} wrap={false}><Lines text={tpl.footer_text} style={{ marginBottom: 2 }} /></View>}
        </View>

        <View style={s.pageFoot} fixed>
          {links ? <Link src={links.view} style={[s.viewLink, { color: C.muted }]}>Margarida A. Oliveira · {note.number} · ver online</Link>
            : <Text>Margarida A. Oliveira · Advogada · {note.number}</Text>}
          <Text render={({ pageNumber, totalPages }) => `${pageNumber} / ${totalPages}`} />
        </View>
      </Page>
    </Document>
  )
}

export async function renderFeeNotePdf(note: FeeNote, tpl: BillingTemplate, links?: PdfLinks): Promise<Buffer> {
  return renderToBuffer(<FeeNoteDoc note={note} tpl={tpl} links={links} />)
}
