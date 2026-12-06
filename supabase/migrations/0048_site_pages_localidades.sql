-- Páginas de localidade (rascunho) para as freguesias do concelho de Albufeira, em /advogados/…:
-- Guia, Paderne, Ferreiras e Olhos de Água. Albufeira continua a ser trabalhada na página inicial.
-- O escritório fica em Albufeira: as páginas dizem-no expressamente (sem sugerir escritórios nas localidades).
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera páginas que já existam.
insert into public.site_pages (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort) values
  ($c$guia$c$, 'pt', 'cidade', null, $c$Guia$c$, $c$Advogados na Guia$c$, $c$Advogados na Guia · Escritório de Advogados em Albufeira$c$, $c$Advogados para quem vive ou tem negócio na Guia, Albufeira: empresas, arrendamento, trabalho, imobiliário e família. Escritório em Albufeira, presencial ou online.$c$, $c$Advogados · Guia, Albufeira$c$, $c$Advogados para quem vive ou trabalha na Guia$c$, $c$Acompanhamos particulares e empresas da Guia a partir do nosso escritório de advogados no centro de Albufeira, a poucos minutos de distância. Comércio e restauração, moradias e urbanizações entre a EN125 e a costa, contratos de trabalho e arrendamentos: tratamos destes assuntos com proximidade, presencialmente ou por videochamada.$c$, $c$## Como podemos ajudar
- **Empresas e comércio**: constituição de sociedades, contratos com fornecedores e clientes, cobrança de dívidas. Veja [Comercial e Societário](/servicos/comercial-e-societario).
- **Arrendamento comercial e habitacional**: contratos de lojas e restaurantes, rendas em atraso e cessação. Veja [contrato de arrendamento](/guias/contrato-de-arrendamento).
- **Trabalho**: contratos, horários e turnos no comércio e na restauração, trabalho sazonal e despedimentos. Veja [Direito do Trabalho](/servicos/direito-do-trabalho).
- **Imobiliário**: compra e venda de moradias e apartamentos, verificação prévia e contrato-promessa. Veja [Direito Imobiliário](/servicos/direito-imobiliario).
- **Família e heranças**: divórcio, responsabilidades parentais, partilhas e testamentos. Veja [Família e Sucessões](/servicos/familia-e-sucessoes).

## Situações frequentes na Guia
- Negócios de restauração e comércio que precisam de rever contratos de arrendamento, de trabalho ou de fornecimento.
- Trabalhadores com dúvidas sobre horários, turnos, férias ou o fim de um contrato a termo.
- Compra de moradias e apartamentos em urbanizações recentes, em que convém confirmar a licença de utilização e a ficha técnica (veja [o que verificar antes de comprar casa](/guias/verificar-antes-de-comprar-casa)).
- Defeitos em casas novas e garantias do construtor (veja [casa nova com defeitos](/guias/casa-nova-com-defeitos)).

## Onde se tratam os assuntos
Quem vive em na Guia trata os assuntos jurídicos nos serviços do concelho, em Albufeira: o Serviço de Finanças, as conservatórias do registo, a Câmara Municipal (licenças e alojamento local) e os juízos locais cível e criminal de Albufeira, da Comarca de Faro. Conhecemos estes serviços e tratamos dos procedimentos por si.

## O escritório
O escritório fica no centro de Albufeira, na Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. As consultas são presenciais, com marcação, ou online, por videochamada. Antes de começar, recebe uma proposta de honorários clara.$c$, $c$[{"q": "Têm escritório na Guia?", "a": "Não. O escritório fica no centro de Albufeira, a poucos minutos da Guia. Também atendemos por videochamada, sem necessidade de deslocação."}, {"q": "Acompanham empresas da Guia de forma continuada?", "a": "Sim. Além de assuntos pontuais, podemos acompanhar uma empresa de forma regular, em contratos, cobranças e questões laborais, com honorários acordados à partida."}]$c$::jsonb, 'rascunho', 1),
  ($c$paderne$c$, 'pt', 'cidade', null, $c$Paderne$c$, $c$Advogados em Paderne$c$, $c$Advogados em Paderne · Escritório de Advogados em Albufeira$c$, $c$Advogados para quem vive em Paderne: terrenos e prédios rústicos, heranças e partilhas, legalização de casas, família e trabalho. Escritório em Albufeira.$c$, $c$Advogados · Paderne, Albufeira$c$, $c$Advogados para quem vive em Paderne$c$, $c$Acompanhamos quem vive em Paderne a partir do nosso escritório de advogados no centro de Albufeira. Numa freguesia rural, com terrenos de família, casas antigas e heranças que passam de geração em geração, muitos dos assuntos são de imobiliário e sucessões. Atendemos presencialmente ou por videochamada.$c$, $c$## Como podemos ajudar
- **Terrenos e prédios rústicos**: compra e venda, registo, limites e confrontações, caminhos e servidões de passagem.
- **Heranças e partilhas**: habilitação de herdeiros, partilha de terrenos e casas de família, herdeiros que não se entendem. Veja [Família e Sucessões](/servicos/familia-e-sucessoes).
- **Legalização de casas e anexos**: construções antigas, ampliações sem licença e licença de utilização. Veja [Direito Imobiliário](/servicos/direito-imobiliario).
- **Família**: divórcio, responsabilidades parentais e pensão de alimentos.
- **Trabalho**: contratos e despedimentos. Veja [Direito do Trabalho](/servicos/direito-do-trabalho).

## Situações frequentes em Paderne
- **Heranças por partilhar há anos**: terrenos ou casas que continuam em nome de avós ou pais já falecidos. Antes de vender ou construir, é preciso fazer a [habilitação de herdeiros](/guias/habilitacao-de-herdeiros) e a [partilha](/guias/partilha-de-heranca).
- **Terrenos com registo desatualizado**: áreas, limites ou proprietários que não coincidem entre o registo predial, as Finanças e a realidade.
- **Casas antigas e anexos sem licença**: podem impedir a venda ou o crédito e obrigar a legalizar (veja [o que verificar antes de comprar casa](/guias/verificar-antes-de-comprar-casa)).
- **Construir em terreno rústico**: nem todos os terrenos permitem construção. Antes de comprar, confirme na Câmara Municipal o que o plano diretor municipal admite para aquele local.
- **Vender a casa da família**: quando há vários herdeiros, todos têm de estar de acordo (veja [vender uma casa herdada](/guias/vender-casa-herdada)).

## Onde se tratam os assuntos
Quem vive em em Paderne trata os assuntos jurídicos nos serviços do concelho, em Albufeira: o Serviço de Finanças, as conservatórias do registo, a Câmara Municipal (licenças e alojamento local) e os juízos locais cível e criminal de Albufeira, da Comarca de Faro. Conhecemos estes serviços e tratamos dos procedimentos por si.

## O escritório
O escritório fica no centro de Albufeira, na Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. As consultas são presenciais, com marcação, ou online, por videochamada. Antes de começar, recebe uma proposta de honorários clara.$c$, $c$[{"q": "Têm escritório em Paderne?", "a": "Não. O escritório fica no centro de Albufeira. Para quem prefere não se deslocar, a primeira consulta pode ser feita por videochamada."}, {"q": "Herdei um terreno em Paderne que ainda está em nome dos meus avós. Por onde começo?", "a": "Pela habilitação de herdeiros de cada pessoa falecida e pela confirmação do registo predial e da matriz. Depois faz-se a partilha ou, havendo acordo, a venda. Analisamos os documentos e indicamos o caminho mais simples."}]$c$::jsonb, 'rascunho', 2),
  ($c$ferreiras$c$, 'pt', 'cidade', null, $c$Ferreiras$c$, $c$Advogados em Ferreiras$c$, $c$Advogados em Ferreiras · Escritório de Advogados em Albufeira$c$, $c$Advogados para quem vive em Ferreiras: compra de casa, crédito habitação, defeitos de construção, condomínio, divórcio e trabalho. Escritório em Albufeira.$c$, $c$Advogados · Ferreiras, Albufeira$c$, $c$Advogados para quem vive em Ferreiras$c$, $c$Acompanhamos quem vive em Ferreiras a partir do nosso escritório de advogados no centro de Albufeira. É uma freguesia que cresceu muito nos últimos anos, com muitas famílias, habitação recente e a estação ferroviária de Albufeira-Ferreiras. Os assuntos mais comuns são a compra de casa, o condomínio, a família e o trabalho. Atendemos presencialmente ou por videochamada.$c$, $c$## Como podemos ajudar
- **Compra de casa**: verificação do imóvel, contrato-promessa, crédito habitação e escritura. Veja [comprar casa em Portugal: passo a passo](/guias/comprar-casa-em-portugal).
- **Casas novas e condomínio**: defeitos de construção, garantias, partes comuns e dívidas ao condomínio. Veja [Direito Imobiliário](/servicos/direito-imobiliario).
- **Família**: divórcio, responsabilidades parentais, pensão de alimentos e união de facto. Veja [Família e Sucessões](/servicos/familia-e-sucessoes).
- **Trabalho**: contratos, horas extraordinárias, férias e despedimentos. Veja [Direito do Trabalho](/servicos/direito-do-trabalho).
- **Arrendamento**: contratos, rendas em atraso e fim do contrato.

## Situações frequentes em Ferreiras
- **Primeira casa**: jovens até aos 35 anos podem ter isenção de IMT e de Imposto do Selo na compra da habitação própria e permanente (veja [IMT jovem](/guias/imt-jovem)).
- **Defeitos em casas recentes**: infiltrações, fissuras ou problemas nas partes comuns. Há prazos para denunciar os defeitos e exigir a reparação (veja [casa nova com defeitos](/guias/casa-nova-com-defeitos)).
- **Condomínios novos**: primeira assembleia, regulamento, quotas e obras (veja [problemas com o condomínio](/guias/problemas-condominio)).
- **Separação de um casal com casa e crédito em comum**: quem fica com a casa, o que acontece ao crédito e como se regulam as responsabilidades parentais.

## Onde se tratam os assuntos
Quem vive em em Ferreiras trata os assuntos jurídicos nos serviços do concelho, em Albufeira: o Serviço de Finanças, as conservatórias do registo, a Câmara Municipal (licenças e alojamento local) e os juízos locais cível e criminal de Albufeira, da Comarca de Faro. Conhecemos estes serviços e tratamos dos procedimentos por si.

## O escritório
O escritório fica no centro de Albufeira, na Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. As consultas são presenciais, com marcação, ou online, por videochamada. Antes de começar, recebe uma proposta de honorários clara.$c$, $c$[{"q": "Têm escritório em Ferreiras?", "a": "Não. O escritório fica no centro de Albufeira, a poucos minutos de Ferreiras. Também atendemos por videochamada."}, {"q": "Comprei casa nova em Ferreiras e tem defeitos. O que devo fazer?", "a": "Registe os defeitos com fotografias e comunique-os por escrito ao vendedor ou ao construtor, dentro dos prazos legais. Se não forem reparados, podemos exigir a reparação ou outras soluções previstas na lei."}]$c$::jsonb, 'rascunho', 3),
  ($c$olhos-de-agua$c$, 'pt', 'cidade', null, $c$Olhos de Água$c$, $c$Advogados em Olhos de Água$c$, $c$Advogados em Olhos de Água · Escritório de Advogados em Albufeira$c$, $c$Advogados para quem vive ou tem casa em Olhos de Água: alojamento local, compra por estrangeiros, condomínio, arrendamento e heranças. Atendemos em PT, EN e FR.$c$, $c$Advogados · Olhos de Água, Albufeira$c$, $c$Advogados para quem vive ou tem casa em Olhos de Água$c$, $c$Acompanhamos quem vive ou tem casa em Olhos de Água (ou Olhos d’Água) a partir do nosso escritório de advogados no centro de Albufeira. Numa zona de praia e de turismo, muitos clientes são proprietários de apartamentos para férias, investidores em alojamento local e compradores estrangeiros. Atendemos em português, inglês e francês, presencialmente ou por videochamada.$c$, $c$## Como podemos ajudar
- **Alojamento local**: registo, regras municipais, condomínio e compra de imóveis já registados. Veja [alojamento local em Albufeira](/guias/alojamento-local-albufeira).
- **Compra e venda por estrangeiros**: NIF, procuração, verificação do imóvel e escritura. Veja [comprar casa sendo estrangeiro](/guias/comprar-casa-em-portugal-estrangeiro).
- **Condomínio e empreendimentos turísticos**: assembleias, quotas, obras e regulamentos.
- **Arrendamento**: contratos de curta e longa duração e incumprimento.
- **Heranças com elementos estrangeiros**: herdeiros a viver fora, testamentos e lei aplicável. Veja [herança de estrangeiros em Portugal](/guias/heranca-de-estrangeiros-em-portugal).

## Situações frequentes em Olhos de Água
- **Comprar um apartamento para alojamento local**: confirme se o registo é válido e o que a Câmara Municipal de Albufeira permite naquela zona antes de assinar o contrato-promessa.
- **Proprietários que vivem no estrangeiro**: com procuração, tratamos de tudo em Portugal sem que tenham de viajar.
- **Conflitos no condomínio**: obras nas partes comuns, ruído, uso das frações para alojamento local.
- **Testamento para quem tem casa em Portugal e vive noutro país**, ou para estrangeiros que residem cá (veja [testamento para estrangeiros](/guias/testamento-para-estrangeiros-em-portugal)).

## Onde se tratam os assuntos
Quem vive em em Olhos de Água trata os assuntos jurídicos nos serviços do concelho, em Albufeira: o Serviço de Finanças, as conservatórias do registo, a Câmara Municipal (licenças e alojamento local) e os juízos locais cível e criminal de Albufeira, da Comarca de Faro. Conhecemos estes serviços e tratamos dos procedimentos por si.

## O escritório
O escritório fica no centro de Albufeira, na Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. As consultas são presenciais, com marcação, ou online, por videochamada. Antes de começar, recebe uma proposta de honorários clara.$c$, $c$[{"q": "Têm escritório em Olhos de Água?", "a": "Não. O escritório fica no centro de Albufeira, a poucos minutos de Olhos de Água. Também atendemos por videochamada, o que é útil para proprietários que vivem fora."}, {"q": "Atendem em inglês e francês?", "a": "Sim. As consultas podem ser em português, inglês ou francês."}]$c$::jsonb, 'rascunho', 4)
on conflict (lang, slug) do nothing;
