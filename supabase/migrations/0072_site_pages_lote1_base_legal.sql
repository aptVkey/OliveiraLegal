-- Lote 1 da revisão jurídica: base legal proposta e pontos a confirmar para 15 guias (PT).
-- Fica «por aprovar» no backoffice; só aparece no site quando um sócio carregar em «Aprovar revisão».
-- Não substitui texto já escrito no backoffice: só preenche páginas sem base legal.

begin;

update public.site_pages set legal_basis = $q$- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 874.º e 875.º: contrato de compra e venda e forma (escritura pública ou documento particular autenticado).
- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 410.º e 442.º: contrato-promessa e sinal.
- [Código do IMT, art. 17.º](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/cimt/Pages/cimt17.aspx): taxas do IMT.
- [Código do Registo Predial](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1984-34544675), arts. 2.º e 5.º: factos sujeitos a registo e efeitos do registo perante terceiros.$q$, review_notes = coalesce(review_notes, $q$- Confirmar que a base legal está correta e completa.$q$)
where lang = 'pt' and slug = 'comprar-casa-em-portugal' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código do IMT, art. 12.º](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/cimt/Pages/cimt12.aspx): o imposto incide sobre o maior valor entre o preço e o valor patrimonial tributário.
- [Código do IMT, art. 17.º](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/cimt/Pages/cimt17.aspx): taxas e escalões; o n.º 10, aditado pelo Decreto-Lei n.º 97/2026, fixa 7,5% para compradores não residentes.
- [Código do IMT, art. 9.º](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/cimt/Pages/cimt9.aspx): isenção na compra da primeira habitação própria e permanente até aos 35 anos (IMT jovem).
- [Código do Imposto do Selo](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/Cod_download/Documents/CIS.pdf), Tabela Geral, verbas 1.1 (0,8% na aquisição) e 17 (crédito e juros).$q$, review_notes = coalesce(review_notes, $q$- Limites de 2026 no continente: isenção até 106 346 € e taxa única de 7,5% acima de 1 150 853 €.
- Casa Pronta: cerca de 375 € sem crédito e cerca de 700 € com crédito e hipoteca.
- Imposto do Selo no crédito: 0,6% nos créditos a mais de cinco anos.
- Não residentes: a taxa de 7,5% vale para escrituras desde maio de 2026 e tem exceções (quem já foi residente fiscal ou passa a sê-lo). Acrescentar esta nuance ao guia?$q$)
where lang = 'pt' and slug = 'custos-de-comprar-casa' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código Civil, art. 410.º](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): regime e forma do contrato-promessa, incluindo o reconhecimento presencial das assinaturas (n.º 3).
- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 440.º a 442.º: sinal; perda pelo comprador que não cumpre e restituição em dobro pelo vendedor.
- [Código Civil, art. 830.º](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): execução específica.$q$, review_notes = coalesce(review_notes, $q$- O guia diz que a lei exige a certificação da licença de utilização no CPCV (art. 410.º, n.º 3). Com o Simplex Urbanístico (Decreto-Lei n.º 10/2024), a licença deixou de ser exigida na escritura, e parte da doutrina defende que a certificação no CPCV caiu tacitamente. Manter a frase, ou acrescentar que a questão está em discussão?
- Sinal habitual entre 10% e 20% do preço.$q$)
where lang = 'pt' and slug = 'cpcv-contrato-promessa-compra-e-venda' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código do Registo Predial](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1984-34544675): certidão permanente e efeitos do registo.
- [Código Civil, art. 1424.º-A](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): declaração das dívidas ao condomínio na venda de uma fração.
- Decreto-Lei n.º 10/2024 (Simplex Urbanístico): deixa de ser exigida a exibição da licença de utilização e da ficha técnica da habitação na escritura.
- Decreto-Lei n.º 101-D/2020: certificado energético obrigatório na venda.$q$, review_notes = coalesce(review_notes, $q$- A lista de documentos inclui a ficha técnica da habitação, que o Simplex deixou de exigir na escritura. Manter como documento útil, explicar a mudança ou retirar?
- Certidão permanente online: cerca de 15 € e válida durante seis meses.$q$)
where lang = 'pt' and slug = 'verificar-antes-de-comprar-casa' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código Civil, art. 2031.º](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): a sucessão abre-se no momento da morte.
- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 2079.º e 2080.º: funções do cabeça de casal e quem as exerce.
- [Código do Imposto do Selo, art. 26.º](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/selo/Pages/selo26.aspx): participação do óbito às Finanças.
- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 2101.º e 2102.º: direito de exigir a partilha e formas de a fazer.$q$, review_notes = coalesce(review_notes, $q$- Prazo da participação: até ao fim do terceiro mês seguinte ao da morte.
- Nomes atuais das prestações da Segurança Social (subsídio por morte, reembolso das despesas de funeral, pensão de sobrevivência).$q$)
where lang = 'pt' and slug = 'o-que-fazer-quando-alguem-morre' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código do Notariado](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1995-34509175), arts. 82.º a 88.º: habilitação notarial, com as declarações do cabeça de casal ou de três pessoas.
- [Código do Registo Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1995-34525275), arts. 210.º-A e seguintes: procedimento simplificado no Balcão das Heranças.$q$, review_notes = coalesce(review_notes, $q$- Numeração do procedimento simplificado no Código do Registo Civil (arts. 210.º-A e seguintes).
- Preço no Balcão das Heranças: a partir de cerca de 150 €.$q$)
where lang = 'pt' and slug = 'habilitacao-de-herdeiros' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código Civil, art. 2133.º](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): classes de sucessíveis e ordem por que são chamados.
- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 2139.º e 2142.º: partilha entre cônjuge e filhos (o cônjuge recebe pelo menos um quarto) e entre cônjuge e pais (dois terços e um terço).
- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 2145.º a 2152.º: irmãos, outros colaterais até ao quarto grau e o Estado.
- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 2039.º e 2042.º: direito de representação dos netos e sobrinhos.
- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 2156.º a 2161.º: legítima e quota disponível.$q$, review_notes = coalesce(review_notes, $q$- O guia só refere o ex-cônjuge depois do divórcio. O art. 2133.º, n.º 3, também afasta o cônjuge separado judicialmente de pessoas e bens. Acrescentar?$q$)
where lang = 'pt' and slug = 'quem-sao-os-herdeiros' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 2101.º e 2102.º: direito de exigir a partilha; partilha por acordo ou por inventário.
- [Código de Processo Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2013-34580575), arts. 1082.º e seguintes: processo de inventário no tribunal.
- Lei n.º 23/2013: inventário no cartório notarial.
- [Código do IMT, art. 2.º, n.º 5, al. c)](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/cimt/Pages/cimt2.aspx): IMT sobre o excesso da quota-parte nos imóveis, em partilhas.$q$, review_notes = coalesce(review_notes, $q$- Heranças indivisas sujeitas ao Adicional ao IMI.$q$)
where lang = 'pt' and slug = 'partilha-de-heranca' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código do Imposto do Selo, art. 1.º](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/selo/Pages/selo1.aspx): incidência sobre as transmissões gratuitas.
- [Código do Imposto do Selo, art. 6.º, al. e)](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/selo/Pages/selo6.aspx): isenção do cônjuge ou unido de facto, dos descendentes e dos ascendentes.
- [Código do Imposto do Selo, art. 13.º](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/selo/Pages/selo13.aspx): os imóveis valem pelo valor patrimonial tributário.
- [Código do Imposto do Selo, art. 26.º](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/selo/Pages/selo26.aspx): participação às Finanças.
- [Código do Imposto do Selo, art. 45.º](https://info.portaldasfinancas.gov.pt/pt/informacao_fiscal/codigos_tributarios/selo/Pages/selo45.aspx): pagamento, incluindo em prestações.
- Tabela Geral do Imposto do Selo, verba 1.2: taxa de 10%.$q$, review_notes = coalesce(review_notes, $q$- Isenção de certos bens de uso pessoal ou doméstico: indicar o artigo ou retirar a frase.$q$)
where lang = 'pt' and slug = 'imposto-do-selo-na-heranca' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código do Trabalho, art. 387.º](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475): apreciação judicial do despedimento e prazo de 60 dias.
- [Código de Processo do Trabalho](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1999-34575575), arts. 98.º-B e seguintes: ação de impugnação iniciada com formulário.
- [Código do Trabalho, art. 337.º](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475): os créditos laborais prescrevem um ano depois do fim do contrato.
- [Código do Trabalho](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475), arts. 349.º e 350.º: revogação do contrato por acordo e direito de a fazer cessar.
- Decreto-Lei n.º 220/2006: proteção no desemprego.$q$, review_notes = coalesce(review_notes, $q$- O guia avisa para não assinar um acordo de revogação sem o ler. Acrescentar que o trabalhador o pode fazer cessar até ao sétimo dia seguinte à assinatura (art. 350.º), salvo se as assinaturas tiverem reconhecimento notarial presencial?
- Prazo de 90 dias para pedir o subsídio de desemprego.$q$)
where lang = 'pt' and slug = 'fui-despedido-o-que-fazer' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código do Trabalho](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475), arts. 381.º e 382.º: fundamentos de ilicitude do despedimento.
- [Código do Trabalho, art. 63.º](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475): proteção de grávidas, puérperas, lactantes e trabalhadores em licença parental (parecer prévio da CITE).
- [Código do Trabalho](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475), arts. 389.º e 390.º: efeitos da ilicitude, reintegração e salários intercalares.
- [Código do Trabalho, art. 391.º](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475): indemnização em substituição da reintegração, de 15 a 45 dias por ano, com mínimo de três meses.
- [Código de Processo do Trabalho](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1999-34575575), arts. 98.º-B e seguintes: ação de impugnação.$q$, review_notes = coalesce(review_notes, $q$- O guia diz que «parte do subsídio terá de ser devolvida» quando há salários intercalares. Pelo art. 390.º, n.º 2, al. c), é o empregador que deduz o subsídio e o entrega à Segurança Social. Ajustar a frase?$q$)
where lang = 'pt' and slug = 'despedimento-ilicito' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código do Trabalho, art. 366.º](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475): compensação no despedimento coletivo (14 dias por ano) e respetivos limites.
- [Código do Trabalho](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475), arts. 372.º e 379.º: extinção do posto de trabalho e inadaptação.
- [Código do Trabalho](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475), arts. 344.º e 345.º: compensação no fim do contrato a termo (24 dias por ano).
- [Código do Trabalho, art. 396.º](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2009-34546475): indemnização na resolução com justa causa pelo trabalhador.
- Lei n.º 13/2023 (Agenda do Trabalho Digno), em vigor desde 1 de maio de 2023, e regimes transitórios das Leis n.º 23/2012 e n.º 69/2013.$q$, review_notes = coalesce(review_notes, $q$- Regras transitórias para contratos anteriores a novembro de 2012.
- Limites da compensação: retribuição considerada até 20 salários mínimos e total até 12 retribuições ou 240 salários mínimos (art. 366.º, n.º 2).$q$)
where lang = 'pt' and slug = 'indemnizacao-por-despedimento' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 1773.º e 1775.º: modalidades de divórcio e divórcio por mútuo consentimento.
- [Código Civil, art. 1781.º](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): fundamentos do divórcio sem consentimento, incluindo a separação de facto por um ano consecutivo.
- [Código Civil, art. 1793.º](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): casa de morada de família.
- [Código Civil, art. 2016.º](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): alimentos entre ex-cônjuges.
- [Código do Registo Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1995-34525275), arts. 271.º a 274.º: processo de divórcio na conservatória.$q$, review_notes = coalesce(review_notes, $q$- Custo do divórcio na conservatória: 280 €.$q$)
where lang = 'pt' and slug = 'divorcio-em-portugal' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código Civil, art. 1906.º](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): exercício das responsabilidades parentais após a separação, questões de particular importância e residência alternada.
- [Código Civil, art. 1906.º-A](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): exceção ao exercício conjunto em casos de violência doméstica.
- [Código Civil, art. 1912.º](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): pais não casados.
- [Regime Geral do Processo Tutelar Cível](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2015-70215261) (Lei n.º 141/2015): audição da criança, regulação, incumprimento e alteração.
- [Código do Registo Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1995-34525275): acordo de regulação na conservatória para pais não casados ou separados de facto (Lei n.º 5/2017).$q$, review_notes = coalesce(review_notes, $q$- Juízo competente para quem vive em Albufeira: Juízo de Família e Menores de Portimão.
- Audição da criança «em regra a partir dos 12 anos»: confirmar o artigo do Regime Geral do Processo Tutelar Cível.$q$)
where lang = 'pt' and slug = 'regulacao-responsabilidades-parentais' and kind = 'guia' and legal_basis is null;

