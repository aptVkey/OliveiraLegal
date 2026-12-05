import type { Metadata } from 'next'
import { notFound, redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { faqText, type FaqItem } from '@/lib/site-pages/render'
import { isLang, LANG_NAME, pathOf } from '@/lib/site-pages/i18n'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { BackLink, Badge, PageHead } from '@/components/ui'
import { createTranslation, deletePage, savePage } from '../actions'

export const metadata: Metadata = { title: 'Editar página do site' }

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

export default async function EditSitePage({ params, searchParams }: { params: Promise<{ id: string }>; searchParams: Promise<{ guardada?: string; traducao?: string }> }) {
  const me = await requireMember()
  if (me.role !== 'socio') redirect('/backoffice')
  const { id } = await params
  const sp = await searchParams
  const isNew = id === 'nova'
  let p: Record<string, unknown> | null = null
  const db = await createClient()
  if (!isNew) {
    if (!UUID.test(id)) notFound()
    const { data } = await db.from('site_pages').select('*').eq('id', id).maybeSingle()
    if (!data) notFound()
    p = data
  }
  // Páginas portuguesas (origem das traduções) e versões desta página noutras línguas
  const { data: ptPages } = await db.from('site_pages').select('id, nav_label, kind').eq('lang', 'pt').order('kind').order('sort').order('nav_label')
  const pageLang = isLang(p?.lang) ? p.lang : 'pt'
  const sourceId = (p?.translation_of as string | null) ?? (pageLang === 'pt' && !isNew ? id : null)
  const { data: versions } = sourceId
    ? await db.from('site_pages').select('id, lang, slug, kind, status').or(`id.eq.${sourceId},translation_of.eq.${sourceId}`)
    : { data: [] as { id: string; lang: string; slug: string; kind: string; status: string }[] }
  const v = (k: string, d = '') => (p?.[k] ?? d) as string
  const slug = v('slug')
  const href = pathOf(v('kind', 'servico'), slug, pageLang)

  return (
    <>
      <BackLink href="/backoffice/site">Páginas do site</BackLink>
      <PageHead eyebrow="Páginas do site" title={isNew ? 'Nova página' : v('nav_label')}
        desc={isNew ? 'Comece como rascunho; publique só depois de rever o texto.' : undefined}
        actions={!isNew ? <a className="btn btn--sm btn--ghost" href={href} target="_blank" rel="noopener">{v('status') === 'publicada' ? 'Ver no site' : 'Pré-visualizar'}</a> : undefined} />
      {sp.guardada && <p className="alert alert--info" role="status">Página criada como rascunho.</p>}
      {sp.traducao && <p className="alert alert--info" role="status">Versão em {sp.traducao} criada como rascunho, com o texto português para traduzir. Ajuste também o endereço para a língua (ex.: real-estate-law).</p>}
      <div className="cols">
        <div className="card">
          <ActionForm action={savePage} className="form">
            {!isNew && <input type="hidden" name="id" value={id} />}
            <h2>Google</h2>
            <div className="field"><label htmlFor="title">Título para o Google (10–70 caracteres)</label>
              <input id="title" name="title" maxLength={70} required defaultValue={v('title')} placeholder="Advogada de Direito Imobiliário em Albufeira | Margarida A. Oliveira" /></div>
            <div className="field"><label htmlFor="meta_description">Descrição para o Google (50–170 caracteres)</label>
              <textarea id="meta_description" name="meta_description" maxLength={170} rows={3} required defaultValue={v('meta_description')} /></div>

            <h2 style={{ marginTop: '1.5rem' }}>Página</h2>
            <div className="field"><label htmlFor="eyebrow">Linha pequena por cima do título (opcional)</label>
              <input id="eyebrow" name="eyebrow" maxLength={80} defaultValue={v('eyebrow')} placeholder="Áreas de prática · Albufeira" /></div>
            <div className="field"><label htmlFor="h1">Título principal (H1)</label>
              <input id="h1" name="h1" maxLength={120} required defaultValue={v('h1')} /></div>
            <div className="field"><label htmlFor="intro">Introdução</label>
              <textarea id="intro" name="intro" rows={4} maxLength={1200} required defaultValue={v('intro')} /></div>
            <div className="field"><label htmlFor="body">Conteúdo</label>
              <textarea id="body" name="body" rows={22} maxLength={20000} defaultValue={v('body')} />
              <p className="small muted">Linha a começar por <code>## </code> = secção; <code>### </code> = subsecção; <code>- </code> = item de lista; linha em branco = novo parágrafo; <code>**texto**</code> = negrito; <code>[texto](/servicos/...)</code> = ligação.</p></div>
            <div className="field"><label htmlFor="faq">Perguntas frequentes</label>
              <textarea id="faq" name="faq" rows={12} defaultValue={faqText((p?.faq ?? []) as FaqItem[])} />
              <p className="small muted">Uma pergunta por bloco: 1.ª linha = pergunta, linhas seguintes = resposta. Separe as perguntas com uma linha em branco.</p></div>

            <h2 style={{ marginTop: '1.5rem' }}>Publicação</h2>
            <div className="field"><label htmlFor="slug">Endereço (sem /servicos/ ou /guias/ — depende do tipo)</label>
              <input id="slug" name="slug" required maxLength={120} defaultValue={slug} placeholder="direito-imobiliario" /></div>
            <div className="field"><label htmlFor="nav_label">Nome curto (ligações entre páginas)</label>
              <input id="nav_label" name="nav_label" required maxLength={60} defaultValue={v('nav_label')} placeholder="Direito Imobiliário" /></div>
            <div className="field"><label htmlFor="lang">Língua</label>
              <select id="lang" name="lang" defaultValue={pageLang}>
                <option value="pt">Português (/servicos, /guias)</option><option value="en">English (/en/services, /en/guides)</option><option value="fr">Français (/fr/services, /fr/guides)</option>
              </select></div>
            <div className="field"><label htmlFor="translation_of">Tradução de (só para EN e FR)</label>
              <select id="translation_of" name="translation_of" defaultValue={v('translation_of')}>
                <option value="">— Nenhuma —</option>
                {(ptPages ?? []).filter(x => x.id !== id).map(x => <option key={x.id} value={x.id}>{x.nav_label}{x.kind === 'guia' ? ' (guia)' : ''}</option>)}
              </select></div>
            <div className="field"><label htmlFor="kind">Tipo</label>
              <select id="kind" name="kind" defaultValue={v('kind', 'servico')}>
                <option value="servico">Serviço (/servicos/…)</option><option value="guia">Guia (/guias/…)</option><option value="servico_cidade">Serviço + cidade (/servicos/…)</option><option value="cidade">Cidade (/servicos/…)</option>
              </select></div>
            <div className="field"><label htmlFor="topic">Tema (liga guias e página de serviço, ex.: imobiliario)</label>
              <input id="topic" name="topic" maxLength={40} defaultValue={v('topic')} placeholder="imobiliario" /></div>
            <div className="field"><label htmlFor="reviewed_at">Revisto pela advogada em (mostrado nos guias)</label>
              <input id="reviewed_at" name="reviewed_at" type="date" defaultValue={v('reviewed_at')} /></div>
            <div className="field"><label htmlFor="city">Cidade</label>
              <input id="city" name="city" maxLength={60} defaultValue={v('city', 'Albufeira')} /></div>
            <div className="field"><label htmlFor="sort">Ordem</label>
              <input id="sort" name="sort" inputMode="numeric" defaultValue={String(p?.sort ?? 0)} /></div>
            <div className="field"><label htmlFor="status">Estado</label>
              <select id="status" name="status" defaultValue={v('status', 'rascunho')}>
                <option value="rascunho">Rascunho (só a equipa vê)</option><option value="publicada">Publicada (no site e no Google)</option>
              </select></div>
            <div className="form__actions"><SubmitButton>{isNew ? 'Criar rascunho' : 'Guardar'}</SubmitButton></div>
          </ActionForm>
        </div>
        <div className="stack">
          {!isNew && (
            <div className="card">
              <h2>Estado</h2>
              <p>{v('status') === 'publicada' ? <Badge tone="ok">Publicada</Badge> : <Badge tone="warn">Rascunho</Badge>}</p>
              <p className="small muted" style={{ marginTop: '.75rem' }}>Endereço: <a href={href} target="_blank" rel="noopener">{href}</a></p>
              <form action={deletePage} style={{ marginTop: '1rem' }}>
                <input type="hidden" name="id" value={id} />
                <SubmitButton className="btn btn--sm btn--ghost" confirm="Apagar esta página? Se estiver publicada, deixa de existir no site." confirmLabel="Apagar">Apagar página</SubmitButton>
              </form>
            </div>
          )}
          {!isNew && (
            <div className="card">
              <h2>Línguas</h2>
              <div className="list">
                {(['pt', 'en', 'fr'] as const).map(l => {
                  const ver = (versions ?? []).find(x => x.lang === l)
                  return (
                    <div className="list__item" key={l}>
                      <span>{LANG_NAME[l]} {ver && (ver.status === 'publicada' ? <Badge tone="ok">Publicada</Badge> : <Badge tone="warn">Rascunho</Badge>)}</span>
                      {ver ? (ver.id === id ? <span className="small muted">Esta página</span> : <a className="small" href={`/backoffice/site/${ver.id}`}>Abrir</a>)
                        : pageLang === 'pt' && l !== 'pt' ? (
                          <form action={createTranslation}>
                            <input type="hidden" name="id" value={id} /><input type="hidden" name="lang" value={l} />
                            <SubmitButton className="btn btn--sm btn--ghost">Criar versão</SubmitButton>
                          </form>
                        ) : <span className="small muted">—</span>}
                    </div>
                  )
                })}
              </div>
              <p className="small muted" style={{ marginTop: '.75rem' }}>As versões ficam ligadas entre si: o Google mostra a de cada língua e o site tem o seletor PT · EN · FR.</p>
            </div>
          )}
          <div className="card">
            <h2>Boas práticas</h2>
            <ul className="small" style={{ paddingLeft: '1.1rem', lineHeight: 1.7 }}>
              <li>Cada página deve ter conteúdo próprio e útil: o Google penaliza páginas iguais em que só muda a cidade.</li>
              <li>Informação objetiva, sem «os melhores» nem promessas de resultados (regras da Ordem dos Advogados sobre publicidade).</li>
              <li>Título com o serviço e a cidade no início; descrição com o que o visitante ganha em contactar.</li>
              <li>Publique só depois de rever o texto juridicamente.</li>
            </ul>
          </div>
        </div>
      </div>
    </>
  )
}
