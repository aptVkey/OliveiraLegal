'use client'

import { useEffect, useId, useMemo, useRef, useState } from 'react'

export type SearchOption = { value: string; label: string; hint?: string }

export type OptionSource = 'casos' | 'clientes' | 'tarefas'

// Listas pedidas ao servidor uma vez por página e partilhadas por todos os campos
const cache = new Map<OptionSource, Promise<SearchOption[]>>()
function loadOptions(src: OptionSource) {
  let p = cache.get(src)
  if (!p) {
    p = fetch(`/backoffice/opcoes?tipo=${src}`, { credentials: 'same-origin' })
      .then(r => (r.ok ? r.json() : Promise.reject(new Error(String(r.status)))))
    p.catch(() => cache.delete(src)) // tenta de novo na próxima abertura
    cache.set(src, p)
  }
  return p
}

const norm = (s: string) => s.normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase()
const MAX = 60 // resultados mostrados de cada vez

// Seleção com pesquisa: escreve-se parte do texto (ref., título, cliente…) e a lista filtra.
// Envia o valor num campo escondido com o mesmo `name`, como um <select>.
export function SearchSelect({ id, name, options: given, source, defaultValue = '', defaultLabel, emptyLabel, placeholder = 'Pesquisar…', onChange }: {
  id: string
  name: string
  /** Opções já conhecidas, ou `source` para as pedir ao servidor quando o campo é aberto */
  options?: SearchOption[]
  source?: OptionSource
  defaultValue?: string
  /** Texto do valor inicial enquanto a lista ainda não foi carregada */
  defaultLabel?: string
  /** Opção sem valor (ex.: "— Sem tarefa —"); se omitida, não há opção vazia */
  emptyLabel?: string
  placeholder?: string
  onChange?: (value: string) => void
}) {
  const [loaded, setLoaded] = useState<SearchOption[] | null>(null)
  const [loading, setLoading] = useState(false)
  const [failed, setFailed] = useState(false)
  const options = given ?? loaded ?? []
  const all = useMemo(() => (emptyLabel !== undefined ? [{ value: '', label: emptyLabel }, ...options] : options), [options, emptyLabel])
  const labelOf = (v: string) => all.find(o => o.value === v)?.label ?? (v && v === defaultValue ? defaultLabel ?? '' : '')
  const ensure = () => {
    if (!source || loaded || loading) return
    setLoading(true); setFailed(false)
    loadOptions(source).then(setLoaded, () => setFailed(true)).finally(() => setLoading(false))
  }
  const [value, setValue] = useState(defaultValue)
  const [query, setQuery] = useState<string | null>(null) // null = fechado, mostra a opção escolhida
  const [active, setActive] = useState(0)
  const box = useRef<HTMLDivElement>(null)
  const list = useRef<HTMLUListElement>(null)
  const listId = useId()

  const results = useMemo(() => {
    if (query === null) return all
    const words = norm(query).split(/\s+/).filter(Boolean)
    if (!words.length) return all
    return all.filter(o => o.value && words.every(w => norm(`${o.label} ${o.hint ?? ''}`).includes(w)))
  }, [all, query])
  const shown = results.slice(0, MAX)

  const pick = (v: string) => {
    setValue(v); setQuery(null); onChange?.(v)
  }

  // Formulário limpo depois de guardar → volta ao valor inicial
  useEffect(() => {
    const form = box.current?.closest('form')
    if (!form) return
    const reset = () => { setValue(defaultValue); setQuery(null) }
    form.addEventListener('reset', reset)
    return () => form.removeEventListener('reset', reset)
  }, [defaultValue])

  // Fecha ao clicar fora
  useEffect(() => {
    if (query === null) return
    const out = (e: MouseEvent) => { if (!box.current?.contains(e.target as Node)) setQuery(null) }
    document.addEventListener('mousedown', out)
    return () => document.removeEventListener('mousedown', out)
  }, [query])

  useEffect(() => { list.current?.querySelector<HTMLElement>('[aria-selected="true"]')?.scrollIntoView({ block: 'nearest' }) }, [active])

  const open = query !== null
  return (
    <div className={`search-select${open ? ' is-open' : ''}`} ref={box}>
      <input type="hidden" name={name} value={value} />
      <input
        id={id}
        type="text"
        role="combobox"
        aria-expanded={open}
        aria-controls={listId}
        aria-autocomplete="list"
        aria-activedescendant={open && shown[active] ? `${listId}-${active}` : undefined}
        autoComplete="off"
        spellCheck={false}
        placeholder={open ? placeholder : labelOf(value) || placeholder}
        value={open ? query : labelOf(value)}
        onFocus={e => { ensure(); setQuery(''); setActive(Math.max(0, all.findIndex(o => o.value === value))); e.currentTarget.select() }}
        onPointerEnter={ensure /* começa a carregar ao passar o rato */}
        onChange={e => { setQuery(e.target.value); setActive(0) }}
        onKeyDown={e => {
          if (e.key === 'ArrowDown') { e.preventDefault(); if (!open) setQuery(''); setActive(a => Math.min(a + 1, shown.length - 1)) }
          else if (e.key === 'ArrowUp') { e.preventDefault(); setActive(a => Math.max(a - 1, 0)) }
          else if (e.key === 'Enter') { if (open) { e.preventDefault(); if (shown[active]) pick(shown[active].value) } }
          else if (e.key === 'Escape') { if (open) { e.preventDefault(); setQuery(null) } }
          else if (e.key === 'Tab') setQuery(null)
        }}
      />
      {open && (
        <ul className="search-select__list" role="listbox" id={listId} ref={list}>
          {shown.length ? shown.map((o, i) => (
            <li key={o.value || '_'} id={`${listId}-${i}`} role="option" aria-selected={i === active}
              className={o.value === value ? 'is-current' : undefined}
              onMouseEnter={() => setActive(i)}
              onMouseDown={e => { e.preventDefault(); pick(o.value) }}>
              <span>{o.label}</span>{o.hint && <small>{o.hint}</small>}
            </li>
          )) : <li className="search-select__empty">{loading ? 'A carregar…' : failed ? 'Não foi possível carregar a lista. Feche e abra de novo.' : 'Sem resultados'}</li>}
          {loading && shown.length > 0 && <li className="search-select__empty">A carregar…</li>}
          {results.length > MAX && <li className="search-select__more">Mais {results.length - MAX} resultados: continue a escrever para filtrar</li>}
        </ul>
      )}
    </div>
  )
}
