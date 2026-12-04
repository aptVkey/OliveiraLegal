import { LOGO, LOGO_VIEWBOX, type LogoNode } from '@/lib/billing/logo'

// Logótipo horizontal em SVG inline, com os traços finos reforçados (igual ao PDF)
const STROKE: Record<string, number> = { 'MARGARIDA A.': 1.6, OLIVEIRA: 1.2, ADVOGADA: 1.4, monograma: 0.9 }
const scaleOf = (tr?: string) => Math.abs(Number(tr?.match(/scale\(\s*(-?[\d.]+)/)?.[1] ?? 1)) || 1

function Nodes({ nodes, label }: { nodes: LogoNode[]; label: string }) {
  return <>{nodes.map((n, i) => n.t === 'g'
    ? <g key={i} transform={n.transform}><Nodes nodes={n.c ?? []} label={n.label ?? label} /></g>
    : <path key={i} d={n.d} transform={n.transform} fillRule={n.rule === 'evenodd' ? 'evenodd' : undefined}
        strokeWidth={(STROKE[label] ?? 1) / scaleOf(n.transform) / (label === 'monograma' ? 1.3 : 1)} />)}</>
}

export function BrandLogo({ className, color = 'currentColor' }: { className?: string; color?: string }) {
  return (
    <svg className={className} viewBox={`0 0 ${LOGO_VIEWBOX.width} ${LOGO_VIEWBOX.height}`} role="img" aria-label="Margarida A. Oliveira · Advogada"
      fill={color} stroke={color} strokeLinejoin="round">
      <Nodes nodes={LOGO} label="monograma" />
    </svg>
  )
}