update public.site_pages set legal_basis = $q$- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 2003.º e 2004.º: noção de alimentos e medida (necessidades de quem recebe e possibilidades de quem paga).
- [Código Civil](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075), arts. 1880.º e 1905.º: alimentos a filhos maiores, até aos 25 anos, enquanto completam a formação.
- [Código Civil, art. 2012.º](https://diariodarepublica.pt/dr/legislacao-consolidada/decreto-lei/1966-34509075): alteração dos alimentos fixados.
- [Regime Geral do Processo Tutelar Cível](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2015-70215261), art. 48.º: desconto direto no salário quando a pensão não é paga.
- Lei n.º 75/98: Fundo de Garantia dos Alimentos Devidos a Menores.$q$, review_notes = coalesce(review_notes, $q$- Na residência alternada, «cada um suporta as despesas do seu tempo»: confirmar se reflete a prática dos tribunais de Portimão.$q$)
where lang = 'pt' and slug = 'pensao-de-alimentos' and kind = 'guia' and legal_basis is null;

commit;

-- Verificação: deve mostrar as 15 páginas com base legal por aprovar
select slug, reviewed_at, char_length(legal_basis) as base_legal, char_length(review_notes) as notas
from public.site_pages where lang = 'pt' and legal_basis is not null order by slug;
