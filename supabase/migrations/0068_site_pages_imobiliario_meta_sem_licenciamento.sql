-- Direito Imobiliário (PT): a descrição para os motores de pesquisa deixa de mencionar licenciamento.
-- Só altera se a descrição ainda for a original; EN e FR já não o mencionavam.
update public.site_pages
set meta_description = $m$Compra, venda, arrendamento e alojamento local em Albufeira e no Algarve. Acompanhamento jurídico do contrato-promessa à escritura.$m$
where lang = 'pt' and slug = 'direito-imobiliario'
  and meta_description = $m$Compra e venda, arrendamento, licenciamento e alojamento local em Albufeira e no Algarve. Acompanhamento jurídico do contrato-promessa à escritura.$m$;

-- Confirmação: deve mostrar a descrição nova
select slug, meta_description from public.site_pages where lang = 'pt' and slug = 'direito-imobiliario';
