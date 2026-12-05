'use client'

import { useState } from 'react'

// Título e descrição para o Google, com contador de caracteres e pré-visualização do resultado de pesquisa
function Counter({ n, min, max }: { n: number; min: number; max: number }) {
  const ok = n >= min && n <= max
  return <span className={`sp-count${ok ? '' : ' sp-count--bad'}`} aria-live="polite">{n} / {max}</span>
}

export function SeoFields({ title, description, url }: { title: string; description: string; url: string }) {
  const [t, setT] = useState(title)
  const [d, setD] = useState(description)
  const crumbs = url.replace(/^https?:\/\//, '').split('/').filter(Boolean)
  return (
    <>
      <div className="field">
        <div className="sp-label"><label htmlFor="title">Título para o Google</label><Counter n={t.length} min={10} max={70} /></div>
        <input id="title" name="title" maxLength={70} required value={t} onChange={e => setT(e.target.value)} placeholder="Advogada de Direito Imobiliário em Albufeira | Margarida A. Oliveira" />
      </div>
      <div className="field">
        <div className="sp-label"><label htmlFor="meta_description">Descrição para o Google</label><Counter n={d.length} min={50} max={170} /></div>
        <textarea id="meta_description" name="meta_description" maxLength={170} rows={3} required value={d} onChange={e => setD(e.target.value)} />
      </div>
      <div className="sp-serp" aria-label="Pré-visualização no Google">
        <p className="sp-serp__url">{crumbs[0]}{crumbs.length > 1 && <span> › {crumbs.slice(1).join(' › ')}</span>}</p>
        <p className="sp-serp__title">{t || 'Título da página'}</p>
        <p className="sp-serp__desc">{d || 'A descrição aparece aqui, por baixo do título, nos resultados de pesquisa.'}</p>
      </div>
    </>
  )
}
