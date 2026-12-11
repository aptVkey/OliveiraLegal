-- Estratégia «Advogado + cidade» e «real estate lawyer» (11/12/2026)
-- 1) Página de Direito Imobiliário em inglês: título principal e secção para «real estate lawyer» (a página está publicada;
--    só muda se ainda tiver o título antigo). Os dois guias que hoje aparecem no Google para «real estate lawyer» passam a ligar a ela.
-- 2) Cinco localidades novas em rascunho, em PT, EN e FR: Albufeira («escritório de advogados em Albufeira»), Lagos, Tavira,
--    São Brás de Alportel e Vila Real de Santo António. Cada uma com conteúdo próprio e «Pontos a confirmar» na revisão jurídica.
--    Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera páginas que já existam.

-- 1) Real estate lawyer
update public.site_pages set
  h1 = $c$Real estate lawyer in Albufeira and the Algarve$c$,
  meta_description = $c$English-speaking real estate lawyer in Albufeira and the Algarve: property checks, CPCV, the deed and support for buyers who live abroad.$c$,
  intro = $c$Buying, selling or renting out a property in Portugal is one of the decisions with the greatest impact on your assets. As your real estate lawyer, we check the property, negotiate the contracts and see the deal through to the deed, for individuals, investors and companies, whether you live in the Algarve or abroad.$c$,
  body = $c$## What a real estate lawyer does in Portugal
Buying property in Portugal involves the land registry, the tax office, the Town Council and a notary or lawyer to formalise the deed. A real estate lawyer acts only for you, at every stage:
- **Before you commit**: checks the land registry, the property tax record, the habitation licence and any debts, so that problems come to light before you pay a deposit.
- **The promissory contract (CPCV)**: drafts or reviews the clauses on the deposit, deadlines, conditions and penalties.
- **Taxes and costs**: explains IMT, stamp duty and the other costs, and the exemptions that may apply. See [costs of buying property](/en/guides/costs-of-buying-property-in-portugal).
- **The deed**: prepares the documents, handles the authenticated private document or attends the notary, and registers the property in your name.
- **After completion**: registration, condominium matters and, where relevant, short-term rental rules.

## Buyers who live abroad
We obtain your Portuguese tax number (NIF), act under a power of attorney so that you do not have to travel, liaise with the bank, the estate agent and the notary, and keep you informed in English at every step. See [buying property in Portugal as a foreigner](/en/guides/buying-property-in-portugal-as-a-foreigner).

$c$ || body,
  faq = coalesce(faq, '[]'::jsonb) || $c$[{"q": "Do I need a real estate lawyer to buy property in Portugal?", "a": "It is not compulsory, but it is strongly recommended, especially if you live abroad or do not speak Portuguese. The estate agent is usually paid a commission on the sale and the notary does not advise either party; a lawyer acts only for you. See [do I need a lawyer?](/en/guides/do-i-need-a-lawyer-to-buy-property-in-portugal)."}, {"q": "How much does a real estate lawyer cost in Portugal?", "a": "It depends on the work involved and on the value and complexity of the deal. You receive a written fee proposal before anything starts, so you know the cost in advance. See [lawyer fees when buying property](/en/guides/lawyer-fees-buying-property-portugal)."}, {"q": "Do you work in English?", "a": "Yes. Consultations, emails and documents can be handled in English, and we explain every Portuguese document before you sign it."}]$c$::jsonb
where lang = 'en' and slug = 'real-estate-law' and h1 = 'Real Estate Law in Albufeira'
  and strpos(body, '## What a real estate lawyer does in Portugal') = 0;

update public.site_pages set body = body || E'\n\n' || $c$If you are buying in the Algarve, see how we work as your [real estate lawyer in Albufeira and the Algarve](/en/services/real-estate-law).$c$
where lang = 'en' and slug in ('lawyer-or-solicitador-buying-property-portugal', 'do-i-need-a-lawyer-to-buy-property-in-portugal')
  and strpos(body, '](/en/services/real-estate-law)') = 0;

