'use server'

import { revalidatePath } from 'next/cache'
import { after } from 'next/server'
import { redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { dbError, num, str, type FormState } from '@/lib/forms'
import { parseFaq, SLUG } from '@/lib/site-pages/render'
import { isLang, LANG_NAME } from '@/lib/site-pages/i18n'
import { notifyIndexNow, pageUrl } from '@/lib/site-pages/indexnow'

const KINDS = ['servico', 'servico_cidade', 'cidade', 'guia'] as const

function fields(fd: FormData) {
  return {
    slug: (str(fd, 'slug') ?? '').toLowerCase().replace(/^\/?((en|fr)\/)?((servicos|guias|services|guides)\/)?/, '').replace(/\/$/, ''),
    kind: str(fd, 'kind') ?? 'servico',
    city: str(fd, 'city') ?? 'Albufeira',
    nav_label: str(fd, 'nav_label') ?? '',
    title: str(fd, 'title') ?? '',
    meta_description: str(fd, 'meta_description') ?? '',
    eyebrow: str(fd, 'eyebrow'),
    h1: str(fd, 'h1') ?? '',
    intro: str(fd, 'intro') ?? '',
    body: str(fd, 'body') ?? '',
    faq: parseFaq(str(fd, 'faq') ?? ''),
    status: str(fd, 'status') === 'publicada' ? 'publicada' : 'rascunho',
    sort: Math.round(num(fd, 'sort') ?? 0),
    topic: str(fd, 'topic')?.toLowerCase() ?? null,
    reviewed_at: str(fd, 'reviewed_at'),
    legal_basis: str(fd, 'legal_basis'),
    review_notes: str(fd, 'review_notes'),
    lang: str(fd, 'lang') ?? 'pt',
    translation_of: str(fd, 'lang') && str(fd, 'lang') !== 'pt' ? str(fd, 'translation_of') : null,
  }
}

function check(f: ReturnType<typeof fields>): string | null {
  if (!SLUG.test(f.slug)) return 'Endereço inválido: use letras minúsculas sem acentos, números e hífenes (ex.: direito-imobiliario ou direito-imobiliario/loule).'
  if (!(KINDS as readonly string[]).includes(f.kind)) return 'Tipo de página inválido.'
  if (!isLang(f.lang)) return 'Língua inválida.'
  if (f.nav_label.length < 2) return 'Indique o nome curto da página (usado nas ligações).'
  if (f.title.length < 10 || f.title.length > 65) return `O título para o Google deve ter entre 10 e 65 caracteres, para não ser cortado nos resultados (tem ${f.title.length}).`
  if (f.meta_description.length < 50 || f.meta_description.length > 160) return `A descrição para o Google deve ter entre 50 e 160 caracteres, para não ser cortada nos resultados (tem ${f.meta_description.length}).`
  if (f.h1.length < 5) return 'Indique o título principal (H1).'
  if (f.intro.length < 20) return 'Escreva a introdução (pelo menos 20 caracteres).'
  if (f.faq.length > 20) return 'Máximo de 20 perguntas frequentes.'
  if (f.topic && !/^[a-z0-9]+(-[a-z0-9]+)*(\/[a-z0-9]+(-[a-z0-9]+)*)?$/.test(f.topic)) return 'Tema inválido: use letras minúsculas sem acentos e hífenes, e opcionalmente um subtema depois de / (ex.: imobiliario ou familia-e-sucessoes/divorcio-e-filhos).'
  if (f.reviewed_at && !/^\d{4}-\d{2}-\d{2}$/.test(f.reviewed_at)) return 'Data de revisão inválida.'
  if ((f.legal_basis?.length ?? 0) > 6000) return 'A base legal tem no máximo 6000 caracteres.'
  if ((f.review_notes?.length ?? 0) > 6000) return 'As notas de revisão têm no máximo 6000 caracteres.'
  return null
}

export async function savePage(_: FormState, fd: FormData): Promise<FormState> {
  const me = await requireMember()
  if (me.role !== 'socio') return { error: 'Só um sócio pode editar as páginas do site.' }
  const id = str(fd, 'id')
  const f = fields(fd)
  // «Aprovar revisão»: grava com a data de hoje; a base legal passa a aparecer no site
  const approve = str(fd, 'intent') === 'aprovar'
  if (approve) f.reviewed_at = new Intl.DateTimeFormat('en-CA', { timeZone: 'Europe/Lisbon' }).format(new Date())
  const problem = check(f)
  if (problem) return { error: problem }
  const db = await createClient()
  if (!id) {
    const { data, error } = await db.from('site_pages').insert(f).select('id').single()
    if (error) return { error: error.code === '23505' ? 'Já existe uma página com este endereço nesta língua, ou esta página já tem uma tradução nesta língua.' : dbError(error) }
    if (f.status === 'publicada') after(() => notifyIndexNow([pageUrl(f)]))
    revalidatePath('/backoffice/site')
    redirect(`/backoffice/site/${data.id}?guardada=1`)
  }
  // Endereço antes da gravação: se mudar ou deixar de estar publicada, os motores também são avisados
  const { data: before } = await db.from('site_pages').select('slug, kind, lang, status').eq('id', id).maybeSingle()
  const { error } = await db.from('site_pages').update(f).eq('id', id)
  if (error) return { error: error.code === '23505' ? 'Já existe uma página com este endereço nesta língua, ou esta página já tem uma tradução nesta língua.' : dbError(error) }
  revalidatePath('/backoffice/site')
  revalidatePath(`/backoffice/site/${id}`)
  const urls = [...(f.status === 'publicada' ? [pageUrl(f)] : []), ...(before?.status === 'publicada' ? [pageUrl(before)] : [])]
  after(() => notifyIndexNow(urls))
  if (approve) return { ok: true, message: f.status === 'publicada'
    ? 'Revisão aprovada. A página mostra «Revisto por Margarida A. Oliveira» e a base legal em até 5 minutos.'
    : 'Revisão aprovada. A base legal e a data de revisão aparecem quando a página for publicada.' }
  return { ok: true, message: f.status === 'publicada'
    ? 'Guardada e publicada. As alterações aparecem no site em até 5 minutos.'
    : 'Rascunho guardado. Só a equipa a vê, na pré-visualização.' }
}

export async function deletePage(fd: FormData) {
  const me = await requireMember()
  if (me.role !== 'socio') return
  const id = str(fd, 'id')
  if (!id) return
  const db = await createClient()
  const { data: before } = await db.from('site_pages').select('slug, kind, lang, status').eq('id', id).maybeSingle()
  const { error } = await db.from('site_pages').delete().eq('id', id)
  if (error) throw new Error(dbError(error))
  if (before?.status === 'publicada') after(() => notifyIndexNow([pageUrl(before)]))
  revalidatePath('/backoffice/site')
  redirect('/backoffice/site?apagada=1')
}

// Cria (ou abre) a versão noutra língua de uma página portuguesa: copia o conteúdo para traduzir, como rascunho
export async function createTranslation(fd: FormData) {
  const me = await requireMember()
  if (me.role !== 'socio') return
  const id = str(fd, 'id'), lang = str(fd, 'lang')
  if (!id || !isLang(lang) || lang === 'pt') return
  const db = await createClient()
  const { data: existing } = await db.from('site_pages').select('id').eq('translation_of', id).eq('lang', lang).maybeSingle()
  if (existing) redirect(`/backoffice/site/${existing.id}`)
  const { data: src } = await db.from('site_pages').select('*').eq('id', id).eq('lang', 'pt').maybeSingle()
  if (!src) return
  const { data, error } = await db.from('site_pages').insert({
    slug: src.slug, kind: src.kind, city: src.city, nav_label: src.nav_label, title: src.title,
    meta_description: src.meta_description, eyebrow: src.eyebrow, h1: src.h1, intro: src.intro, body: src.body,
    faq: src.faq, sort: src.sort, topic: src.topic, status: 'rascunho', lang, translation_of: id,
  }).select('id').single()
  if (error) throw new Error(dbError(error))
  revalidatePath('/backoffice/site')
  redirect(`/backoffice/site/${data.id}?traducao=${encodeURIComponent(LANG_NAME[lang])}`)
}
