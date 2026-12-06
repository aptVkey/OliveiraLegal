-- Guias de Família: divórcio e filhos (rascunho). O percurso de quem se separa, uma página por pergunta:
-- tipos de divórcio, custos, partilha, casa, responsabilidades parentais, pensões, união de facto e estrangeiros.
-- Revistos e publicados pela sócia em Backoffice → Páginas do site.
-- • O tema passa a aceitar um subtema depois de "/" (ex.: familia-e-sucessoes/divorcio-e-filhos): o tema liga os guias
--   à página de serviço; o subtema separa as listas de "Outros guias" (heranças de um lado, divórcio e filhos do outro).
-- • Não altera páginas que já existam com o mesmo endereço.
alter table public.site_pages drop constraint if exists site_pages_topic_check;
alter table public.site_pages add constraint site_pages_topic_check
  check (topic is null or topic ~ '^[a-z0-9]+(-[a-z0-9]+)*(/[a-z0-9]+(-[a-z0-9]+)*)?$');

insert into public.site_pages (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort) values
  ($c$divorcio-em-portugal$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Divórcio em Portugal$c$, $c$Divórcio em Portugal: tipos, passos, prazos e custos$c$, $c$Como funciona o divórcio em Portugal: por mútuo consentimento na conservatória ou sem consentimento em tribunal, filhos, casa, partilha, prazos e custos.$c$, $c$Guia · Família e Sucessões$c$, $c$Divórcio em Portugal: como funciona, passo a passo$c$, $c$Em Portugal há dois caminhos para o divórcio. Se os dois cônjuges estiverem de acordo, o divórcio por mútuo consentimento faz-se na Conservatória do Registo Civil, de forma mais rápida e mais barata. Se um deles não aceitar, o outro pode pedir o divórcio sem consentimento em tribunal, por exemplo com base num ano de separação de facto. Em qualquer dos casos, há quatro assuntos a resolver: os filhos, a casa de morada de família, os bens do casal e, se for o caso, a pensão de alimentos entre os cônjuges.$c$, $c$## Os dois tipos de divórcio
- **Por mútuo consentimento:** os dois querem divorciar-se e estão de acordo sobre os assuntos essenciais. Pede-se na conservatória (veja [divórcio por mútuo consentimento](/guias/divorcio-por-mutuo-consentimento)).
- **Sem consentimento de um dos cônjuges:** um quer e o outro não, ou não responde. Pede-se em tribunal e tem de se provar a rutura do casamento (veja [divórcio sem consentimento](/guias/divorcio-sem-consentimento)).

Não é preciso provar culpa. Desde 2008, o divórcio em Portugal deixou de discutir quem foi o culpado pelo fim do casamento.

## O que tem de ficar decidido
- **Filhos menores:** com quem vivem, os convívios com o outro progenitor e a pensão de alimentos (veja [responsabilidades parentais](/guias/regulacao-responsabilidades-parentais)).
- **Casa de morada de família:** quem fica a viver na casa (veja [quem fica com a casa no divórcio](/guias/casa-de-morada-de-familia-no-divorcio)).
- **Bens e dívidas:** a relação dos bens comuns e, no mesmo ato ou mais tarde, a [partilha de bens](/guias/partilha-de-bens-no-divorcio).
- **Alimentos entre ex-cônjuges:** só quando um precisa e o outro pode pagar (veja [pensão de alimentos ao ex-cônjuge](/guias/pensao-de-alimentos-ex-conjuge)).

## Prazos e custos
Na conservatória, o divórcio custa 280 € e pode ficar decidido em poucas semanas; com filhos menores, o acordo passa primeiro pelo Ministério Público. Em tribunal, o processo demora meses e, quando há litígio, pode ultrapassar um ano. Veja [quanto custa e quanto demora um divórcio](/guias/quanto-custa-um-divorcio).

## Casais estrangeiros ou casamentos celebrados fora de Portugal
No Algarve, muitos casais têm nacionalidades diferentes, casaram noutro país ou têm bens fora de Portugal. Nesses casos, convém saber primeiro onde se pode pedir o divórcio e que lei se aplica: veja [divórcio de estrangeiros em Portugal](/guias/divorcio-de-estrangeiros-em-portugal).

## Se não forem casados
O fim de uma união de facto não exige divórcio, mas levanta questões semelhantes. Veja [separação na união de facto](/guias/separacao-uniao-de-facto).

## Quando falar com uma advogada
Antes de assinar qualquer acordo e, sobretudo, quando há filhos menores, casa com crédito habitação, empresas ou desacordo. Veja [preciso de advogado para me divorciar?](/guias/advogado-de-divorcio) e a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Posso divorciar-me se o meu cônjuge não quiser?", "a": "Sim. O divórcio sem consentimento é pedido em tribunal e não depende da vontade do outro. É preciso provar a rutura definitiva do casamento, por exemplo com um ano consecutivo de separação de facto."}, {"q": "É preciso estar separado há algum tempo para o divórcio por mútuo consentimento?", "a": "Não. Por mútuo consentimento, o divórcio pode ser pedido a qualquer momento, sem tempo mínimo de casamento ou de separação."}]$c$::jsonb, 'rascunho', 20),
  ($c$divorcio-por-mutuo-consentimento$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Divórcio por mútuo consentimento$c$, $c$Divórcio por mútuo consentimento: documentos, prazos e custo$c$, $c$Como pedir o divórcio por mútuo consentimento na conservatória: acordos necessários, documentos, filhos menores, partilha no mesmo processo, prazo e custo.$c$, $c$Guia · Família e Sucessões$c$, $c$Divórcio por mútuo consentimento na conservatória$c$, $c$O divórcio por mútuo consentimento pede-se em qualquer Conservatória do Registo Civil, pelos dois cônjuges ou através de advogado. É o caminho mais rápido e mais barato: custa 280 €, ou 625 € se incluir a partilha e o registo dos bens do casal. Para seguir na conservatória, o casal tem de estar de acordo não só sobre o divórcio mas também sobre os filhos, a casa de morada de família e os alimentos.$c$, $c$## Acordos e documentos
- Requerimento assinado pelos dois cônjuges ou pelos seus advogados.
- Relação dos bens comuns, com a indicação dos valores. Se não houver bens comuns, declara-se isso mesmo.
- Acordo sobre as responsabilidades parentais dos filhos menores, se ainda não estiverem reguladas (veja [responsabilidades parentais](/guias/regulacao-responsabilidades-parentais)).
- Acordo sobre a pensão de alimentos ao cônjuge que dela precise, ou a declaração de que nenhum precisa (veja [pensão de alimentos ao ex-cônjuge](/guias/pensao-de-alimentos-ex-conjuge)).
- Acordo sobre o destino da casa de morada de família (veja [quem fica com a casa](/guias/casa-de-morada-de-familia-no-divorcio)).
- Certidão da convenção antenupcial, se o casal a tiver feito.

## Como corre o processo
- O pedido entrega-se na conservatória ou através do serviço online do registo civil.
- O conservador verifica os acordos. Se não protegerem suficientemente os interesses de um dos cônjuges ou dos filhos, convida o casal a alterá-los.
- **Com filhos menores:** o acordo sobre as responsabilidades parentais é enviado ao Ministério Público, que se pronuncia em 30 dias. Se o Ministério Público discordar, o casal pode alterar o acordo; se não o fizer, o processo segue para tribunal.
- Na conferência, os cônjuges confirmam a vontade de se divorciar e o conservador decreta o divórcio, que fica averbado ao registo de casamento.

## Partilha no mesmo processo
O casal pode fazer a partilha dos bens comuns no próprio processo de divórcio, incluindo o registo dos imóveis, ou deixá-la para mais tarde. Veja [partilha de bens no divórcio](/guias/partilha-de-bens-no-divorcio).

## Se o acordo falhar num ponto
Se o casal quer divorciar-se mas não se entende sobre algum dos acordos, o pedido pode ser feito no tribunal, que decide as questões em desacordo. Se o desacordo for sobre o próprio divórcio, o caminho é o [divórcio sem consentimento](/guias/divorcio-sem-consentimento).

## Quem não pode pagar
Quem tem poucos rendimentos pode pedir apoio judiciário à Segurança Social, que pode dispensar o pagamento dos custos. Veja [quanto custa e quanto demora um divórcio](/guias/quanto-custa-um-divorcio).$c$, $c$[{"q": "Quanto tempo demora o divórcio na conservatória?", "a": "Sem filhos menores, fica muitas vezes decidido em poucas semanas, consoante a agenda da conservatória. Com filhos menores, junta-se o prazo do parecer do Ministério Público, que é de 30 dias."}, {"q": "Temos de ir os dois à conservatória?", "a": "Em regra, os dois assinam o pedido e comparecem na conferência. Se um dos cônjuges vive longe ou no estrangeiro, convém confirmar com antecedência se pode ser representado por procurador e preparar a procuração."}]$c$::jsonb, 'rascunho', 21),
  ($c$divorcio-sem-consentimento$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Divórcio sem consentimento$c$, $c$Divórcio sem consentimento (litigioso): fundamentos e processo$c$, $c$Como pedir o divórcio quando o outro cônjuge não aceita: fundamentos (um ano de separação de facto, rutura definitiva), tentativa de conciliação e prazos.$c$, $c$Guia · Família e Sucessões$c$, $c$Divórcio sem consentimento: quando o outro não aceita$c$, $c$Quando um dos cônjuges não quer o divórcio, ou não há acordo possível, o outro pode pedir o divórcio sem consentimento em tribunal. Não é preciso provar culpa: basta provar um dos fundamentos previstos na lei, sendo o mais comum a separação de facto durante um ano consecutivo. É obrigatório ter advogado. Para quem vive em Albufeira, o processo corre no Juízo de Família e Menores de Portimão.$c$, $c$## Fundamentos
- Separação de facto durante um ano consecutivo.
- Alteração das faculdades mentais do outro cônjuge, há mais de um ano, que pela sua gravidade comprometa a vida em comum.
- Ausência sem notícias do outro cônjuge durante, pelo menos, um ano.
- Quaisquer outros factos que mostrem a rutura definitiva do casamento, independentemente da culpa. Por exemplo, violência doméstica, abandono ou uma relação que já não existe.

A separação de facto pode existir mesmo quando o casal continua a viver na mesma casa, mas nesse caso é mais difícil de provar.

## Como corre o processo
- A advogada apresenta a petição no juízo de família e menores.
- O juiz marca uma tentativa de conciliação. Se o casal chegar a acordo, o processo passa a divórcio por mútuo consentimento, o que encurta muito o caminho.
- Sem acordo, o outro cônjuge é notificado para contestar e segue-se a prova, com documentos e testemunhas.
- Durante o processo, o juiz pode fixar regimes provisórios para os filhos, a casa de morada de família e os alimentos.

## A partir de quando contam os efeitos
Quanto aos bens, os efeitos do divórcio contam desde a data em que a ação foi proposta. Se a separação de facto ficar provada, qualquer dos cônjuges pode pedir que contem desde a data em que deixaram de viver juntos. Isto pesa na [partilha de bens](/guias/partilha-de-bens-no-divorcio).

## Indemnização
O cônjuge que sofreu danos causados pelo outro pode pedir uma indemnização, nos termos gerais da responsabilidade civil, numa ação própria.

## Quanto tempo demora
Depende muito da oposição do outro cônjuge e da agenda do tribunal: alguns meses quando há acordo na tentativa de conciliação, um ano ou mais quando há litígio. Veja [quanto custa e quanto demora um divórcio](/guias/quanto-custa-um-divorcio).

## Quando falar com uma advogada
Antes de sair de casa ou de deixar de contribuir para as despesas, porque essas decisões podem ter consequências. Veja [preciso de advogado para me divorciar?](/guias/advogado-de-divorcio) e o guia geral do [divórcio em Portugal](/guias/divorcio-em-portugal).$c$, $c$[{"q": "Posso pedir o divórcio se ainda vivermos na mesma casa?", "a": "Pode, desde que prove a rutura definitiva do casamento. A separação de facto pode existir debaixo do mesmo teto, mas é mais difícil de provar, por isso testemunhas e documentos são importantes."}, {"q": "O meu cônjuge pode impedir o divórcio?", "a": "Não. Pode contestar os factos, mas, provado o fundamento, o tribunal decreta o divórcio. A oposição pode atrasar o processo, mas não o impede."}]$c$::jsonb, 'rascunho', 22),
  ($c$quanto-custa-um-divorcio$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Quanto custa um divórcio$c$, $c$Quanto custa e quanto demora um divórcio em Portugal$c$, $c$Custos de um divórcio em Portugal: 280 € na conservatória (625 € com partilha), taxas de justiça em tribunal, honorários de advogado, impostos e prazos habituais.$c$, $c$Guia · Família e Sucessões$c$, $c$Quanto custa e quanto demora um divórcio?$c$, $c$O divórcio por mútuo consentimento na conservatória custa 280 €, ou 625 € com a partilha e o registo dos bens do casal, e costuma ficar resolvido em semanas. O divórcio sem consentimento, em tribunal, tem custos mais altos, com taxas de justiça e honorários de advogado, e demora meses, por vezes mais de um ano. O que mais pesa no custo e no tempo é o grau de acordo entre o casal.$c$, $c$## Na conservatória
- Divórcio por mútuo consentimento: 280 €.
- Divórcio com partilha e registo dos bens do casal: 625 €.
- Prazo: semanas, se não houver filhos menores. Com filhos menores, junta-se o parecer do Ministério Público, que tem 30 dias. Veja [divórcio por mútuo consentimento](/guias/divorcio-por-mutuo-consentimento).

## Em tribunal
- Cada parte paga uma taxa de justiça fixada por lei, e pode haver outras custas no fim do processo.
- É obrigatório ter advogado.
- Prazo: alguns meses se houver acordo na tentativa de conciliação; um ano ou mais se houver litígio sobre o divórcio, os filhos ou os bens. Veja [divórcio sem consentimento](/guias/divorcio-sem-consentimento).

## Honorários de advogado
Dependem do trabalho envolvido: um acordo simples sem filhos nem imóveis é muito diferente de um divórcio litigioso com regulação das responsabilidades parentais e partilha. Após a primeira consulta, enviamos uma proposta de honorários clara, antes de começar.

## Impostos na partilha
Quem fica com um imóvel acima da sua metade paga tornas ao outro e pode ter de pagar IMT e Imposto do Selo sobre o valor que excede a sua parte. Veja [partilha de bens no divórcio](/guias/partilha-de-bens-no-divorcio).

## Apoio judiciário
Quem tem poucos rendimentos pode pedir à Segurança Social a dispensa das taxas e custos e a nomeação de um advogado. O pedido é analisado com base nos rendimentos do agregado familiar.

## O que encarece um divórcio
- Desacordo sobre os filhos ou sobre a casa.
- Bens difíceis de avaliar, como empresas, imóveis com crédito ou bens no estrangeiro.
- Atrasos na partilha, que mantêm os bens em comum durante anos.

Para uma visão de conjunto dos passos, veja [divórcio em Portugal](/guias/divorcio-em-portugal).$c$, $c$[{"q": "O divórcio pode ser gratuito?", "a": "Pode, se o casal, ou o cônjuge que o pede, tiver direito a apoio judiciário, que se pede à Segurança Social com base nos rendimentos."}, {"q": "Compensa fazer a partilha no próprio divórcio?", "a": "Muitas vezes sim: na conservatória, o divórcio com partilha e registo dos bens custa 625 € e resolve tudo num só processo. Só é possível quando há acordo sobre a divisão dos bens."}]$c$::jsonb, 'rascunho', 23),
  ($c$partilha-de-bens-no-divorcio$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Partilha de bens no divórcio$c$, $c$Partilha de bens no divórcio: regimes de bens e como dividir$c$, $c$Como se dividem os bens no divórcio: comunhão de adquiridos, comunhão geral e separação de bens, bens próprios e comuns, dívidas, tornas e inventário.$c$, $c$Guia · Família e Sucessões$c$, $c$Partilha de bens no divórcio$c$, $c$Com o divórcio, os bens comuns do casal têm de ser divididos. O que é comum depende do regime de bens: no regime mais frequente, a comunhão de adquiridos, são comuns os bens adquiridos durante o casamento, exceto os recebidos por herança ou doação. A partilha pode ser feita por acordo, na conservatória, no notário ou com advogado, ou, sem acordo, por inventário. Cada cônjuge recebe metade do valor dos bens comuns, depois de pagas as dívidas comuns.$c$, $c$## Regimes de bens
- **Comunhão de adquiridos:** é o regime de quem casou sem convenção antenupcial. São próprios os bens que cada um tinha antes de casar e os que recebeu por herança ou doação; são comuns o produto do trabalho e os bens adquiridos durante o casamento.
- **Comunhão geral:** quase todos os bens são comuns, incluindo os anteriores ao casamento. Mas, no divórcio, nenhum cônjuge pode receber mais do que receberia se tivesse casado em comunhão de adquiridos.
- **Separação de bens:** não há bens comuns. Os bens comprados pelos dois dividem-se como entre quaisquer comproprietários. É o regime obrigatório, por exemplo, de quem casa com 60 anos ou mais.

## A data que conta
Os efeitos do divórcio sobre os bens contam desde a data em que foi pedido. Se a separação de facto estiver provada, pode pedir-se que contem desde a data em que o casal deixou de viver junto. O que cada um adquiriu depois dessa data já não entra na partilha.

## Dívidas
- São comuns as dívidas contraídas pelos dois, as contraídas por um deles para os encargos normais da vida familiar e, em regra, as contraídas em proveito comum.
- A partilha não vincula os credores: o banco continua a poder cobrar a ambos até aceitar outra solução (veja [quem fica com a casa](/guias/casa-de-morada-de-familia-no-divorcio)).

## Compensações
Se dinheiro próprio de um cônjuge, por exemplo uma herança, foi usado para pagar bens comuns, há direito a compensação na partilha. O mesmo acontece no sentido inverso, quando dinheiro comum pagou bens próprios de um deles.

## Como se faz
- **Por acordo:** no próprio processo de divórcio na conservatória, ou mais tarde, na conservatória, no notário ou por documento autenticado por advogado.
- **Sem acordo:** por inventário, no tribunal ou num cartório notarial, em que se relacionam e avaliam os bens e, se necessário, se licitam.
- **Tornas:** quem fica com bens acima da sua metade paga a diferença ao outro. Quando há imóveis, pode haver IMT e Imposto do Selo sobre esse excesso.

## Quando falar com uma advogada
Antes de fazer a relação de bens, que é entregue logo no divórcio, e sempre que haja casa com crédito, empresas, bens no estrangeiro ou dúvidas sobre o que é próprio e o que é comum. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "A casa que comprei antes de casar entra na partilha?", "a": "Em comunhão de adquiridos, não: é um bem próprio. Mas se as prestações do crédito foram pagas com dinheiro comum durante o casamento, o outro cônjuge pode ter direito a uma compensação."}, {"q": "Há prazo para fazer a partilha depois do divórcio?", "a": "Não há prazo legal. Mas, enquanto a partilha não for feita, os bens continuam a ser dos dois, o que dificulta vendê-los, arrendá-los ou pedir crédito."}]$c$::jsonb, 'rascunho', 24),
  ($c$casa-de-morada-de-familia-no-divorcio$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Quem fica com a casa no divórcio$c$, $c$Casa de morada de família no divórcio: quem fica com a casa$c$, $c$Quem fica com a casa no divórcio: casa comum, casa de um só cônjuge ou arrendada, crédito habitação, filhos menores e atribuição da casa pelo tribunal.$c$, $c$Guia · Família e Sucessões$c$, $c$Quem fica com a casa no divórcio?$c$, $c$O destino da casa de morada de família tem de ficar decidido no divórcio. Sem acordo, o tribunal pode dar a casa de arrendamento a um dos cônjuges, mesmo que ela pertença só ao outro, tendo em conta as necessidades de cada um e o interesse dos filhos. Essa atribuição decide quem lá vive, não quem é dono: a propriedade da casa comum resolve-se na partilha.$c$, $c$## Três situações
- **Casa comum:** até à partilha, o casal decide quem lá vive; sem acordo, decide o tribunal. Na partilha, um pode ficar com a casa pagando tornas ao outro, ou vende-se e divide-se o valor (veja [partilha de bens no divórcio](/guias/partilha-de-bens-no-divorcio)).
- **Casa de um só dos cônjuges:** continua a ser dele, mas o tribunal pode dá-la de arrendamento ao outro, se este precisar mais dela, por exemplo por ficar a viver com os filhos.
- **Casa arrendada:** o arrendamento pode passar para o cônjuge que fica, por acordo ou por decisão do tribunal, que é comunicada ao senhorio.

## Crédito habitação
- O divórcio não altera o contrato com o banco: os dois continuam devedores.
- Se um dos cônjuges fica com a casa, pede ao banco que o outro saia do crédito. O banco analisa se quem fica consegue pagar sozinho e pode exigir garantias.
- Até lá, se as prestações deixarem de ser pagas, o banco pode exigir a dívida a qualquer um dos dois.
- O que um paga a mais do que lhe cabia depois da separação pode, em regra, ser acertado na partilha. O ideal é deixar isso escrito no acordo.

## O interesse dos filhos
O interesse dos filhos menores pesa muito. É frequente a casa ficar com o progenitor com quem os filhos vão viver, para manter a escola e as rotinas (veja [responsabilidades parentais](/guias/regulacao-responsabilidades-parentais)).

## Durante o processo
Se o divórcio for litigioso, o juiz pode decidir provisoriamente quem fica na casa enquanto o processo corre. Em situações de violência doméstica, há medidas urgentes que afastam o agressor da casa.

## Se não forem casados
As mesmas regras sobre a casa aplicam-se, em grande parte, ao fim da união de facto. Veja [separação na união de facto](/guias/separacao-uniao-de-facto).$c$, $c$[{"q": "Posso mudar a fechadura e impedir o meu cônjuge de entrar em casa?", "a": "Não deve. Enquanto não houver acordo ou decisão do tribunal, os dois têm direito a usar a casa de morada de família. Em situações de violência doméstica, há medidas urgentes que afastam o agressor."}, {"q": "Quem paga a prestação da casa depois da separação?", "a": "Perante o banco, continuam obrigados os dois. Entre o casal, o que um pagar a mais do que lhe cabia pode ser acertado na partilha."}]$c$::jsonb, 'rascunho', 25),
  ($c$regulacao-responsabilidades-parentais$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Responsabilidades parentais$c$, $c$Regulação das responsabilidades parentais: guarda e convívios$c$, $c$Como se regulam as responsabilidades parentais após a separação: decisões importantes, residência do filho, convívios, pensão de alimentos, acordo ou tribunal.$c$, $c$Guia · Família e Sucessões$c$, $c$Regulação das responsabilidades parentais (guarda dos filhos)$c$, $c$Quando os pais se separam, casados ou não, é preciso regular as responsabilidades parentais: com quem o filho vive, como são os convívios com o outro progenitor, quem decide o quê e quanto paga cada um. Pode ser feito por acordo, na conservatória ou no tribunal, ou, sem acordo, por decisão do tribunal. A lei já não fala em "guarda": fala em residência e em responsabilidades parentais, que em regra continuam a ser exercidas pelos dois pais.$c$, $c$## Quem decide o quê
- **Questões de particular importância**, como a escolha da escola, intervenções médicas não urgentes ou a mudança de residência para o estrangeiro: decidem os dois pais, em conjunto. A exceção são os casos em que isso seria contrário ao interesse do filho, por exemplo em situações de violência doméstica.
- **Atos da vida corrente**, como as rotinas do dia-a-dia: decide o progenitor com quem o filho está nesse momento.

## Residência e convívios
- A residência pode ser fixada com um dos pais, com convívios regulares com o outro, ou de forma alternada (veja [residência alternada](/guias/residencia-alternada)).
- Os convívios devem ficar concretos: fins de semana, dias a meio da semana, férias escolares, Natal, aniversários e contactos por telefone ou videochamada.

## Pensão de alimentos
O acordo fixa quanto cada um contribui para o sustento, a educação e a saúde do filho. Veja [pensão de alimentos aos filhos](/guias/pensao-de-alimentos).

## Acordo ou tribunal
- **Pais casados que se divorciam por mútuo consentimento:** o acordo faz parte do processo de divórcio (veja [divórcio por mútuo consentimento](/guias/divorcio-por-mutuo-consentimento)).
- **Pais não casados ou separados de facto:** desde 2017, podem apresentar o acordo em qualquer conservatória. O Ministério Público verifica se protege o interesse do filho.
- **Sem acordo:** o processo corre no juízo de família e menores. Para quem vive em Albufeira, é o Juízo de Família e Menores de Portimão. Há uma conferência de pais, e o juiz pode encaminhar o caso para mediação familiar ou audição técnica especializada. A criança é ouvida, tendo em conta a sua idade e maturidade.

## Alterar ou fazer cumprir
- Quando as circunstâncias mudam, como uma mudança de casa, de emprego ou novas necessidades do filho, pode pedir-se a alteração do regime.
- Se um dos pais não cumpre os convívios ou a pensão, pode pedir-se ao tribunal que imponha o cumprimento (veja [pensão de alimentos não paga](/guias/pensao-de-alimentos-nao-paga)).
- Mudar com o filho para longe exige acordo ou decisão do tribunal (veja [mudar de país com os filhos](/guias/mudar-de-pais-com-os-filhos)).$c$, $c$[{"q": "A partir de que idade o meu filho pode escolher com quem vive?", "a": "A lei não fixa uma idade a partir da qual a criança decide. O tribunal ouve-a, em regra a partir dos 12 anos ou antes se tiver maturidade para isso, e dá peso à sua opinião, mas decide segundo o seu superior interesse."}, {"q": "Pais que nunca foram casados também têm de regular as responsabilidades parentais?", "a": "Sim. As regras são as mesmas. Podem fazê-lo por acordo, na conservatória ou no tribunal, ou pedir ao tribunal que decida."}]$c$::jsonb, 'rascunho', 26),
  ($c$residencia-alternada$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Residência alternada$c$, $c$Residência alternada: como funciona e quando o tribunal a fixa$c$, $c$Residência alternada dos filhos após a separação: o que é, quando o tribunal a fixa mesmo sem acordo dos pais, ritmos habituais, pensão de alimentos e IRS.$c$, $c$Guia · Família e Sucessões$c$, $c$Residência alternada: o filho a viver com os dois pais$c$, $c$Na residência alternada, o filho vive períodos semelhantes com cada um dos pais, por exemplo uma semana com cada. Desde 2020, a lei diz expressamente que o tribunal pode fixar a residência alternada mesmo sem acordo dos pais, sempre que isso corresponda ao superior interesse da criança. Funciona melhor quando os pais vivem perto um do outro e da escola e conseguem comunicar sobre o filho.$c$, $c$## O que o tribunal avalia
- A distância entre as casas dos pais e a escola.
- A idade da criança, as suas rotinas e a ligação a cada um dos pais.
- A capacidade dos pais para cooperarem nas decisões do dia-a-dia.
- A opinião da criança, ouvida de acordo com a sua idade e maturidade.

A residência alternada não é fixada quando é contrária ao interesse da criança, por exemplo em situações de violência doméstica ou de conflito grave entre os pais.

## Ritmos habituais
- Semana a semana, com troca à sexta-feira ou ao domingo.
- Períodos mais curtos para crianças pequenas, como dois dias com cada progenitor e fins de semana alternados.
- Férias escolares divididas em partes iguais, com datas festivas alternadas de ano para ano.

## Pensão de alimentos
A residência alternada não elimina automaticamente a pensão de alimentos. Em regra, cada um suporta as despesas do tempo em que tem o filho consigo, e as despesas comuns, como escola, saúde e atividades, dividem-se em partes iguais ou na proporção dos rendimentos. Se os rendimentos dos pais forem muito diferentes, pode ser fixada uma pensão a cargo de quem ganha mais. Veja [pensão de alimentos aos filhos](/guias/pensao-de-alimentos).

## IRS e outros apoios
No IRS, o filho em residência alternada pode contar para o agregado de cada um dos pais, e as deduções com o dependente dividem-se entre os dois. O acordo deve indicar também a morada que fica a constar dos documentos do filho e quem recebe o abono de família.

## Como pedir
Por acordo, na conservatória ou no tribunal, ou num processo de regulação ou de alteração das responsabilidades parentais. Veja [regulação das responsabilidades parentais](/guias/regulacao-responsabilidades-parentais).$c$, $c$[{"q": "Com residência alternada deixa de haver pensão de alimentos?", "a": "Nem sempre. Cada um paga as despesas do tempo em que está com o filho, mas as despesas comuns dividem-se e, se os rendimentos forem muito diferentes, quem ganha mais pode ter de pagar uma pensão."}, {"q": "Uma criança pequena pode ter residência alternada?", "a": "A lei não fixa uma idade mínima. Com crianças pequenas, os tribunais tendem a adaptar o regime, com períodos mais curtos e mais frequentes com cada progenitor."}]$c$::jsonb, 'rascunho', 27),
  ($c$pensao-de-alimentos$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Pensão de alimentos aos filhos$c$, $c$Pensão de alimentos aos filhos: valor, despesas e até que idade$c$, $c$Como se calcula a pensão de alimentos aos filhos: necessidades da criança, rendimentos dos pais, despesas de saúde e educação, atualização e pagamento até aos 25 anos.$c$, $c$Guia · Família e Sucessões$c$, $c$Pensão de alimentos aos filhos: quanto e até quando$c$, $c$A pensão de alimentos é a contribuição de um dos pais para o sustento, a habitação, o vestuário, a saúde e a educação do filho, normalmente a cargo do progenitor com quem o filho não vive. Não há uma tabela legal: o valor depende das necessidades da criança e das possibilidades de cada um dos pais. A obrigação mantém-se depois dos 18 anos, até aos 25, enquanto o filho estiver a estudar ou em formação profissional.$c$, $c$## Como se fixa o valor
- **Necessidades do filho:** idade, escola, saúde, atividades e o nível de vida que tinha.
- **Possibilidades de cada um dos pais:** rendimentos, encargos e capacidade de trabalho, não só o salário declarado.
- O progenitor com quem o filho vive também contribui, com a casa e os cuidados do dia-a-dia.
- Na [residência alternada](/guias/residencia-alternada), as regras são diferentes: cada um suporta as despesas do seu tempo e as comuns dividem-se.

## O que o acordo deve prever
- O valor mensal, a data e a forma de pagamento, por exemplo por transferência bancária.
- A atualização anual, por exemplo de acordo com a inflação.
- A divisão das despesas de saúde e de educação, muitas vezes metade para cada um, contra apresentação de comprovativo.
- Como se dividem as despesas extraordinárias, como aparelhos dentários ou viagens escolares.

## Depois dos 18 anos
A pensão mantém-se até aos 25 anos se o filho estiver a completar a sua educação ou formação profissional. Deixa de ser devida se o filho interromper livremente os estudos ou se quem paga provar que a exigência deixou de ser razoável.

## Alterar o valor
Se os rendimentos ou as necessidades mudarem de forma significativa, pode pedir-se a alteração, por acordo ou ao tribunal. Até haver nova decisão, mantém-se o valor fixado.

## Se não for paga
O tribunal pode ordenar o desconto direto no salário e, em certos casos, o Estado adianta a pensão. Veja [pensão de alimentos não paga](/guias/pensao-de-alimentos-nao-paga).

## Onde se fixa
No acordo de [regulação das responsabilidades parentais](/guias/regulacao-responsabilidades-parentais), homologado na conservatória ou no tribunal, ou por decisão do tribunal.$c$, $c$[{"q": "Há um valor mínimo de pensão de alimentos?", "a": "A lei não fixa um mínimo. Mesmo quando o progenitor tem rendimentos baixos, os tribunais tendem a fixar uma pensão, ainda que reduzida, porque o sustento dos filhos é uma obrigação prioritária."}, {"q": "Se eu perder o emprego, posso deixar de pagar?", "a": "Não por decisão própria. A pensão continua devida até ser alterada por acordo homologado ou pelo tribunal. Deve pedir a alteração logo que a sua situação mude."}]$c$::jsonb, 'rascunho', 28),
  ($c$pensao-de-alimentos-nao-paga$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Pensão de alimentos não paga$c$, $c$Pensão de alimentos em atraso: o que fazer quando não é paga$c$, $c$O que fazer quando o pai ou a mãe não paga a pensão de alimentos: incumprimento, desconto no salário, execução, Fundo de Garantia e crime de violação de alimentos.$c$, $c$Guia · Família e Sucessões$c$, $c$Pensão de alimentos não paga: o que pode fazer$c$, $c$Se o outro progenitor não paga a pensão de alimentos, pode pedir ao tribunal que a cobre, incluindo os valores em atraso. O meio mais eficaz é, muitas vezes, o desconto direto no salário, na pensão ou noutros rendimentos de quem deve. Quando não é possível cobrar e o agregado da criança tem rendimentos baixos, o Estado pode adiantar a pensão através do Fundo de Garantia de Alimentos Devidos a Menores. A falta de pagamento pode ainda ser crime.$c$, $c$## Primeiros passos
- Reúna o acordo ou a sentença que fixou a pensão e os comprovativos do que foi e do que não foi pago.
- Uma interpelação escrita pode resolver atrasos pontuais. Se não resultar, não deixe acumular meses em dívida.

## Incumprimento no tribunal
- Pede-se no tribunal que fixou a pensão, ou no da residência da criança. O devedor é chamado a pagar e pode ser condenado em multa e indemnização.
- **Desconto no salário:** o tribunal pode ordenar à entidade patronal, à Segurança Social ou a quem paga rendimentos ao devedor que desconte a pensão e a entregue diretamente.
- **Execução:** quando não há rendimentos a descontar, podem penhorar-se contas e outros bens.

## Fundo de Garantia de Alimentos Devidos a Menores
- Pode ser pedido quando o devedor não paga e não é possível cobrar pelo desconto nos rendimentos.
- O agregado da criança tem de ter rendimentos baixos: por pessoa, não superiores ao valor do IAS (537,13 € em 2026).
- O tribunal fixa o valor, até ao limite de um IAS por mês por cada devedor. Paga a Segurança Social, que depois exige o reembolso ao devedor.
- O Fundo paga a partir do mês seguinte à decisão do tribunal. Os meses anteriores continuam a ser exigidos ao devedor.

## Crime de violação da obrigação de alimentos
Quem, podendo pagar, não paga a pensão nos dois meses seguintes ao vencimento comete um crime. O processo depende de queixa e pode levar a multa ou, nos casos mais graves, a pena de prisão.

## Se quem deve vive no estrangeiro
Há instrumentos europeus e internacionais para cobrar pensões noutros países. Com o acordo ou a sentença portuguesa, o pedido segue através das autoridades centrais.

## Veja também
[Pensão de alimentos aos filhos](/guias/pensao-de-alimentos) e [regulação das responsabilidades parentais](/guias/regulacao-responsabilidades-parentais).$c$, $c$[{"q": "Posso impedir as visitas se o outro progenitor não pagar a pensão?", "a": "Não. A pensão de alimentos e os convívios são obrigações independentes. Impedir os convívios pode ser considerado incumprimento da sua parte."}, {"q": "O Fundo de Garantia paga os meses em atraso?", "a": "Não. O Fundo paga a partir do mês seguinte à decisão do tribunal que o manda pagar. Os meses anteriores continuam a ser exigidos ao devedor."}]$c$::jsonb, 'rascunho', 29),
  ($c$mudar-de-pais-com-os-filhos$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Mudar de país com os filhos$c$, $c$Mudar de país ou de cidade com os filhos após a separação$c$, $c$Pode mudar-se para outro país ou cidade com o seu filho sem autorização do outro progenitor? Acordo, tribunal, rapto parental e Convenção da Haia.$c$, $c$Guia · Família e Sucessões$c$, $c$Mudar de país com os filhos depois da separação$c$, $c$Mudar a residência de um filho para o estrangeiro é uma questão de particular importância: exige o acordo dos dois pais ou uma decisão do tribunal. O mesmo pode acontecer com uma mudança para uma cidade distante que torne impraticável o regime de convívios. Levar a criança para outro país sem esse acordo pode ser considerado rapto parental internacional e levar ao seu regresso imediato, ao abrigo da Convenção da Haia. No Algarve, com tantas famílias internacionais, esta questão surge com frequência.$c$, $c$## Antes de mudar
- Fale com o outro progenitor e proponha um novo regime de convívios: férias mais longas, videochamadas regulares e divisão das viagens e dos seus custos.
- Ponha o acordo por escrito e peça a alteração da [regulação das responsabilidades parentais](/guias/regulacao-responsabilidades-parentais).
- Sem acordo, peça ao tribunal que decida antes de mudar.

## Como decide o tribunal
O critério é o superior interesse da criança. O tribunal pondera os motivos da mudança, como emprego ou apoio familiar, a ligação da criança a cada um dos pais, a escola e a língua, e se os convívios com o progenitor que fica são viáveis.

## Rapto parental internacional
- Se uma criança for levada ou retida noutro país sem autorização, o progenitor pode pedir o seu regresso ao abrigo da Convenção da Haia de 1980 e, entre países da União Europeia, do Regulamento Bruxelas II-B.
- Em Portugal, o pedido faz-se através da Autoridade Central, a Direção-Geral de Reinserção e Serviços Prisionais.
- O tempo conta: se o pedido for feito mais de um ano depois, o tribunal pode recusar o regresso se a criança já estiver integrada no novo país.
- Levar ou reter a criança contra uma decisão sobre a sua residência pode ainda constituir crime.

## Viagens de férias
As férias no estrangeiro devem ficar previstas no acordo: aviso prévio, datas, destino e quem guarda os documentos da criança. Evita conflitos e dúvidas nas fronteiras.

## Casais estrangeiros
Se um dos pais quer regressar ao país de origem, convém ver também [divórcio de estrangeiros em Portugal](/guias/divorcio-de-estrangeiros-em-portugal), porque a competência dos tribunais depende da residência habitual da criança.$c$, $c$[{"q": "Posso mudar-me com o meu filho para outra cidade em Portugal?", "a": "Se a mudança tornar impraticável o regime de convívios ou implicar mudar de escola, deve haver acordo do outro progenitor ou decisão do tribunal. Mudanças que não afetam os convívios, em regra, não precisam."}, {"q": "O outro progenitor levou o meu filho para fora de Portugal. O que faço?", "a": "Aja de imediato: contacte uma advogada e a Autoridade Central, a Direção-Geral de Reinserção e Serviços Prisionais, para pedir o regresso ao abrigo da Convenção da Haia. Os pedidos feitos no primeiro ano têm mais força."}]$c$::jsonb, 'rascunho', 30),
  ($c$pensao-de-alimentos-ex-conjuge$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Pensão de alimentos ao ex-cônjuge$c$, $c$Pensão de alimentos ao ex-cônjuge: quando é devida e quanto$c$, $c$Quando há direito a pensão de alimentos do ex-marido ou da ex-mulher depois do divórcio, como se fixa o valor, quanto tempo dura e quando termina.$c$, $c$Guia · Família e Sucessões$c$, $c$Pensão de alimentos entre ex-cônjuges$c$, $c$Depois do divórcio, a regra é que cada um deve prover à sua subsistência. A pensão de alimentos ao ex-cônjuge é a exceção: só é devida a quem precisa dela e não consegue sustentar-se, e quando o outro tem meios para pagar. Não serve para manter o nível de vida que o casal tinha. Os alimentos aos filhos têm sempre prioridade.$c$, $c$## O que o tribunal tem em conta
- A duração do casamento e a colaboração de cada um para a economia do casal.
- A idade, o estado de saúde, as qualificações profissionais e as possibilidades de emprego.
- O tempo que terá de dedicar aos filhos comuns.
- Os rendimentos de cada um e um eventual novo casamento ou união de facto.

## Quanto tempo dura
A lei não fixa um prazo, mas a pensão é muitas vezes temporária, para dar tempo a quem a recebe de reorganizar a vida, voltar a trabalhar ou concluir uma formação. Pode ser negada por razões manifestas de equidade.

## Quando termina
- Novo casamento ou união de facto de quem a recebe.
- Quando quem a recebe deixa de precisar dela, ou quem paga deixa de poder pagar.
- Por comportamento moral de quem a recebe que o torne indigno do benefício.

## Compensação por dedicação à família
Diferente da pensão: o cônjuge que contribuiu de forma consideravelmente superior para os encargos da vida familiar, por exemplo deixando de trabalhar ou abdicando da carreira para cuidar da casa e dos filhos, pode ter direito a uma compensação. Em regra, é exigida no momento da [partilha de bens](/guias/partilha-de-bens-no-divorcio).

## Onde se fixa
No divórcio por mútuo consentimento, o acordo sobre alimentos entre os cônjuges é um dos documentos obrigatórios (veja [divórcio por mútuo consentimento](/guias/divorcio-por-mutuo-consentimento)). Sem acordo, decide o tribunal.$c$, $c$[{"q": "Tenho direito a pensão se deixei de trabalhar para cuidar dos filhos?", "a": "Pode ter, se não conseguir sustentar-se. Além disso, pode ter direito a uma compensação pelo contributo consideravelmente superior que deu à vida familiar, exigida em regra na partilha."}, {"q": "A pensão ao ex-cônjuge acaba se ele voltar a casar?", "a": "Sim. Acaba com novo casamento ou união de facto de quem a recebe, e pode terminar também se deixar de precisar dela."}]$c$::jsonb, 'rascunho', 31),
  ($c$separacao-uniao-de-facto$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Separação na união de facto$c$, $c$Separação na união de facto: casa, bens, filhos e direitos$c$, $c$O que acontece quando termina uma união de facto: não há divórcio, mas há casa de morada de família, bens em compropriedade, filhos e pensão de alimentos.$c$, $c$Guia · Família e Sucessões$c$, $c$Fim da união de facto: o que fica decidido e como$c$, $c$A união de facto termina pela vontade de um dos membros, sem divórcio nem processo na conservatória. Mas a separação levanta as mesmas questões práticas: quem fica com a casa, como se dividem os bens comprados em conjunto e, havendo filhos, a regulação das responsabilidades parentais. A grande diferença é que não há regime de bens: o que foi comprado pelos dois pertence aos dois, nas proporções que constarem da compra.$c$, $c$## Como termina
- Por vontade de um dos dois, por casamento de um deles ou por morte.
- Não é preciso processo. Só é necessária uma declaração judicial da dissolução quando se quer exercer direitos que dela dependam.
- Convém atualizar a morada fiscal e deixar de entregar o IRS em conjunto.

## A casa
Aplicam-se, em grande parte, as regras do divórcio: o tribunal pode atribuir a casa de morada de família a um dos dois, seja comum, de um só deles ou arrendada, tendo em conta as necessidades de cada um e o interesse dos filhos. Veja [quem fica com a casa](/guias/casa-de-morada-de-familia-no-divorcio).

## Os bens
- Os bens comprados pelos dois são de ambos, nas quotas que constarem da escritura ou, na falta de indicação, em partes iguais. Sem acordo, divide-se por uma ação de divisão de coisa comum.
- O crédito habitação continua a ser dos dois perante o banco.
- Se um pagou bens que ficaram só em nome do outro, pode ter direito a ser restituído, consoante as circunstâncias.

## Os filhos
As regras são as mesmas dos pais casados. O acordo de responsabilidades parentais pode ser apresentado em qualquer conservatória ou no tribunal. Veja [regulação das responsabilidades parentais](/guias/regulacao-responsabilidades-parentais) e [pensão de alimentos aos filhos](/guias/pensao-de-alimentos).

## Alimentos entre ex-companheiros
Ao contrário do que acontece no casamento, não há direito a pensão de alimentos entre ex-unidos de facto.

## Herança
Com a separação, perdem-se os direitos que a união de facto dá em caso de morte. Veja [união de facto e herança](/guias/uniao-de-facto-e-heranca).$c$, $c$[{"q": "Temos de ir à conservatória para terminar a união de facto?", "a": "Não. A união de facto termina quando um dos dois decide pôr-lhe fim. Só é preciso uma declaração judicial se for necessária para exercer algum direito que dependa da dissolução."}, {"q": "O meu ex-companheiro tem de me pagar pensão de alimentos?", "a": "A si, não: entre ex-unidos de facto não há direito a alimentos. Aos filhos comuns, sim, nos mesmos termos que entre pais casados."}]$c$::jsonb, 'rascunho', 32),
  ($c$divorcio-de-estrangeiros-em-portugal$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Divórcio de estrangeiros em Portugal$c$, $c$Divórcio de estrangeiros em Portugal: tribunal e lei aplicável$c$, $c$Divórcio quando um ou ambos os cônjuges são estrangeiros ou casaram fora de Portugal: onde pedir, que lei se aplica, bens do casal e reconhecimento.$c$, $c$Guia · Família e Sucessões$c$, $c$Divórcio de estrangeiros e casamentos internacionais em Portugal$c$, $c$Quem vive em Portugal pode, em regra, divorciar-se em Portugal, mesmo que seja estrangeiro ou tenha casado noutro país. Na União Europeia, a competência dos tribunais depende sobretudo da residência habitual, e o casal pode escolher a lei aplicável ao divórcio. Sem escolha, aplica-se em regra a lei do país onde os dois vivem. Mas a lei que rege os bens do casal pode ser outra, o que muda a partilha.$c$, $c$## Onde se pode pedir
Pelas regras europeias, os tribunais portugueses podem decidir o divórcio, entre outros casos, quando os dois cônjuges têm residência habitual em Portugal, quando esta foi a sua última residência comum e um deles ainda cá vive, ou quando é cá que reside o outro cônjuge. Um casal britânico, alemão ou francês que vive no Algarve pode, por isso, divorciar-se em Portugal.

## Que lei se aplica ao divórcio
- Portugal aplica o Regulamento Roma III. O casal pode escolher, por escrito, a lei do país onde vive, da última residência comum, da nacionalidade de um deles ou do tribunal.
- Sem escolha, aplica-se em regra a lei da residência habitual comum no momento em que o processo começa. Para quem vive no Algarve, é normalmente a lei portuguesa.

## Que lei se aplica aos bens
- Casamentos celebrados a partir de 29 de janeiro de 2019: aplica-se a lei escolhida pelo casal ou, na falta de escolha, em regra a da primeira residência habitual comum depois do casamento.
- Casamentos anteriores: depende, em regra, da nacionalidade comum ou da residência habitual comum ao tempo do casamento.
- Um casal que casou noutro país e se mudou depois para Portugal pode ter os bens regidos pela lei desse país. Convém confirmar antes de fazer a [partilha de bens](/guias/partilha-de-bens-no-divorcio).

## Documentos
É preciso a certidão de casamento, em regra apostilada e traduzida. Se um dos cônjuges for português, o casamento celebrado no estrangeiro tem de estar primeiro transcrito no registo civil português.

## Reconhecimento
- Um divórcio decretado em Portugal é reconhecido nos outros países da União Europeia sem processo especial.
- Um divórcio decretado fora da União Europeia tem, em regra, de ser revisto e confirmado por um Tribunal da Relação para produzir efeitos em Portugal, por exemplo para atualizar o registo ou vender um imóvel.

## Filhos
A competência para regular as responsabilidades parentais depende, em regra, da residência habitual da criança. Veja [mudar de país com os filhos](/guias/mudar-de-pais-com-os-filhos).

## Atendimento noutras línguas
Atendemos em português, inglês e francês, presencialmente em Albufeira ou por videochamada. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Somos estrangeiros, casámos no nosso país e vivemos no Algarve. Podemos divorciar-nos em Portugal?", "a": "Em regra, sim: a residência habitual em Portugal permite pedir cá o divórcio e, sem escolha de lei, aplica-se a lei portuguesa ao divórcio. O regime dos bens, porém, pode ser regido por outra lei, o que convém analisar antes da partilha."}, {"q": "Podemos escolher a lei que se aplica ao nosso divórcio?", "a": "Sim. O Regulamento Roma III permite escolher por escrito, por exemplo, a lei da nacionalidade de um de vocês ou a do país onde vivem. A escolha deve ser feita com aconselhamento, porque muda as regras do divórcio."}]$c$::jsonb, 'rascunho', 33),
  ($c$advogado-de-divorcio$c$, 'pt', 'guia', 'familia-e-sucessoes/divorcio-e-filhos', 'Albufeira', $c$Preciso de advogado para o divórcio?$c$, $c$Preciso de advogado para me divorciar? Quando compensa$c$, $c$Quando é obrigatório e quando compensa ter advogado num divórcio: mútuo consentimento, divórcio sem consentimento, filhos, casa, partilha e honorários.$c$, $c$Guia · Família e Sucessões$c$, $c$Preciso de advogado para me divorciar?$c$, $c$No divórcio por mútuo consentimento na conservatória, o advogado não é obrigatório. No divórcio sem consentimento, em tribunal, é. Mesmo havendo acordo, o advogado compensa quando há filhos menores, casa com crédito habitação, empresas ou vários bens, ou quando um dos cônjuges vive no estrangeiro: um acordo mal redigido pode custar mais tarde muito mais do que a consulta.$c$, $c$## O que faz um advogado num divórcio
- Explica as opções e as consequências antes de qualquer decisão, incluindo sair de casa.
- Redige os acordos sobre os filhos, a casa e os alimentos, para que sejam claros e possam ser cumpridos (veja [responsabilidades parentais](/guias/regulacao-responsabilidades-parentais)).
- Faz a relação de bens e prepara a [partilha](/guias/partilha-de-bens-no-divorcio), incluindo compensações e tornas.
- Negoceia com o outro cônjuge ou com o seu advogado.
- Representa-o no [divórcio sem consentimento](/guias/divorcio-sem-consentimento), no inventário e nos processos sobre os filhos.

## Quando compensa mais
- Filhos menores, sobretudo se um dos pais quer mudar de cidade ou de país.
- Casa com crédito habitação, empresas ou bens no estrangeiro.
- Um dos cônjuges é estrangeiro ou vive fora de Portugal (veja [divórcio de estrangeiros](/guias/divorcio-de-estrangeiros-em-portugal)).
- Desequilíbrio entre os dois, por exemplo quando um deixou de trabalhar para cuidar da família.
- Violência doméstica: há medidas urgentes de proteção.

## Honorários
Dependem do trabalho envolvido e de haver ou não litígio. Após a primeira consulta, enviamos uma proposta de honorários clara, antes de começar. Veja [quanto custa e quanto demora um divórcio](/guias/quanto-custa-um-divorcio).

## Quando falar connosco
O mais cedo possível, idealmente antes de assinar qualquer acordo ou de sair de casa. Para os passos do processo, veja [divórcio em Portugal](/guias/divorcio-em-portugal). Atendemos presencialmente em Albufeira ou por videochamada, em português, inglês e francês. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Um só advogado pode tratar do divórcio dos dois?", "a": "Num divórcio por mútuo consentimento sem conflito, é comum um advogado preparar os acordos para o casal. Se surgir desacordo, cada cônjuge deve ter o seu advogado."}, {"q": "Atendem pessoas que vivem fora de Portugal?", "a": "Sim. As consultas podem ser feitas por videochamada e, com procuração, a advogada trata dos passos em Portugal."}]$c$::jsonb, 'rascunho', 34)
on conflict (lang, slug) do nothing;