-- 2) Localidades em português (rascunho)
insert into public.site_pages (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, review_notes, status, sort)
select v.* from (values
  ($c$albufeira$c$, 'pt', 'cidade', null::text, $c$Albufeira$c$, $c$Advogados em Albufeira$c$, $c$Escritório de Advogados em Albufeira | Margarida A. Oliveira$c$, $c$Escritório de advogados no centro de Albufeira: imobiliário, heranças, família, trabalho, empresas e alojamento local. Presencial ou por videochamada.$c$, $c$Advogados · Albufeira, Algarve$c$, $c$Escritório de advogados em Albufeira$c$, $c$O escritório fica no centro de Albufeira, na Rua Pedro Álvares Cabral, e acompanha particulares e empresas de todo o concelho: Albufeira e Olhos de Água, Guia, Paderne e Ferreiras. Imobiliário, heranças, família, trabalho e empresas são os assuntos mais comuns. Atendemos presencialmente, com marcação, ou por videochamada, em português, inglês e francês.$c$, $c$## Como podemos ajudar
- **Imobiliário**: compra e venda de casas e apartamentos, verificação prévia, contrato-promessa e escritura, também para quem vive no estrangeiro. Veja [Direito Imobiliário](/servicos/direito-imobiliario).
- **Alojamento local e arrendamento**: regras do alojamento local, condomínio, contratos de arrendamento e rendas em atraso. Veja [alojamento local em Albufeira](/guias/alojamento-local-albufeira).
- **Heranças e família**: habilitação de herdeiros, partilhas, testamentos, divórcio e responsabilidades parentais. Veja [Família e Sucessões](/servicos/familia-e-sucessoes).
- **Trabalho**: contratos sazonais na hotelaria e na restauração, horas extraordinárias, despedimentos e acidentes de trabalho. Veja [Direito do Trabalho](/servicos/direito-do-trabalho).
- **Empresas e comércio**: constituição de sociedades, trespasses, contratos e cobrança de dívidas. Veja [Comercial e Societário](/servicos/comercial-e-societario).
- **Litígios e processos-crime**: ações em tribunal, defesa de arguidos e queixas-crime. Veja [Contencioso e Arbitragem](/servicos/contencioso-e-arbitragem) e [Penal e Penitenciário](/servicos/penal-e-penitenciario).

## Situações frequentes em Albufeira
- **Apartamentos para alojamento local**: compra de frações para arrendar a turistas, regras do condomínio e registo da atividade.
- **Fim da época alta**: contratos a termo que terminam, férias e horas por pagar (veja [trabalho sazonal no Algarve](/guias/trabalho-sazonal-algarve)).
- **Compradores que vivem no estrangeiro**: NIF, procuração e impostos de não residentes (veja [comprar casa sendo estrangeiro](/guias/comprar-casa-em-portugal-estrangeiro)).
- **Casas de família por partilhar**: imóveis ainda em nome de pais ou avós, que é preciso partilhar antes de vender (veja [habilitação de herdeiros](/guias/habilitacao-de-herdeiros)).
- **Restaurantes, bares e lojas**: trespasse, arrendamento comercial e contratos com fornecedores (veja [trespasse de estabelecimento](/guias/trespasse-de-estabelecimento)).

## Tribunais e serviços do concelho
Em Albufeira funcionam os juízos locais cível e criminal da Comarca de Faro, o Serviço de Finanças, as conservatórias do registo e a Câmara Municipal. Os processos de família e menores e de trabalho de quem vive no concelho correm nos juízos especializados de Portimão. Conhecemos estes serviços e tratamos dos procedimentos por si.

## O escritório
Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I, 8200-169 Albufeira. As consultas são com marcação, de segunda a sexta, das 9h00 às 18h00, presenciais ou por videochamada. A advogada acompanha pessoalmente cada assunto, do primeiro contacto à conclusão. Antes de começar, recebe uma proposta de honorários clara, por escrito.$c$, $c$[{"q": "Onde fica o escritório?", "a": "No centro de Albufeira, na Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. As consultas são com marcação e também podem ser feitas por videochamada."}, {"q": "Atendem em inglês e em francês?", "a": "Sim. As consultas, a correspondência e a explicação dos documentos podem ser feitas em português, inglês ou francês."}, {"q": "Quanto custa uma consulta?", "a": "O valor é indicado no momento da marcação, consoante o formato escolhido. Para acompanhamento continuado, recebe uma proposta de honorários por escrito antes de começar."}]$c$::jsonb, $c$- Confirmar que os processos de família e menores e de trabalho de quem vive em Albufeira correm em Portimão (é o que diz a página de Portimão).
- Confirmar a frase sobre o registo do alojamento local (Balcão do Empreendedor, comunicado à Câmara Municipal).
- Atendimento em francês: confirmar antes de publicar (também nas versões EN e FR).
- Estratégia: esta página trabalha «escritório de advogados em Albufeira»; a página inicial continua a trabalhar «advogada em Albufeira».$c$, 'rascunho', 0),
  ($c$lagos$c$, 'pt', 'cidade', null::text, $c$Lagos$c$, $c$Advogados em Lagos$c$, $c$Advogados em Lagos · Praia da Luz, Odiáxere e Bensafrim$c$, $c$Advogados para quem vive ou tem casa no concelho de Lagos: compra de casa, residentes estrangeiros, alojamento local, heranças, família e trabalho.$c$, $c$Advogados · Lagos, Algarve$c$, $c$Advogados para quem vive ou tem casa no concelho de Lagos$c$, $c$Acompanhamos clientes do concelho de Lagos, da cidade à Praia da Luz, Odiáxere, Bensafrim e Barão de São João, a partir do nosso escritório de advogados em Albufeira. Lagos tem uma comunidade numerosa de residentes estrangeiros e muitas casas de férias, por isso a compra de imóveis, o alojamento local e as heranças com ligações a outros países são assuntos frequentes. Atendemos presencialmente ou por videochamada, em português, inglês e francês.$c$, $c$## Como podemos ajudar
- **Compra e venda de casa**: verificação do imóvel, contrato-promessa e escritura, também para quem vive fora de Portugal. Veja [Direito Imobiliário](/servicos/direito-imobiliario).
- **Residentes estrangeiros**: NIF, procurações, testamentos e heranças com bens em Portugal e noutro país. Veja [herança de estrangeiros em Portugal](/guias/heranca-de-estrangeiros-em-portugal).
- **Alojamento local e arrendamento**: regras do alojamento local, condomínio e contratos de arrendamento.
- **Família**: divórcio, responsabilidades parentais e pensão de alimentos. Veja [Família e Sucessões](/servicos/familia-e-sucessoes).
- **Trabalho**: hotelaria, restauração e atividades ligadas ao mar, contratos sazonais e despedimentos. Veja [Direito do Trabalho](/servicos/direito-do-trabalho).

## Situações frequentes em Lagos
- **Moradias e quintas fora da cidade**: antes de comprar, convém confirmar a licença de utilização, os limites do terreno e eventuais construções sem licença (veja [obras sem licença](/guias/obras-sem-licenca)).
- **Casas de férias de proprietários estrangeiros** que passam por herança: habilitação de herdeiros, partilha e lei aplicável à sucessão.
- **Apartamentos em alojamento local** e decisões do condomínio sobre o uso das frações (veja [problemas com o condomínio](/guias/problemas-condominio)).
- **Vender a casa e mudar de país**: impostos, procurações e documentos a preparar com antecedência.

## Tribunais e serviços
Os processos de quem vive em Lagos correm nos juízos da Comarca de Faro: os assuntos de competência local em Lagos e os de família e menores e de trabalho nos juízos especializados de Portimão. O concelho tem Serviço de Finanças, conservatória e Câmara Municipal próprios.

## Como trabalhamos à distância
O escritório fica no centro de Albufeira, na Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. A primeira consulta pode ser presencial, com marcação, ou por videochamada. Documentos, procurações e assinaturas tratam-se em grande parte sem deslocações, e acompanhamos o cliente nos tribunais e serviços sempre que o processo o exige. Antes de começar, recebe uma proposta de honorários clara.$c$, $c$[{"q": "Têm escritório em Lagos?", "a": "Não. O escritório fica em Albufeira. Acompanhamos clientes de Lagos presencialmente em Albufeira ou por videochamada e, quando o processo o exige, nos tribunais e serviços da região."}, {"q": "Sou estrangeiro e tenho casa em Lagos. Devo fazer testamento em Portugal?", "a": "Convém ponderar. Pode escolher a lei da sua nacionalidade para regular a sucessão, e um testamento feito em Portugal facilita a vida aos herdeiros quanto aos bens aqui situados. Veja [testamento para estrangeiros](/guias/testamento-para-estrangeiros-em-portugal)."}]$c$::jsonb, $c$- Confirmar a repartição dos tribunais: juízo local em Lagos e família e menores e trabalho em Portimão (a página de Portimão já diz que o juízo de família de Portimão serve Lagos).
- Resposta sobre testamento de estrangeiros: escolha da lei da nacionalidade (Regulamento (UE) n.º 650/2012).$c$, 'rascunho', 11),
  ($c$tavira$c$, 'pt', 'cidade', null::text, $c$Tavira$c$, $c$Advogados em Tavira$c$, $c$Advogados em Tavira · Cabanas, Santa Luzia e Conceição$c$, $c$Advogados para quem vive no concelho de Tavira: casas antigas, quintas e terrenos, heranças, residentes estrangeiros, família e trabalho. Presencial ou online.$c$, $c$Advogados · Tavira, Algarve$c$, $c$Advogados para quem vive ou tem casa no concelho de Tavira$c$, $c$Acompanhamos clientes do concelho de Tavira, da cidade a Cabanas, Santa Luzia, Conceição e à serra, a partir do nosso escritório de advogados em Albufeira. O centro histórico, as quintas do barrocal e uma comunidade numerosa de residentes estrangeiros fazem do imobiliário e das heranças os assuntos mais comuns. Atendemos presencialmente ou por videochamada.$c$, $c$## Como podemos ajudar
- **Casas antigas e centro histórico**: compra de imóveis a recuperar, licenças de obras e de utilização. Veja [Direito Imobiliário](/servicos/direito-imobiliario).
- **Quintas e terrenos rústicos**: registo, áreas e limites, servidões e o que o plano diretor municipal permite construir. Veja [comprar terreno rústico](/guias/comprar-terreno-rustico).
- **Heranças e partilhas**: casas e terrenos de família com vários herdeiros. Veja [Família e Sucessões](/servicos/familia-e-sucessoes).
- **Residentes estrangeiros**: compra de casa, NIF, testamento e heranças com bens noutro país.
- **Família e trabalho**: divórcio, responsabilidades parentais, contratos e despedimentos. Veja [Direito do Trabalho](/servicos/direito-do-trabalho).

## Situações frequentes em Tavira
- **Obras no centro histórico**: junto a monumentos e imóveis classificados, as obras podem precisar de parecer da entidade responsável pelo património cultural. Convém confirmar antes de comprar.
- **Terrenos com registo desatualizado**: áreas ou limites que não coincidem entre o registo predial, as Finanças e a realidade.
- **Heranças por partilhar há anos**: casas e terrenos que continuam em nome de pais ou avós (veja [partilha de herança](/guias/partilha-de-heranca)).
- **Caminhos e passagens entre quintas vizinhas** (veja [servidão de passagem](/guias/servidao-de-passagem)).

## Tribunais e serviços
Os processos de quem vive em Tavira correm nos juízos da Comarca de Faro: os assuntos de competência local em Tavira e as matérias especializadas, como família e menores e trabalho, em Faro. O concelho tem Serviço de Finanças, conservatória e Câmara Municipal próprios.

## Como trabalhamos à distância
O escritório fica no centro de Albufeira, na Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. A primeira consulta pode ser presencial, com marcação, ou por videochamada. Documentos, procurações e assinaturas tratam-se em grande parte sem deslocações, e acompanhamos o cliente nos tribunais e serviços sempre que o processo o exige. Antes de começar, recebe uma proposta de honorários clara.$c$, $c$[{"q": "Têm escritório em Tavira?", "a": "Não. O escritório fica em Albufeira. Acompanhamos clientes de Tavira presencialmente em Albufeira ou por videochamada e, quando o processo o exige, nos tribunais e serviços da região."}, {"q": "Quero comprar uma quinta perto de Tavira. O que devo verificar?", "a": "O registo predial e a matriz, as licenças das construções existentes, os limites do terreno, os acessos e o que o plano diretor municipal permite naquele local. Convém fazer esta verificação antes do contrato-promessa."}]$c$::jsonb, $c$- Confirmar a repartição dos tribunais para Tavira: juízo local em Tavira e família e menores e trabalho em Faro.
- Confirmar a frase sobre obras em zonas de proteção de imóveis classificados (parecer da entidade do património cultural).$c$, 'rascunho', 14),
  ($c$sao-bras-de-alportel$c$, 'pt', 'cidade', null::text, $c$São Brás de Alportel$c$, $c$Advogados em São Brás de Alportel$c$, $c$Advogados em São Brás de Alportel · Escritório de Advogados$c$, $c$Advogados para quem vive em São Brás de Alportel: moradias e terrenos, vizinhos, heranças, residentes estrangeiros, família e trabalho. Presencial ou online.$c$, $c$Advogados · São Brás de Alportel, Algarve$c$, $c$Advogados para quem vive em São Brás de Alportel$c$, $c$Acompanhamos clientes de São Brás de Alportel a partir do nosso escritório de advogados em Albufeira. Concelho tranquilo do barrocal, entre Faro e Loulé, é escolhido por muitas famílias e residentes estrangeiros que procuram moradias com terreno. A compra de casa, as heranças e as questões de vizinhança são os assuntos mais frequentes. Atendemos presencialmente ou por videochamada.$c$, $c$## Como podemos ajudar
- **Moradias com terreno**: verificação do registo, das licenças e dos limites antes do contrato-promessa. Veja [Direito Imobiliário](/servicos/direito-imobiliario).
- **Anexos, piscinas e ampliações**: legalização de construções e licença de utilização. Veja [licença de utilização](/guias/licenca-de-utilizacao).
- **Vizinhos**: muros, árvores, águas, caminhos e ruído. Veja [problemas com vizinhos](/guias/problemas-com-vizinhos).
- **Heranças e partilhas**: casas e terrenos de família com vários herdeiros. Veja [Família e Sucessões](/servicos/familia-e-sucessoes).
- **Família e trabalho**: divórcio, responsabilidades parentais, contratos e despedimentos. Veja [Direito do Trabalho](/servicos/direito-do-trabalho).

## Situações frequentes em São Brás de Alportel
- **Comprar uma moradia antiga com anexos** construídos ao longo dos anos sem licença, o que pode dificultar o crédito e a venda futura (veja [obras sem licença](/guias/obras-sem-licenca)).
- **Terrenos que se usam há décadas** sem registo em nome de quem os ocupa (veja [usucapião](/guias/usucapiao)).
- **Residentes estrangeiros** que querem organizar a sucessão e os bens que têm em Portugal.
- **Desentendimentos entre vizinhos** sobre extremas, passagens e árvores junto aos limites do terreno.

## Tribunais e serviços
O concelho tem Serviço de Finanças, conservatória e Câmara Municipal próprios. Os processos judiciais correm nos juízos da Comarca de Faro, em regra em Faro.

## Como trabalhamos à distância
O escritório fica no centro de Albufeira, na Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. A primeira consulta pode ser presencial, com marcação, ou por videochamada. Documentos, procurações e assinaturas tratam-se em grande parte sem deslocações, e acompanhamos o cliente nos tribunais e serviços sempre que o processo o exige. Antes de começar, recebe uma proposta de honorários clara.$c$, $c$[{"q": "Têm escritório em São Brás de Alportel?", "a": "Não. O escritório fica em Albufeira. Acompanhamos clientes de São Brás de Alportel presencialmente em Albufeira ou por videochamada e, quando o processo o exige, nos tribunais e serviços da região."}, {"q": "A casa que quero comprar tem um anexo sem licença. Posso avançar?", "a": "Depende. Uma construção sem licença pode impedir o crédito, obrigar a legalizar ou a demolir e criar problemas na venda futura. Convém confirmar na Câmara Municipal se é possível legalizar e acertar no contrato-promessa quem trata disso e quem paga."}]$c$::jsonb, $c$- Confirmar que os processos de quem vive em São Brás de Alportel correm, em regra, nos juízos de Faro (o concelho não tem juízo próprio).$c$, 'rascunho', 13),
  ($c$vila-real-de-santo-antonio$c$, 'pt', 'cidade', null::text, $c$Vila Real de Santo António$c$, $c$Advogados em Vila Real de Santo António$c$, $c$Advogados em Vila Real de Santo António · Monte Gordo$c$, $c$Advogados para quem vive em Vila Real de Santo António e Monte Gordo: imobiliário, alojamento local, vida entre Portugal e Espanha, família e trabalho.$c$, $c$Advogados · Vila Real de Santo António, Algarve$c$, $c$Advogados para quem vive em Vila Real de Santo António e Monte Gordo$c$, $c$Acompanhamos clientes de Vila Real de Santo António, Monte Gordo e Vila Nova de Cacela a partir do nosso escritório de advogados em Albufeira. Junto à fronteira com Espanha, o concelho tem muitas pessoas que vivem ou trabalham entre os dois países, apartamentos de férias e uma forte atividade turística. Atendemos presencialmente ou por videochamada.$c$, $c$## Como podemos ajudar
- **Imobiliário**: compra e venda de apartamentos e moradias, verificação prévia e escritura. Veja [Direito Imobiliário](/servicos/direito-imobiliario).
- **Alojamento local e condomínio**: apartamentos de férias em Monte Gordo, regras do condomínio e contratos. Veja [problemas com o condomínio](/guias/problemas-condominio).
- **Vida entre Portugal e Espanha**: contratos de trabalho, heranças e partilhas com bens nos dois países. Veja [herança de estrangeiros em Portugal](/guias/heranca-de-estrangeiros-em-portugal).
- **Família**: divórcio, responsabilidades parentais e pensão de alimentos. Veja [Família e Sucessões](/servicos/familia-e-sucessoes).
- **Trabalho**: hotelaria, restauração e comércio, contratos sazonais e despedimentos. Veja [Direito do Trabalho](/servicos/direito-do-trabalho).

## Situações frequentes em Vila Real de Santo António
- **Apartamentos de férias em Monte Gordo**: alojamento local, obras e quotas do condomínio.
- **Compradores que vivem do outro lado da fronteira**: NIF, procuração e impostos de não residentes (veja [IMT para não residentes](/guias/imt-nao-residentes)).
- **Heranças com bens em Portugal e em Espanha**: que lei se aplica à sucessão e onde se trata cada parte.
- **Contratos sazonais no turismo** que terminam no fim do verão (veja [contrato a termo](/guias/contrato-a-termo)).

## Tribunais e serviços
Os processos de quem vive em Vila Real de Santo António correm nos juízos da Comarca de Faro: os assuntos de competência local em Vila Real de Santo António e as matérias especializadas, como família e menores e trabalho, em Faro. O concelho tem Serviço de Finanças, conservatória e Câmara Municipal próprios.

## Como trabalhamos à distância
O escritório fica no centro de Albufeira, na Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. A primeira consulta pode ser presencial, com marcação, ou por videochamada. Documentos, procurações e assinaturas tratam-se em grande parte sem deslocações, e acompanhamos o cliente nos tribunais e serviços sempre que o processo o exige. Antes de começar, recebe uma proposta de honorários clara.$c$, $c$[{"q": "Têm escritório em Vila Real de Santo António?", "a": "Não. O escritório fica em Albufeira. Acompanhamos clientes de Vila Real de Santo António presencialmente em Albufeira ou por videochamada e, quando o processo o exige, nos tribunais e serviços da região."}, {"q": "Herdei uma casa em Monte Gordo e outros bens em Espanha. Por onde começo?", "a": "Pela habilitação de herdeiros e pela identificação da lei que regula a sucessão, que em regra é a da última residência habitual de quem morreu. A partir daí, organiza-se a parte portuguesa da herança: Finanças, registo e partilha."}]$c$::jsonb, $c$- Confirmar a repartição dos tribunais: juízo local em Vila Real de Santo António e família e menores e trabalho em Faro.
- Situações transfronteiriças: o texto fica pela identificação do problema (lei aplicável, heranças com bens nos dois países); confirmar que não promete mais do que o escritório faz.$c$, 'rascunho', 15)
) as v (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, review_notes, status, sort)
where not exists (select 1 from public.site_pages x where x.lang = 'pt' and x.slug = v.slug);

