-- Direito Imobiliário: retira a linha «Licenciamento e regularização» da secção «Como podemos ajudar»
-- (PT, EN e FR). Só altera páginas onde a linha ainda existe; pode correr mais de uma vez.
update public.site_pages
set body = replace(body, l.line || E'\n', '')
from (values
  ('pt', 'direito-imobiliario', $l$- **Licenciamento e regularização**: licença de utilização, obras e questões urbanísticas junto da Câmara Municipal.$l$),
  ('en', 'real-estate-law',     $l$- **Licensing and regularisation**: habitation licence, building works and planning matters with the Town Council.$l$),
  ('fr', 'droit-immobilier',    $l$- **Permis et régularisation** : permis d’habiter, travaux et questions d’urbanisme auprès de la mairie.$l$)
) as l(lang, slug, line)
where site_pages.lang = l.lang and site_pages.slug = l.slug and position(l.line || E'\n' in site_pages.body) > 0;

-- Confirmação: a coluna ainda_tem_a_linha deve ser false nas três línguas
select p.lang, p.slug, position(l.line in p.body) > 0 as ainda_tem_a_linha
from public.site_pages p
join (values
  ('pt', 'direito-imobiliario', $l$**Licenciamento e regularização**$l$),
  ('en', 'real-estate-law',     $l$**Licensing and regularisation**$l$),
  ('fr', 'droit-immobilier',    $l$**Permis et régularisation**$l$)
) as l(lang, slug, line) on p.lang = l.lang and p.slug = l.slug
order by p.lang;
