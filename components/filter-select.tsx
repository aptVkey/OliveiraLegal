'use client'

import { usePathname, useRouter, useSearchParams } from 'next/navigation'
import { Suspense, useTransition } from 'react'

type Option = { value: string; label: string }
type Props = { param: string; label: string; allLabel: string; options: Option[] }

// Filtro por lista: ao escolher uma opção, atualiza ?param= na URL e o servidor devolve a lista filtrada
function Select({ param, label, allLabel, options }: Props) {
  const router = useRouter()
  const pathname = usePathname()
  const params = useSearchParams()
  const [pending, startTransition] = useTransition()
  const current = params.get(param) ?? ''

  return (
    <select
      className={`filter-select${current ? ' is-active' : ''}${pending ? ' is-pending' : ''}`}
      aria-label={label}
      value={current}
      onChange={e => {
        const next = new URLSearchParams(params.toString())
        if (e.target.value) next.set(param, e.target.value); else next.delete(param)
        next.delete('pagina')
        const qs = next.toString()
        startTransition(() => router.replace(qs ? `${pathname}?${qs}` : pathname, { scroll: false }))
      }}
    >
      <option value="">{allLabel}</option>
      {options.map(o => <option key={o.value} value={o.value}>{o.label}</option>)}
    </select>
  )
}

export function FilterSelect(props: Props) {
  return (
    <Suspense fallback={<select className="filter-select" aria-label={props.label} disabled><option>{props.allLabel}</option></select>}>
      <Select {...props} />
    </Suspense>
  )
}