-- 3) Traduções EN e FR (rascunho), ligadas à página portuguesa
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($c$albufeira$c$, 'en', $c$albufeira$c$, $c$Lawyer in Albufeira$c$, $c$Lawyer in Albufeira, Algarve · English-speaking Law Firm$c$, $c$English-speaking law firm in the centre of Albufeira: property, inheritance, family, employment, companies and short-term rentals. In person or by video call.$c$, $c$Lawyers · Albufeira, Algarve$c$, $c$An English-speaking law firm in Albufeira$c$, $c$The office is in the centre of Albufeira, on Rua Pedro Álvares Cabral, and advises individuals and companies across the whole municipality: Albufeira and Olhos de Água, Guia, Paderne and Ferreiras. Property, inheritance, family, employment and business matters are the most common. We work in English, French and Portuguese, in person by appointment or by video call.$c$, $c$## How we can help
- **Property**: buying and selling houses and apartments, prior checks, the promissory contract and the deed, including for buyers who live abroad. See [Real Estate Law](/en/services/real-estate-law).
- **Short-term rentals and leases**: short-term rental rules, condominiums, lease agreements and rent arrears. See [short-term rentals in Albufeira](/en/guides/short-term-rental-albufeira).
- **Inheritance and family**: declaration of heirs, division of estates, wills, divorce and parental responsibilities. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Employment**: seasonal contracts in hotels and restaurants, overtime, dismissals and workplace accidents. See [Employment Law](/en/services/employment-law).
- **Companies and trade**: setting up companies, buying a business, contracts and debt recovery. See [Corporate and Commercial Law](/en/services/corporate-and-commercial-law).
- **Disputes and criminal cases**: court claims, defending suspects and criminal complaints. See [Litigation and Arbitration](/en/services/litigation-and-arbitration) and [Criminal Law](/en/services/criminal-law).

## Common situations in Albufeira
- **Apartments for short-term rental**: buying units to let to tourists, condominium rules and registering the activity.
- **End of the high season**: fixed-term contracts coming to an end, unpaid holidays and overtime (see [seasonal work in the Algarve](/en/guides/seasonal-work-algarve)).
- **Buyers who live abroad**: tax number (NIF), power of attorney and taxes for non-residents (see [buying property in Portugal as a foreigner](/en/guides/buying-property-in-portugal-as-a-foreigner)).
- **Family homes not yet divided**: properties still in the name of parents or grandparents, which must be divided before they can be sold (see [declaration of heirs](/en/guides/declaration-of-heirs-portugal)).
- **Restaurants, bars and shops**: buying a business, commercial leases and supplier contracts (see [buying a restaurant or shop](/en/guides/buying-a-restaurant-or-shop-in-portugal)).

## Courts and public offices
Albufeira has local civil and criminal courts of the Faro judicial district, a Tax Office, registry offices and the Town Council. Family and employment cases for people who live in the municipality are heard by the specialised courts in Portimão. We know these offices well and handle the procedures for you.

## The office
Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I, 8200-169 Albufeira. Consultations are by appointment, Monday to Friday, 9am to 6pm, in person or by video call. The lawyer personally handles each matter, from the first contact to the end. Before any work starts, you receive a clear written fee proposal.$c$, $c$[{"q": "Where is the office?", "a": "In the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. Consultations are by appointment and can also take place by video call."}, {"q": "Do you speak English?", "a": "Yes. Consultations, emails and the explanation of Portuguese documents can be in English, French or Portuguese."}, {"q": "How much does a consultation cost?", "a": "The fee is shown when you book, depending on the format. For ongoing work, you receive a written fee proposal before anything starts."}]$c$::jsonb),
  ($c$albufeira$c$, 'fr', $c$albufeira$c$, $c$Avocate à Albufeira$c$, $c$Avocate à Albufeira, Algarve · Cabinet d’avocat$c$, $c$Cabinet d’avocat dans le centre d’Albufeira : immobilier, successions, famille, travail, sociétés et location de courte durée. Au cabinet ou en visioconférence.$c$, $c$Avocats · Albufeira, Algarve$c$, $c$Un cabinet d’avocat à Albufeira$c$, $c$Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, et accompagne particuliers et entreprises de toute la commune : Albufeira et Olhos de Água, Guia, Paderne et Ferreiras. Immobilier, successions, famille, travail et sociétés sont les dossiers les plus courants. Nous recevons en français, en anglais et en portugais, au cabinet sur rendez-vous ou par visioconférence.$c$, $c$## Comment nous pouvons vous aider
- **Immobilier** : achat et vente de maisons et d’appartements, vérifications préalables, compromis de vente et acte, y compris pour ceux qui vivent à l’étranger. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Location de courte durée et baux** : règles de la location de courte durée, copropriété, baux et loyers impayés. Voir [location de courte durée à Albufeira](/fr/guides/location-courte-duree-albufeira).
- **Successions et famille** : habilitation d’héritiers, partages, testaments, divorce et autorité parentale. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Travail** : contrats saisonniers dans l’hôtellerie et la restauration, heures supplémentaires, licenciements et accidents du travail. Voir [droit du travail](/fr/services/droit-du-travail).
- **Sociétés et commerce** : création de sociétés, reprise de fonds de commerce, contrats et recouvrement de créances. Voir [droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).
- **Litiges et affaires pénales** : actions en justice, défense des personnes mises en cause et plaintes. Voir [contentieux et arbitrage](/fr/services/contentieux-et-arbitrage) et [droit pénal](/fr/services/droit-penal).

## Situations fréquentes à Albufeira
- **Appartements en location de courte durée** : achat de lots à louer aux touristes, règles de la copropriété et enregistrement de l’activité.
- **Fin de la haute saison** : contrats à durée déterminée qui prennent fin, congés et heures non payés (voir [travail saisonnier en Algarve](/fr/guides/travail-saisonnier-en-algarve)).
- **Acheteurs qui vivent à l’étranger** : NIF, procuration et impôts des non-résidents (voir [acheter au Portugal en tant qu’étranger](/fr/guides/acheter-au-portugal-en-tant-qu-etranger)).
- **Maisons de famille non partagées** : biens encore au nom des parents ou des grands-parents, à partager avant de pouvoir vendre (voir [habilitation d’héritiers](/fr/guides/habilitation-d-heritiers-au-portugal)).
- **Restaurants, bars et commerces** : reprise de fonds de commerce, bail commercial et contrats fournisseurs (voir [reprise de fonds de commerce](/fr/guides/reprise-de-fonds-de-commerce-au-portugal)).

## Tribunaux et administrations
Albufeira compte des tribunaux locaux civil et pénal du ressort de Faro, un service des impôts, des conservatoires et la mairie. Les affaires de famille et de travail des habitants de la commune relèvent des tribunaux spécialisés de Portimão. Nous connaissons bien ces services et nous occupons des démarches pour vous.

## Le cabinet
Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I, 8200-169 Albufeira. Consultations sur rendez-vous, du lundi au vendredi, de 9h00 à 18h00, au cabinet ou par visioconférence. L’avocate suit personnellement chaque dossier, du premier contact à sa conclusion. Avant de commencer, vous recevez une proposition d’honoraires claire, par écrit.$c$, $c$[{"q": "Où se trouve le cabinet ?", "a": "Dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. Les consultations ont lieu sur rendez-vous et peuvent aussi se faire par visioconférence."}, {"q": "Parlez-vous français ?", "a": "Oui. Les consultations, les échanges écrits et l’explication des documents portugais peuvent se faire en français, en anglais ou en portugais."}, {"q": "Combien coûte une consultation ?", "a": "Le tarif est indiqué au moment de la prise de rendez-vous, selon le format choisi. Pour un suivi continu, vous recevez une proposition d’honoraires écrite avant de commencer."}]$c$::jsonb),
  ($c$lagos$c$, 'en', $c$lagos$c$, $c$Lawyer in Lagos$c$, $c$Lawyer in Lagos, Algarve · English-speaking$c$, $c$English-speaking lawyer for people who live or own a home in Lagos: buying property, foreign residents, short-term rentals, inheritance, family and employment.$c$, $c$Lawyers · Lagos, Algarve$c$, $c$A lawyer for people who live or own a home in Lagos$c$, $c$We advise clients across the municipality of Lagos, from the town to Praia da Luz, Odiáxere, Bensafrim and Barão de São João, from our law office in Albufeira. Lagos has a large community of foreign residents and many holiday homes, so property purchases, short-term rentals and estates with links to other countries are frequent matters. We work in English, French and Portuguese, in person or by video call.$c$, $c$## How we can help
- **Buying and selling property**: checks on the property, the promissory contract and the deed, including for buyers who live outside Portugal. See [Real Estate Law](/en/services/real-estate-law).
- **Foreign residents**: tax number (NIF), powers of attorney, wills and estates with assets in Portugal and another country. See [inheritance for foreigners in Portugal](/en/guides/inheritance-for-foreigners-in-portugal).
- **Short-term rentals and leases**: short-term rental rules, condominiums and lease agreements.
- **Family**: divorce, parental responsibilities and child maintenance. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Employment**: hotels, restaurants and sea-related businesses, seasonal contracts and dismissals. See [Employment Law](/en/services/employment-law).

## Common situations in Lagos
- **Villas and quintas outside town**: before buying, check the habitation licence, the boundaries of the plot and any unlicensed buildings (see [unlicensed building works](/en/guides/unlicensed-building-works-portugal)).
- **Holiday homes of foreign owners** passing on through inheritance: declaration of heirs, division of the estate and the law that governs the succession.
- **Apartments used for short-term rental** and condominium decisions on how units may be used (see [condominium problems](/en/guides/condominium-problems-portugal)).
- **Selling up and moving abroad**: taxes, powers of attorney and documents to prepare in advance.

## Courts and public offices
Cases for people who live in Lagos are heard by the courts of the Faro judicial district: local matters in Lagos, and family and employment cases at the specialised courts in Portimão. The municipality has its own Tax Office, registry office and Town Council.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$c$, $c$[{"q": "Do you have an office in Lagos?", "a": "No. The office is in Albufeira. We advise clients from Lagos in person in Albufeira or by video call and, when the case requires it, at the courts and public offices of the region."}, {"q": "I am a foreigner with a home in Lagos. Should I make a will in Portugal?", "a": "It is worth considering. You can choose the law of your nationality to govern your succession, and a will made in Portugal makes things easier for your heirs as regards assets located here. See [wills for foreigners](/en/guides/will-for-foreigners-in-portugal)."}]$c$::jsonb),
  ($c$lagos$c$, 'fr', $c$lagos$c$, $c$Avocate à Lagos$c$, $c$Avocate à Lagos, Algarve · Française parlée$c$, $c$Avocate pour ceux qui vivent ou ont une maison à Lagos : achat immobilier, résidents étrangers, location de courte durée, successions, famille et travail.$c$, $c$Avocats · Lagos, Algarve$c$, $c$Une avocate pour ceux qui vivent ou ont une maison à Lagos$c$, $c$Nous accompagnons des clients de toute la commune de Lagos, de la ville à Praia da Luz, Odiáxere, Bensafrim et Barão de São João, depuis notre cabinet d’Albufeira. Lagos compte une importante communauté de résidents étrangers et de nombreuses résidences secondaires : achats immobiliers, location de courte durée et successions liées à d’autres pays sont des dossiers fréquents. Nous recevons en français, en anglais et en portugais, au cabinet ou par visioconférence.$c$, $c$## Comment nous pouvons vous aider
- **Achat et vente immobilière** : vérification du bien, compromis de vente et acte, y compris pour ceux qui vivent hors du Portugal. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Résidents étrangers** : NIF, procurations, testaments et successions avec des biens au Portugal et dans un autre pays. Voir [succession des étrangers au Portugal](/fr/guides/succession-des-etrangers-au-portugal).
- **Location de courte durée et baux** : règles de la location de courte durée, copropriété et baux.
- **Famille** : divorce, autorité parentale et pension alimentaire. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Travail** : hôtellerie, restauration et activités liées à la mer, contrats saisonniers et licenciements. Voir [droit du travail](/fr/services/droit-du-travail).

## Situations fréquentes à Lagos
- **Villas et quintas hors de la ville** : avant d’acheter, vérifiez le permis d’habiter, les limites du terrain et d’éventuelles constructions sans permis (voir [travaux sans permis](/fr/guides/travaux-sans-permis-au-portugal)).
- **Résidences secondaires de propriétaires étrangers** transmises par succession : habilitation d’héritiers, partage et loi applicable à la succession.
- **Appartements en location de courte durée** et décisions de la copropriété sur l’usage des lots (voir [problèmes de copropriété](/fr/guides/problemes-de-copropriete-au-portugal)).
- **Vendre et quitter le Portugal** : impôts, procurations et documents à préparer à l’avance.

## Tribunaux et administrations
Les affaires des habitants de Lagos relèvent des tribunaux du ressort de Faro : les affaires locales à Lagos, et les affaires de famille et de travail devant les tribunaux spécialisés de Portimão. La commune a son propre service des impôts, son conservatoire et sa mairie.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$c$, $c$[{"q": "Avez-vous un cabinet à Lagos ?", "a": "Non. Le cabinet se trouve à Albufeira. Nous recevons les clients de Lagos au cabinet à Albufeira ou par visioconférence et, lorsque le dossier l’exige, nous les accompagnons devant les tribunaux et administrations de la région."}, {"q": "Je suis étranger et j’ai une maison à Lagos. Dois-je faire un testament au Portugal ?", "a": "C’est à envisager. Vous pouvez choisir la loi de votre nationalité pour régir votre succession, et un testament fait au Portugal facilite les démarches de vos héritiers pour les biens situés ici. Voir [testament pour étrangers](/fr/guides/testament-pour-etrangers-au-portugal)."}]$c$::jsonb),
  ($c$tavira$c$, 'en', $c$tavira$c$, $c$Lawyer in Tavira$c$, $c$Lawyer in Tavira, Algarve · English-speaking$c$, $c$English-speaking lawyer for people who live in Tavira: old houses, quintas and rural land, inheritance, foreign residents, family and employment.$c$, $c$Lawyers · Tavira, Algarve$c$, $c$A lawyer for people who live or own a home in Tavira$c$, $c$We advise clients across the municipality of Tavira, from the town to Cabanas, Santa Luzia, Conceição and the hills, from our law office in Albufeira. The historic centre, the quintas of the barrocal and a large community of foreign residents make property and inheritance the most common matters. We work in English, French and Portuguese, in person or by video call.$c$, $c$## How we can help
- **Old houses and the historic centre**: buying property to restore, building and habitation licences. See [Real Estate Law](/en/services/real-estate-law).
- **Quintas and rural land**: registration, areas and boundaries, rights of way and what the municipal master plan allows you to build. See [buying rural land](/en/guides/buying-rural-land-portugal).
- **Inheritance and division of estates**: family houses and land with several heirs. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Foreign residents**: buying a home, tax number (NIF), wills and estates with assets in another country.
- **Family and employment**: divorce, parental responsibilities, contracts and dismissals. See [Employment Law](/en/services/employment-law).

## Common situations in Tavira
- **Works in the historic centre**: near listed monuments and buildings, works may need the opinion of the cultural heritage authority. It is worth checking before you buy.
- **Land with outdated registration**: areas or boundaries that differ between the land registry, the tax records and reality.
- **Estates left undivided for years**: houses and land still in the name of parents or grandparents (see [dividing an inheritance](/en/guides/dividing-an-inheritance-in-portugal)).
- **Paths and access between neighbouring quintas** (see [right of way](/en/guides/right-of-way-portugal)).

## Courts and public offices
Cases for people who live in Tavira are heard by the courts of the Faro judicial district: local matters in Tavira, and specialised matters such as family and employment in Faro. The municipality has its own Tax Office, registry office and Town Council.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$c$, $c$[{"q": "Do you have an office in Tavira?", "a": "No. The office is in Albufeira. We advise clients from Tavira in person in Albufeira or by video call and, when the case requires it, at the courts and public offices of the region."}, {"q": "I want to buy a quinta near Tavira. What should I check?", "a": "The land registry and tax records, the licences of the existing buildings, the boundaries of the land, access and what the municipal master plan allows on that site. It is best to do these checks before the promissory contract."}]$c$::jsonb),
  ($c$tavira$c$, 'fr', $c$tavira$c$, $c$Avocate à Tavira$c$, $c$Avocate à Tavira, Algarve · Française parlée$c$, $c$Avocate pour ceux qui vivent à Tavira : maisons anciennes, quintas et terrains, successions, résidents étrangers, famille et travail. Au cabinet ou en ligne.$c$, $c$Avocats · Tavira, Algarve$c$, $c$Une avocate pour ceux qui vivent ou ont une maison à Tavira$c$, $c$Nous accompagnons des clients de toute la commune de Tavira, de la ville à Cabanas, Santa Luzia, Conceição et à la serra, depuis notre cabinet d’Albufeira. Le centre historique, les quintas du barrocal et une importante communauté de résidents étrangers font de l’immobilier et des successions les dossiers les plus courants. Nous recevons en français, en anglais et en portugais, au cabinet ou par visioconférence.$c$, $c$## Comment nous pouvons vous aider
- **Maisons anciennes et centre historique** : achat de biens à rénover, permis de construire et permis d’habiter. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Quintas et terrains rustiques** : enregistrement, surfaces et limites, servitudes et ce que le plan d’urbanisme municipal permet de construire. Voir [acheter un terrain rustique](/fr/guides/acheter-un-terrain-rustique-au-portugal).
- **Successions et partages** : maisons et terrains de famille avec plusieurs héritiers. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Résidents étrangers** : achat d’un logement, NIF, testament et successions avec des biens dans un autre pays.
- **Famille et travail** : divorce, autorité parentale, contrats et licenciements. Voir [droit du travail](/fr/services/droit-du-travail).

## Situations fréquentes à Tavira
- **Travaux dans le centre historique** : à proximité de monuments et d’immeubles classés, les travaux peuvent nécessiter l’avis de l’autorité du patrimoine culturel. Mieux vaut le vérifier avant d’acheter.
- **Terrains mal enregistrés** : surfaces ou limites qui ne concordent pas entre le registre foncier, le fisc et la réalité.
- **Successions non partagées depuis des années** : maisons et terrains encore au nom des parents ou des grands-parents (voir [partage de succession](/fr/guides/partage-de-succession-au-portugal)).
- **Chemins et passages entre quintas voisines** (voir [servitude de passage](/fr/guides/servitude-de-passage-au-portugal)).

## Tribunaux et administrations
Les affaires des habitants de Tavira relèvent des tribunaux du ressort de Faro : les affaires locales à Tavira, et les matières spécialisées comme la famille et le travail à Faro. La commune a son propre service des impôts, son conservatoire et sa mairie.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$c$, $c$[{"q": "Avez-vous un cabinet à Tavira ?", "a": "Non. Le cabinet se trouve à Albufeira. Nous recevons les clients de Tavira au cabinet à Albufeira ou par visioconférence et, lorsque le dossier l’exige, nous les accompagnons devant les tribunaux et administrations de la région."}, {"q": "Je veux acheter une quinta près de Tavira. Que dois-je vérifier ?", "a": "Le registre foncier et la matrice fiscale, les permis des constructions existantes, les limites du terrain, les accès et ce que le plan d’urbanisme municipal autorise à cet endroit. Il vaut mieux le faire avant le compromis de vente."}]$c$::jsonb),
  ($c$sao-bras-de-alportel$c$, 'en', $c$sao-bras-de-alportel$c$, $c$Lawyer in São Brás de Alportel$c$, $c$Lawyer in São Brás de Alportel, Algarve · English-speaking$c$, $c$English-speaking lawyer for people who live in São Brás de Alportel: villas and land, neighbour disputes, inheritance, foreign residents, family and employment.$c$, $c$Lawyers · São Brás de Alportel, Algarve$c$, $c$A lawyer for people who live in São Brás de Alportel$c$, $c$We advise clients in São Brás de Alportel from our law office in Albufeira. A quiet municipality in the barrocal, between Faro and Loulé, it is chosen by many families and foreign residents looking for a house with land. Buying property, inheritance and neighbour issues are the most frequent matters. We work in English, French and Portuguese, in person or by video call.$c$, $c$## How we can help
- **Villas with land**: checking the registration, licences and boundaries before the promissory contract. See [Real Estate Law](/en/services/real-estate-law).
- **Annexes, pools and extensions**: regularising buildings and the habitation licence. See [habitation licence](/en/guides/habitation-licence-portugal).
- **Neighbours**: walls, trees, water, paths and noise. See [neighbour disputes](/en/guides/neighbour-disputes-portugal).
- **Inheritance and division of estates**: family houses and land with several heirs. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Family and employment**: divorce, parental responsibilities, contracts and dismissals. See [Employment Law](/en/services/employment-law).

## Common situations in São Brás de Alportel
- **Buying an older villa with annexes** built over the years without a licence, which can make a mortgage and a future sale harder (see [unlicensed building works](/en/guides/unlicensed-building-works-portugal)).
- **Land used for decades** that is not registered in the name of the people who occupy it (see [adverse possession](/en/guides/adverse-possession-usucapiao-portugal)).
- **Foreign residents** who want to organise their succession and the assets they hold in Portugal.
- **Disagreements between neighbours** over boundaries, rights of way and trees near the property line.

## Courts and public offices
The municipality has its own Tax Office, registry office and Town Council. Court cases are heard by the courts of the Faro judicial district, as a rule in Faro.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$c$, $c$[{"q": "Do you have an office in São Brás de Alportel?", "a": "No. The office is in Albufeira. We advise clients from São Brás de Alportel in person in Albufeira or by video call and, when the case requires it, at the courts and public offices of the region."}, {"q": "The house I want to buy has an unlicensed annex. Can I go ahead?", "a": "It depends. An unlicensed building can prevent a mortgage, require regularisation or demolition and cause problems on a future sale. Check with the Town Council whether it can be regularised, and agree in the promissory contract who deals with it and who pays."}]$c$::jsonb),
  ($c$sao-bras-de-alportel$c$, 'fr', $c$sao-bras-de-alportel$c$, $c$Avocate à São Brás de Alportel$c$, $c$Avocate à São Brás de Alportel, Algarve · Française parlée$c$, $c$Avocate pour ceux qui vivent à São Brás de Alportel : villas et terrains, voisinage, successions, étrangers, famille et travail. Au cabinet ou en ligne.$c$, $c$Avocats · São Brás de Alportel, Algarve$c$, $c$Une avocate pour ceux qui vivent à São Brás de Alportel$c$, $c$Nous accompagnons des clients de São Brás de Alportel depuis notre cabinet d’Albufeira. Commune paisible du barrocal, entre Faro et Loulé, elle est choisie par de nombreuses familles et résidents étrangers à la recherche d’une maison avec terrain. Achat immobilier, successions et questions de voisinage sont les dossiers les plus fréquents. Nous recevons en français, en anglais et en portugais, au cabinet ou par visioconférence.$c$, $c$## Comment nous pouvons vous aider
- **Villas avec terrain** : vérification de l’enregistrement, des permis et des limites avant le compromis de vente. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Annexes, piscines et extensions** : régularisation des constructions et permis d’habiter. Voir [permis d’habiter](/fr/guides/permis-d-habiter-au-portugal).
- **Voisins** : murs, arbres, eaux, chemins et bruit. Voir [conflits de voisinage](/fr/guides/conflits-de-voisinage-au-portugal).
- **Successions et partages** : maisons et terrains de famille avec plusieurs héritiers. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Famille et travail** : divorce, autorité parentale, contrats et licenciements. Voir [droit du travail](/fr/services/droit-du-travail).

## Situations fréquentes à São Brás de Alportel
- **Acheter une villa ancienne avec des annexes** construites au fil des ans sans permis, ce qui peut compliquer le crédit et une revente (voir [travaux sans permis](/fr/guides/travaux-sans-permis-au-portugal)).
- **Terrains utilisés depuis des décennies** sans être enregistrés au nom de ceux qui les occupent (voir [usucapion](/fr/guides/usucapion-au-portugal)).
- **Résidents étrangers** qui veulent organiser leur succession et leurs biens au Portugal.
- **Désaccords entre voisins** sur les limites, les passages et les arbres en bordure de terrain.

## Tribunaux et administrations
La commune a son propre service des impôts, son conservatoire et sa mairie. Les affaires judiciaires relèvent des tribunaux du ressort de Faro, en règle générale à Faro.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$c$, $c$[{"q": "Avez-vous un cabinet à São Brás de Alportel ?", "a": "Non. Le cabinet se trouve à Albufeira. Nous recevons les clients de São Brás de Alportel au cabinet à Albufeira ou par visioconférence et, lorsque le dossier l’exige, nous les accompagnons devant les tribunaux et administrations de la région."}, {"q": "La maison que je veux acheter a une annexe sans permis. Puis-je acheter ?", "a": "Cela dépend. Une construction sans permis peut empêcher un crédit, imposer une régularisation ou une démolition et poser problème à la revente. Vérifiez auprès de la mairie si elle peut être régularisée, et prévoyez dans le compromis qui s’en charge et qui paie."}]$c$::jsonb),
  ($c$vila-real-de-santo-antonio$c$, 'en', $c$vila-real-de-santo-antonio$c$, $c$Lawyer in Vila Real de Santo António$c$, $c$Lawyer in Vila Real de Santo António · Monte Gordo$c$, $c$English-speaking lawyer for people who live in Vila Real de Santo António and Monte Gordo: property, short-term rentals, family and employment.$c$, $c$Lawyers · Vila Real de Santo António, Algarve$c$, $c$A lawyer for people who live in Vila Real de Santo António and Monte Gordo$c$, $c$We advise clients in Vila Real de Santo António, Monte Gordo and Vila Nova de Cacela from our law office in Albufeira. On the border with Spain, the municipality has many people who live or work across both countries, holiday apartments and a busy tourism sector. We work in English, French and Portuguese, in person or by video call.$c$, $c$## How we can help
- **Property**: buying and selling apartments and villas, prior checks and the deed. See [Real Estate Law](/en/services/real-estate-law).
- **Short-term rentals and condominiums**: holiday apartments in Monte Gordo, condominium rules and contracts. See [condominium problems](/en/guides/condominium-problems-portugal).
- **Life between Portugal and Spain**: employment contracts, estates and divisions with assets in both countries. See [inheritance for foreigners in Portugal](/en/guides/inheritance-for-foreigners-in-portugal).
- **Family**: divorce, parental responsibilities and child maintenance. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Employment**: hotels, restaurants and shops, seasonal contracts and dismissals. See [Employment Law](/en/services/employment-law).

## Common situations in Vila Real de Santo António
- **Holiday apartments in Monte Gordo**: short-term rentals, works and condominium fees.
- **Buyers who live across the border**: tax number (NIF), power of attorney and taxes for non-residents (see [IMT for non-residents](/en/guides/imt-for-non-residents)).
- **Estates with assets in Portugal and Spain**: which law governs the succession and where each part is dealt with.
- **Seasonal contracts in tourism** that end with the summer (see [fixed-term contracts](/en/guides/fixed-term-contract-portugal)).

## Courts and public offices
Cases for people who live in Vila Real de Santo António are heard by the courts of the Faro judicial district: local matters in Vila Real de Santo António, and specialised matters such as family and employment in Faro. The municipality has its own Tax Office, registry office and Town Council.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$c$, $c$[{"q": "Do you have an office in Vila Real de Santo António?", "a": "No. The office is in Albufeira. We advise clients from Vila Real de Santo António in person in Albufeira or by video call and, when the case requires it, at the courts and public offices of the region."}, {"q": "I inherited a flat in Monte Gordo and other assets in Spain. Where do I start?", "a": "With the declaration of heirs and identifying the law that governs the succession, which as a rule is that of the deceased's last habitual residence. From there, the Portuguese part of the estate is organised: tax office, land registry and division."}]$c$::jsonb),
  ($c$vila-real-de-santo-antonio$c$, 'fr', $c$vila-real-de-santo-antonio$c$, $c$Avocate à Vila Real de Santo António$c$, $c$Avocate à Vila Real de Santo António · Monte Gordo$c$, $c$Avocate pour ceux qui vivent à Vila Real de Santo António et Monte Gordo : immobilier, location de courte durée, famille et travail. Au cabinet ou en ligne.$c$, $c$Avocats · Vila Real de Santo António, Algarve$c$, $c$Une avocate pour ceux qui vivent à Vila Real de Santo António et Monte Gordo$c$, $c$Nous accompagnons des clients de Vila Real de Santo António, Monte Gordo et Vila Nova de Cacela depuis notre cabinet d’Albufeira. À la frontière avec l’Espagne, la commune compte de nombreuses personnes qui vivent ou travaillent entre les deux pays, des appartements de vacances et une forte activité touristique. Nous recevons en français, en anglais et en portugais, au cabinet ou par visioconférence.$c$, $c$## Comment nous pouvons vous aider
- **Immobilier** : achat et vente d’appartements et de villas, vérifications préalables et acte. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Location de courte durée et copropriété** : appartements de vacances à Monte Gordo, règles de la copropriété et contrats. Voir [problèmes de copropriété](/fr/guides/problemes-de-copropriete-au-portugal).
- **Vivre entre le Portugal et l’Espagne** : contrats de travail, successions et partages avec des biens dans les deux pays. Voir [succession des étrangers au Portugal](/fr/guides/succession-des-etrangers-au-portugal).
- **Famille** : divorce, autorité parentale et pension alimentaire. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Travail** : hôtellerie, restauration et commerce, contrats saisonniers et licenciements. Voir [droit du travail](/fr/services/droit-du-travail).

## Situations fréquentes à Vila Real de Santo António
- **Appartements de vacances à Monte Gordo** : location de courte durée, travaux et charges de copropriété.
- **Acheteurs qui vivent de l’autre côté de la frontière** : NIF, procuration et impôts des non-résidents (voir [IMT des non-résidents](/fr/guides/imt-non-residents)).
- **Successions avec des biens au Portugal et en Espagne** : quelle loi s’applique à la succession et où traiter chaque partie.
- **Contrats saisonniers dans le tourisme** qui prennent fin avec l’été (voir [contrat à durée déterminée](/fr/guides/contrat-a-duree-determinee-au-portugal)).

## Tribunaux et administrations
Les affaires des habitants de Vila Real de Santo António relèvent des tribunaux du ressort de Faro : les affaires locales à Vila Real de Santo António, et les matières spécialisées comme la famille et le travail à Faro. La commune a son propre service des impôts, son conservatoire et sa mairie.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$c$, $c$[{"q": "Avez-vous un cabinet à Vila Real de Santo António ?", "a": "Non. Le cabinet se trouve à Albufeira. Nous recevons les clients de Vila Real de Santo António au cabinet à Albufeira ou par visioconférence et, lorsque le dossier l’exige, nous les accompagnons devant les tribunaux et administrations de la région."}, {"q": "J’ai hérité d’un appartement à Monte Gordo et d’autres biens en Espagne. Par où commencer ?", "a": "Par l’habilitation d’héritiers et l’identification de la loi applicable à la succession, qui est en principe celle de la dernière résidence habituelle du défunt. Ensuite, on organise la partie portugaise de la succession : impôts, registre foncier et partage."}]$c$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);

-- Verificação: deve mostrar 15 linhas em rascunho e a página «Real estate lawyer» com o novo título
select lang, slug, status, title from public.site_pages
where kind = 'cidade' and slug in ('albufeira', 'lagos', 'tavira', 'sao-bras-de-alportel', 'vila-real-de-santo-antonio')
   or (lang = 'en' and slug = 'real-estate-law')
order by slug, lang;
