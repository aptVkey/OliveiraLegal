-- Guias de Família e Sucessões (rascunho): o percurso de quem trata de uma herança ou planeia a sua sucessão,
-- uma página por pergunta. Revistos e publicados pela sócia em Backoffice → Páginas do site.
-- A página de serviço Família e Sucessões passa a ter o tema 'familia-e-sucessoes', que a liga aos guias.
-- Não altera páginas que já existam com o mesmo endereço.
update public.site_pages set topic = 'familia-e-sucessoes' where slug = 'familia-e-sucessoes' and lang = 'pt' and topic is null;

insert into public.site_pages (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort) values
  ($c$o-que-fazer-quando-alguem-morre$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$O que fazer após a morte de um familiar$c$, $c$O que fazer após a morte de um familiar: passos legais e prazos$c$, $c$Os passos legais depois de um falecimento em Portugal: certidão de óbito, participação às Finanças, habilitação de herdeiros, contas bancárias e partilha.$c$, $c$Guia · Família e Sucessões$c$, $c$O que fazer após a morte de um familiar: passos legais e prazos$c$, $c$Depois de um falecimento, há um prazo que não pode falhar: a participação do óbito às Finanças, até ao fim do terceiro mês seguinte ao da morte. Os restantes passos seguem uma ordem lógica: obter a certidão de óbito, saber se há testamento, fazer a habilitação de herdeiros, identificar os bens e as dívidas e, por fim, fazer a partilha. Este guia explica cada fase e liga para as respostas detalhadas.$c$, $c$## 1. Primeiros dias
- O óbito é registado na Conservatória do Registo Civil, em regra pela agência funerária. Peça a certidão de óbito: vai ser precisa em quase todos os passos.
- Na Segurança Social, a família pode ter direito ao subsídio por morte, ao reembolso das despesas de funeral e, se for o caso, à pensão de sobrevivência.

## 2. Saber se há testamento
Pode pedir uma certidão que indica se a pessoa deixou testamento ou escritura de doação. O testamento muda quem herda e em que proporção (veja [legítima e quota disponível](/guias/legitima-e-quota-disponivel)).

## 3. Participação às Finanças (prazo legal)
O cabeça de casal tem de comunicar o óbito e relacionar os bens às Finanças até ao fim do terceiro mês seguinte ao da morte, mesmo que ninguém pague imposto. Explicamos em [participação do óbito às Finanças](/guias/participacao-obito-financas).

## 4. Habilitação de herdeiros
É o documento que prova quem são os herdeiros. É pedido por bancos, conservatórias e seguradoras. Veja [habilitação de herdeiros](/guias/habilitacao-de-herdeiros).

## 5. Bens, contas e dívidas
Identifique imóveis, contas, veículos, seguros e dívidas. O Banco de Portugal informa gratuitamente em que bancos o falecido tinha contas (veja [contas bancárias do falecido](/guias/contas-bancarias-do-falecido)). Se as dívidas forem maiores do que os bens, leia [herança com dívidas](/guias/heranca-com-dividas) antes de aceitar.

## 6. Partilha
Enquanto não há partilha, os bens pertencem a todos os herdeiros em conjunto e são geridos pelo [cabeça de casal](/guias/cabeca-de-casal). A partilha pode ser feita por acordo ou, sem acordo, por inventário (veja [partilha de herança](/guias/partilha-de-heranca)).

## Quando falar com uma advogada
Quando há testamento, herdeiros menores ou a viver no estrangeiro, imóveis, empresas, dívidas ou desacordo entre a família. Veja [preciso de advogado para tratar de uma herança?](/guias/advogado-de-herancas) e a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Qual é o prazo mais importante depois de uma morte?", "a": "A participação do óbito às Finanças, até ao fim do terceiro mês seguinte ao da morte. A habilitação de herdeiros e a partilha não têm um prazo legal fixo, mas convém não as adiar."}, {"q": "Quem trata destes passos?", "a": "Em regra, o cabeça de casal, que é normalmente o cônjuge sobrevivo ou, na falta dele, o herdeiro mais próximo. Pode ser representado por advogado."}]$c$::jsonb, 'rascunho', 1),
  ($c$participacao-obito-financas$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Participação do óbito às Finanças$c$, $c$Participação do óbito às Finanças: prazo, bens a declarar e multas$c$, $c$Como fazer a participação do óbito às Finanças (Modelo 1 do Imposto do Selo): prazo de três meses, quem a entrega, bens a relacionar e o que acontece se falhar.$c$, $c$Guia · Família e Sucessões$c$, $c$Participação do óbito às Finanças: prazo e como fazer$c$, $c$O cabeça de casal tem de entregar às Finanças a participação do óbito (Modelo 1 do Imposto do Selo) até ao fim do terceiro mês seguinte ao da morte. Na participação identificam-se os herdeiros e relacionam-se os bens. A obrigação existe mesmo quando todos os herdeiros estão isentos de imposto, como o cônjuge e os filhos.$c$, $c$## Quem entrega e quando
- Entrega o cabeça de casal (veja [quem é o cabeça de casal](/guias/cabeca-de-casal)), num serviço de Finanças ou no Portal das Finanças.
- Prazo: até ao fim do terceiro mês seguinte ao do óbito. Por exemplo, num falecimento em março, o prazo termina a 30 de junho.
- Com motivo justificado, o chefe do serviço de Finanças pode prorrogar o prazo até 60 dias.

## O que se declara
- Identificação do falecido e de todos os herdeiros e legatários.
- Bens: imóveis, depósitos bancários, veículos, participações em empresas, créditos e outros valores.
- Dívidas e encargos da herança.
- Documentos: certidão de óbito, testamento (se houver) e, consoante os casos, a habilitação de herdeiros.

## Para que serve
- Calcula o [Imposto do Selo](/guias/imposto-do-selo-na-heranca) devido pelos herdeiros que não estão isentos.
- Atribui um número fiscal à herança indivisa, que passa a receber, por exemplo, as notas de cobrança do IMI dos imóveis.
- Permite obter o documento que os bancos pedem para desbloquear as contas.

## Se o prazo falhar
A entrega fora do prazo dá lugar a coima. Mesmo que já tenha passado o prazo, entregue a participação logo que possível: sem ela, as contas e os imóveis ficam por regularizar.

## Outras obrigações fiscais
Os rendimentos do falecido no ano da morte também têm de ser declarados no IRS do ano seguinte.

## Quando falar com uma advogada
Quando há muitos bens, imóveis, empresas, bens no estrangeiro ou herdeiros que pagam imposto. Uma relação de bens bem feita evita correções e atrasos na partilha. Veja [quando compensa ter advogado](/guias/advogado-de-herancas).$c$, $c$[{"q": "Se todos os herdeiros forem isentos, tenho de fazer a participação?", "a": "Sim. A isenção do cônjuge, filhos e pais não dispensa a participação, que é obrigatória em todas as heranças com bens."}, {"q": "Posso fazer a participação sem a habilitação de herdeiros?", "a": "Sim, a participação identifica os herdeiros. Mas a habilitação vai ser necessária logo a seguir para bancos, registos e partilha, por isso é comum tratar das duas em paralelo."}]$c$::jsonb, 'rascunho', 2),
  ($c$habilitacao-de-herdeiros$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Habilitação de herdeiros$c$, $c$Habilitação de herdeiros: o que é, onde se faz e quanto custa$c$, $c$A habilitação de herdeiros explicada: para que serve, onde se faz (notário ou Balcão das Heranças), documentos necessários, custos e prazos.$c$, $c$Guia · Família e Sucessões$c$, $c$Habilitação de herdeiros: o que é, onde se faz e quanto custa$c$, $c$A habilitação de herdeiros é o documento que declara oficialmente quem são os herdeiros de uma pessoa falecida. Pode ser feita num cartório notarial ou no Balcão das Heranças das conservatórias, onde o procedimento simplificado custa a partir de cerca de 150 €. Não tem prazo legal, mas é pedida por bancos, conservatórias e seguradoras, por isso é normalmente um dos primeiros passos.$c$, $c$## Para que serve
- Desbloquear e movimentar as [contas bancárias do falecido](/guias/contas-bancarias-do-falecido).
- Registar os imóveis em nome dos herdeiros.
- Receber seguros, créditos ou reembolsos.
- Preparar a [partilha da herança](/guias/partilha-de-heranca).

## Onde se faz
- **Cartório notarial**: por escritura pública. O preço é livre e varia de notário para notário.
- **Balcão das Heranças** (conservatórias do registo): procedimento simplificado, com preços tabelados. Pode incluir logo o registo dos bens e, havendo acordo, a partilha.

## Como funciona
O cabeça de casal (ou, no notário, três pessoas que conheçam a família) declara quem são os herdeiros e que não há outros com melhor direito. O notário ou o conservador confere os documentos e emite a habilitação, que pode ser usada em qualquer entidade.

## Documentos habituais
- Certidão de óbito.
- Certidões de nascimento dos herdeiros e, se for o caso, de casamento.
- Testamento ou certidão que indique se existe testamento.
- Identificação e números fiscais dos herdeiros.
- Se houver bens a registar, a identificação dos imóveis (artigos matriciais e descrições prediais).

## Quando falar com uma advogada
Quando há testamento, filhos de relações diferentes, herdeiros que já morreram (e são substituídos pelos filhos), herdeiros a viver no estrangeiro ou dúvidas sobre quem herda. Veja [quem são os herdeiros](/guias/quem-sao-os-herdeiros).$c$, $c$[{"q": "A habilitação de herdeiros tem prazo?", "a": "Não tem prazo legal. Mas sem ela não se consegue movimentar contas nem registar imóveis, por isso convém fazê-la cedo."}, {"q": "Um herdeiro que vive no estrangeiro tem de estar presente?", "a": "Não necessariamente. A habilitação pode ser feita por outro herdeiro ou pelo cabeça de casal, e os herdeiros no estrangeiro podem ser representados por advogado com procuração."}]$c$::jsonb, 'rascunho', 3),
  ($c$contas-bancarias-do-falecido$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Contas bancárias do falecido$c$, $c$Contas bancárias do falecido: como saber onde estão e desbloquear$c$, $c$Como descobrir as contas do falecido através do Banco de Portugal, que documentos o banco pede aos herdeiros e porque é que as contas ficam bloqueadas.$c$, $c$Guia · Família e Sucessões$c$, $c$Contas bancárias do falecido: como saber onde estão e como desbloquear$c$, $c$Quando o banco sabe do falecimento, a parte do falecido nas contas fica bloqueada até os herdeiros apresentarem os documentos. Para saber em que bancos a pessoa tinha contas, qualquer herdeiro pode pedir gratuitamente essa informação ao Banco de Portugal. Para movimentar o dinheiro, os bancos pedem em regra a certidão de óbito, a habilitação de herdeiros e o comprovativo da situação no Imposto do Selo.$c$, $c$## Descobrir as contas
O Banco de Portugal tem uma base de dados com as contas abertas em Portugal. Com a certidão de óbito, a habilitação de herdeiros e a sua identificação, um herdeiro pode pedir a lista de bancos onde o falecido tinha contas. O pedido é gratuito e pode ser feito online.

## O que o banco pede
- Certidão de óbito.
- [Habilitação de herdeiros](/guias/habilitacao-de-herdeiros).
- Comprovativo da [participação às Finanças](/guias/participacao-obito-financas) e do pagamento ou isenção do Imposto do Selo.
- Identificação de todos os herdeiros e, normalmente, a assinatura de todos para levantar ou transferir o dinheiro.

## Contas conjuntas
Se a conta tinha outros titulares, só a parte do falecido entra na herança. O banco pode bloquear essa parte até os herdeiros se habilitarem.

## Despesas do funeral
Os bancos costumam permitir o pagamento das despesas do funeral a partir da conta do falecido, mediante a apresentação das faturas.

## Cuidados
- Não movimente a conta do falecido com cartões ou acessos online depois da morte: pode ser considerado aceitação da herança e gerar conflitos com os outros herdeiros.
- Se suspeitar que a herança tem dívidas, leia primeiro [herança com dívidas](/guias/heranca-com-dividas).

## Quando falar com uma advogada
Quando o banco recusa ou atrasa a libertação dos fundos, quando há herdeiros no estrangeiro ou quando os herdeiros não se entendem. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "O cônjuge pode continuar a usar a conta conjunta?", "a": "Pode movimentar a sua parte, mas a parte do falecido pertence à herança. Movimentar a totalidade sem acordo dos herdeiros pode gerar conflitos e responsabilidade na partilha."}, {"q": "Quanto tempo demora a desbloquear uma conta?", "a": "Depende sobretudo de os documentos estarem completos, em especial a habilitação e a situação no Imposto do Selo. Com tudo em ordem, o banco costuma resolver em poucas semanas."}]$c$::jsonb, 'rascunho', 4),
  ($c$cabeca-de-casal$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Cabeça de casal$c$, $c$Cabeça de casal: quem é, o que pode fazer e que contas presta$c$, $c$Quem é o cabeça de casal numa herança, que poderes e deveres tem, quando presta contas aos outros herdeiros e como pode ser substituído.$c$, $c$Guia · Família e Sucessões$c$, $c$Cabeça de casal: quem é e o que deve fazer$c$, $c$O cabeça de casal é a pessoa que administra a herança até à partilha. Em regra é o cônjuge sobrevivo; na falta dele, o testamenteiro ou o herdeiro mais próximo. Trata da participação às Finanças, gere os bens, recebe rendas e paga despesas correntes, e tem de prestar contas aos outros herdeiros todos os anos.$c$, $c$## Quem é
A lei define uma ordem:
1. O cônjuge sobrevivo, não separado judicialmente de pessoas e bens, se for herdeiro ou tiver meação nos bens.
2. O testamenteiro, se o testamento o indicar.
3. Os parentes que sejam herdeiros, preferindo os de grau mais próximo e, entre estes, os que viviam com o falecido.

Os herdeiros podem, por acordo, escolher outra pessoa.

## O que faz
- Entrega a [participação do óbito às Finanças](/guias/participacao-obito-financas).
- Administra os bens: conserva os imóveis, recebe rendas e paga despesas como o IMI, o condomínio ou os seguros.
- Pode cobrar dívidas a favor da herança e vender frutos ou bens que se deteriorem.
- Não pode vender imóveis nem tomar decisões importantes sem o acordo dos outros herdeiros.

## Prestação de contas
O cabeça de casal tem de prestar contas anualmente aos outros herdeiros: o que recebeu, o que pagou e o saldo. Se não o fizer, os herdeiros podem exigi-las em tribunal.

## Substituição
Pode ser removido, por exemplo, se esconder bens, administrar mal ou não cumprir os deveres. Pode também pedir escusa do cargo em certos casos, como idade avançada ou doença.

## Quando falar com uma advogada
Quando há desconfiança sobre a gestão dos bens, contas por prestar ou um imóvel ocupado só por um herdeiro. Estes conflitos resolvem-se melhor cedo, antes da partilha (veja [herdeiros não se entendem](/guias/herdeiros-nao-se-entendem-inventario)).$c$, $c$[{"q": "O cabeça de casal pode vender a casa da herança?", "a": "Não sozinho. A venda de imóveis da herança antes da partilha exige o acordo de todos os herdeiros."}, {"q": "O cabeça de casal recebe alguma coisa pelo cargo?", "a": "Em regra, o cargo é gratuito, mas o cabeça de casal tem direito a ser reembolsado das despesas que fizer com a administração da herança."}]$c$::jsonb, 'rascunho', 5),
  ($c$quem-sao-os-herdeiros$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Quem são os herdeiros$c$, $c$Quem herda quando não há testamento: a ordem dos herdeiros$c$, $c$Quem herda em Portugal quando não há testamento: cônjuge e filhos, pais, irmãos e sobrinhos, outros familiares e o Estado. Com exemplos de divisão.$c$, $c$Guia · Família e Sucessões$c$, $c$Quem herda quando não há testamento$c$, $c$Sem testamento, a lei chama os herdeiros por esta ordem: primeiro o cônjuge e os filhos (ou netos); se não houver filhos, o cônjuge e os pais (ou avós); depois os irmãos e sobrinhos; depois os outros familiares até ao quarto grau; e, na falta de todos, o Estado. Cada grupo só herda se não existir ninguém do grupo anterior.$c$, $c$## A ordem legal
1. **Cônjuge e descendentes** (filhos e, no lugar de um filho que já morreu, os netos).
2. **Cônjuge e ascendentes** (pais e, na falta deles, avós), quando não há descendentes.
3. **Irmãos e os seus descendentes** (sobrinhos).
4. **Outros familiares** até ao quarto grau, como tios e primos direitos.
5. **O Estado**.

## Como se divide: exemplos
- **Cônjuge e filhos**: divide-se em partes iguais, mas o cônjuge recebe pelo menos um quarto. Com dois filhos, cada um recebe um terço; com cinco filhos, o cônjuge recebe um quarto e os filhos dividem o resto.
- **Cônjuge e pais**: o cônjuge recebe dois terços e os pais um terço.
- **Só filhos**: partes iguais entre eles.

## Antes de dividir: a meação
Se o falecido era casado em comunhão de bens, metade dos bens comuns já pertence ao cônjuge sobrevivo. Só a outra metade, mais os bens próprios do falecido, forma a herança. Veja [o que herda o cônjuge](/guias/direitos-do-conjuge-na-heranca).

## Casos frequentes
- **Filhos de relações diferentes** herdam todos por igual.
- **Ex-cônjuge**: depois do divórcio, deixa de ser herdeiro.
- **Unido de facto**: não é herdeiro legal (veja [união de facto e herança](/guias/uniao-de-facto-e-heranca)).
- **Filho que já morreu**: os filhos dele ocupam o seu lugar.

## Com testamento
O testamento pode alterar esta ordem, mas só dentro da quota disponível: cônjuge, filhos e pais têm sempre direito a uma parte mínima (veja [legítima e quota disponível](/guias/legitima-e-quota-disponivel)).

## Quando falar com uma advogada
Quando há dúvidas sobre quem herda, filhos não reconhecidos, adoções, casamentos no estrangeiro ou herdeiros desconhecidos. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Os enteados herdam?", "a": "Não, por lei. Os enteados só herdam se forem adotados ou se o padrasto ou a madrasta lhes deixar bens em testamento, dentro da quota disponível."}, {"q": "Os irmãos herdam se houver cônjuge?", "a": "Não. Havendo cônjuge, filhos ou pais, os irmãos não são chamados à herança, salvo por testamento."}]$c$::jsonb, 'rascunho', 6),
  ($c$legitima-e-quota-disponivel$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Legítima e quota disponível$c$, $c$Legítima e quota disponível: quanto pode deixar a quem quiser$c$, $c$O que é a legítima, quem são os herdeiros legitimários e qual a quota disponível em cada caso: cônjuge, filhos e pais. Com tabela e exemplos.$c$, $c$Guia · Família e Sucessões$c$, $c$Legítima e quota disponível: quanto pode deixar a quem quiser$c$, $c$Em Portugal, o cônjuge, os filhos e os pais são herdeiros legitimários: têm direito a uma parte mínima da herança, a legítima, de que não podem ser privados, salvo deserdação. O que sobra é a quota disponível, que pode ser deixada em testamento ou doada a quem quiser. Com cônjuge e filhos, a legítima é de dois terços e a quota disponível de um terço.$c$, $c$## Quanto é a legítima
- **Cônjuge e filhos**: legítima de 2/3; quota disponível de 1/3.
- **Só cônjuge**: legítima de 1/2; quota disponível de 1/2.
- **Só um filho**: legítima de 1/2; quota disponível de 1/2.
- **Dois ou mais filhos, sem cônjuge**: legítima de 2/3; quota disponível de 1/3.
- **Cônjuge e pais**: legítima de 2/3; quota disponível de 1/3.
- **Só os pais**: legítima de 1/2. **Só avós**: legítima de 1/3.
- **Sem cônjuge, filhos nem pais**: não há legítima; pode deixar tudo a quem quiser.

## Como se calcula
Somam-se os bens que existem à data da morte e as doações feitas em vida, e descontam-se as dívidas. A legítima é calculada sobre esse total. Por isso, uma doação em vida pode ter de ser reduzida se ultrapassar a quota disponível (veja [doações em vida e herança](/guias/doacoes-em-vida-e-heranca)).

## O que pode fazer com a quota disponível
- Deixá-la em [testamento](/guias/fazer-testamento) a qualquer pessoa ou instituição: companheiro em união de facto, enteados, amigos, uma associação.
- Atribuí-la a um dos herdeiros, que recebe assim mais do que os outros.

## Exceções
- A legítima só se perde por deserdação, em casos muito limitados (veja [é possível deserdar um filho?](/guias/deserdar-um-filho)).
- Desde 2018, os noivos que casam em separação de bens podem renunciar reciprocamente à condição de herdeiro legitimário na convenção antenupcial.
- Estrangeiros com bens em Portugal podem, em certos casos, escolher outra lei para a sua sucessão (veja [herança de estrangeiros](/guias/heranca-de-estrangeiros-em-portugal)).

## Quando falar com uma advogada
Antes de fazer testamento ou doações importantes, para garantir que a vontade é cumprida sem ser contestada mais tarde. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Posso deixar a casa a um só filho?", "a": "Pode, desde que o valor não ultrapasse a quota disponível mais a legítima desse filho, ou que os outros herdeiros recebam o equivalente noutros bens. Caso contrário, os outros filhos podem pedir a redução."}, {"q": "O testamento pode tirar a legítima ao cônjuge?", "a": "Não. O cônjuge é herdeiro legitimário. Só perde esse direito por deserdação, por divórcio ou separação, ou por renúncia na convenção antenupcial nos casamentos em separação de bens."}]$c$::jsonb, 'rascunho', 7),
  ($c$direitos-do-conjuge-na-heranca$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$O que herda o cônjuge$c$, $c$O que herda o cônjuge: meação, quota e direito à casa de família$c$, $c$Os direitos do cônjuge sobrevivo em Portugal: meação nos bens comuns, quota na herança, legítima e direito de habitação da casa de morada de família.$c$, $c$Guia · Família e Sucessões$c$, $c$O que herda o cônjuge: meação, quota e direito à casa de família$c$, $c$O cônjuge sobrevivo tem direitos em dois planos. Primeiro, se era casado em comunhão, já é dono de metade dos bens comuns (a meação). Depois, é herdeiro da outra metade, em conjunto com os filhos ou com os pais, e recebe pelo menos um quarto quando concorre com filhos. Tem ainda direito preferencial a ficar com a casa de morada de família e o seu recheio na partilha.$c$, $c$## 1. Meação
- **Comunhão de adquiridos** (o regime mais comum): metade dos bens adquiridos durante o casamento pertence ao cônjuge sobrevivo.
- **Comunhão geral**: metade de todos os bens do casal.
- **Separação de bens**: não há meação; o cônjuge só herda.

## 2. Quota hereditária
- Com filhos: partes iguais, mas o cônjuge recebe no mínimo um quarto.
- Com os pais do falecido: dois terços.
- Sem filhos nem pais: tudo.

O cônjuge é herdeiro legitimário, por isso não pode ser afastado da herança por testamento (veja [legítima e quota disponível](/guias/legitima-e-quota-disponivel)).

## 3. Casa de morada de família
Na partilha, o cônjuge tem direito a ser preferido na atribuição do direito de habitação da casa onde vivia com o falecido e do direito de uso do recheio. Se o valor desses direitos ultrapassar a sua parte, pode ter de compensar os outros herdeiros.

## Quando o cônjuge não herda
- Se estava divorciado ou separado judicialmente de pessoas e bens à data da morte.
- Se, casados em separação de bens, renunciaram reciprocamente à condição de herdeiros na convenção antenupcial.

## Exemplo
Casal em comunhão de adquiridos, com dois filhos, e uma casa comum de 300 000 €. Metade (150 000 €) é do cônjuge por meação. A outra metade é herança e divide-se em três partes iguais: 50 000 € para o cônjuge e 50 000 € para cada filho.

## Quando falar com uma advogada
Quando há filhos de outra relação, empresas, imóveis no estrangeiro ou quando o cônjuge quer garantir que fica na casa. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "O cônjuge paga Imposto do Selo sobre o que herda?", "a": "Não. O cônjuge está isento do Imposto do Selo de 10% nas heranças, tal como os filhos e os pais. Mas tem de constar da participação às Finanças."}, {"q": "O cônjuge fica com o usufruto de tudo?", "a": "Não por lei. O cônjuge herda em propriedade a sua quota. O usufruto de todos os bens só existe se o falecido o deixar em testamento, dentro dos limites da lei."}]$c$::jsonb, 'rascunho', 8),
  ($c$uniao-de-facto-e-heranca$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$União de facto e herança$c$, $c$União de facto e herança: que direitos tem o companheiro$c$, $c$O unido de facto não é herdeiro legal, mas tem direitos sobre a casa de morada de família, pensão de sobrevivência e pode receber por testamento. Saiba quais.$c$, $c$Guia · Família e Sucessões$c$, $c$União de facto e herança: que direitos tem o companheiro$c$, $c$Em Portugal, quem vive em união de facto não é herdeiro do companheiro, mesmo após muitos anos. Pode, no entanto, ficar a viver na casa de morada de família durante pelo menos cinco anos, ter direito a pensão de sobrevivência e receber bens por testamento, dentro da quota disponível. Para proteger o companheiro, o testamento é a ferramenta principal.$c$, $c$## A casa de morada de família
- Se a casa era do falecido, o companheiro sobrevivo pode continuar a viver nela durante cinco anos, com direito de uso do recheio. Se a união durava há mais de cinco anos, o prazo é igual à duração da união.
- Se a casa era dos dois, o sobrevivo tem esses direitos em exclusivo sobre a totalidade.
- O direito não existe se o sobrevivo tiver casa própria no mesmo concelho, e caduca se não viver na casa durante mais de um ano.
- Se a casa era arrendada, o companheiro pode, em regra, continuar no arrendamento.

## Outros direitos
- Pensão de sobrevivência e subsídio por morte na Segurança Social.
- Isenção de Imposto do Selo sobre o que receber por testamento.

## Proteger o companheiro
- **Testamento**: pode deixar-lhe a quota disponível (veja [legítima e quota disponível](/guias/legitima-e-quota-disponivel)). Sem filhos nem pais, pode deixar-lhe tudo.
- **Casamento**: torna o companheiro herdeiro legitimário.
- **Compropriedade da casa** e seguros de vida com o companheiro como beneficiário.

## Provar a união de facto
Normalmente com uma declaração da junta de freguesia, acompanhada de declaração dos dois (ou, após a morte, do sobrevivo) de que viviam juntos há mais de dois anos. Em caso de dúvida, a prova pode ser feita em tribunal.

## Quando falar com uma advogada
Quando os filhos do falecido pedem a casa, quando é preciso provar a união ou quando quer planear a proteção do companheiro. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Os filhos do meu companheiro podem pôr-me fora de casa?", "a": "Não durante o período do direito de habitação previsto na lei, se estiverem cumpridos os requisitos. Depois desse prazo, o sobrevivo pode ainda ter direito a ficar como arrendatário, em certas condições."}, {"q": "Quantos anos de união de facto são precisos?", "a": "Mais de dois anos de vida em comum, em condições análogas às dos cônjuges, para a união de facto produzir efeitos legais."}]$c$::jsonb, 'rascunho', 9),
  ($c$imposto-do-selo-na-heranca$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Imposto do Selo na herança$c$, $c$Imposto do Selo na herança: quem paga 10% e quem está isento$c$, $c$Imposto do Selo nas heranças em 2026: taxa de 10%, isenção do cônjuge, unido de facto, filhos e pais, valor dos imóveis e quando se paga.$c$, $c$Guia · Família e Sucessões$c$, $c$Imposto do Selo na herança: quem paga 10% e quem está isento$c$, $c$Nas heranças não há imposto sucessório autónomo: aplica-se o Imposto do Selo de 10% sobre o valor dos bens recebidos. Estão isentos o cônjuge, o unido de facto, os filhos, netos e restantes descendentes, e os pais e avós. Pagam, por exemplo, os irmãos, sobrinhos, tios e pessoas sem parentesco. A isenção não dispensa a participação do óbito às Finanças.$c$, $c$## Quem paga e quem está isento
- **Isentos**: cônjuge, unido de facto, descendentes (filhos, netos) e ascendentes (pais, avós).
- **Pagam 10%**: irmãos, sobrinhos, tios, primos, enteados e qualquer outra pessoa ou entidade que receba bens.
- Há outras isenções, por exemplo para certos bens de uso pessoal ou doméstico.

## Sobre que valor
- **Imóveis**: o valor patrimonial tributário (VPT), que consta da caderneta predial, e não o valor de mercado.
- **Depósitos e aplicações**: o saldo à data do óbito.
- **Participações em empresas, veículos e outros bens**: segundo regras próprias de avaliação.
- Descontam-se as dívidas e encargos da herança.

## Como se calcula e paga
O imposto é liquidado pelas Finanças a partir da [participação do óbito](/guias/participacao-obito-financas) e cada herdeiro não isento paga sobre a parte que lhe cabe. Em montantes elevados, pode ser pago em prestações.

## Exemplo
Uma tia deixa a dois sobrinhos uma casa com VPT de 120 000 € e 30 000 € em depósitos, sem dívidas. Cada sobrinho recebe 75 000 € e paga 7 500 € de Imposto do Selo.

## Depois da herança
- Se um herdeiro, na partilha, ficar com imóveis acima da sua parte, paga IMT e Imposto do Selo sobre o excesso (veja [partilha de herança](/guias/partilha-de-heranca)).
- Se vender um imóvel herdado, pode haver IRS sobre a mais-valia (veja [vender uma casa herdada](/guias/vender-casa-herdada)).

## Quando falar com uma advogada
Quando há herdeiros que pagam imposto, imóveis com VPT desatualizado, empresas ou bens no estrangeiro. O planeamento antes da morte, por exemplo com [doações em vida](/guias/doacoes-em-vida-e-heranca) ou [testamento](/guias/fazer-testamento), pode fazer diferença. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Os filhos pagam imposto sobre a herança dos pais?", "a": "Não. Os filhos estão isentos do Imposto do Selo de 10% nas heranças. Têm apenas de constar da participação às Finanças."}, {"q": "O seguro de vida entra na herança?", "a": "Em regra não: o capital do seguro de vida é pago diretamente aos beneficiários indicados na apólice, fora da partilha. Convém confirmar as condições do contrato."}]$c$::jsonb, 'rascunho', 10),
  ($c$heranca-com-dividas$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Herança com dívidas$c$, $c$Herança com dívidas: aceitar, repudiar ou benefício de inventário$c$, $c$O que fazer quando a herança tem dívidas: os herdeiros respondem com o próprio património? Repúdio, aceitação a benefício de inventário e prazos.$c$, $c$Guia · Família e Sucessões$c$, $c$Herança com dívidas: aceitar, repudiar ou aceitar a benefício de inventário$c$, $c$Em Portugal, os herdeiros não respondem pelas dívidas do falecido com o seu próprio património: as dívidas são pagas pelos bens da herança e só até ao valor desses bens. A diferença está na prova. Quem aceita a benefício de inventário fica protegido por uma lista oficial dos bens; quem aceita pura e simplesmente pode ter de provar que a herança não chega. Se as dívidas forem maiores do que os bens, pode repudiar.$c$, $c$## As três opções
- **Aceitar pura e simplesmente**: recebe os bens e as dívidas. Responde pelas dívidas só até ao valor dos bens herdados, mas, se um credor o exigir, cabe-lhe provar que a herança não tem bens suficientes.
- **Aceitar a benefício de inventário**: faz-se um inventário dos bens, e os credores só podem ser pagos pelos bens que nele constam. É a opção mais segura quando não se sabe bem o que há.
- **Repudiar**: renuncia à herança inteira, com os bens e as dívidas.

## Como se repudia
- O repúdio tem de ser expresso. Se a herança incluir imóveis, faz-se por escritura pública ou documento particular autenticado.
- É irrevogável e não pode ser parcial: não se pode ficar com a casa e recusar as dívidas.
- Em nome de herdeiros menores, o repúdio precisa de autorização do Ministério Público.

## O que acontece à parte de quem repudia
Se um filho repudiar, os filhos dele (netos do falecido) podem ser chamados no seu lugar e decidem, por sua vez, se aceitam ou repudiam. Se não houver quem o represente, a parte cabe aos outros herdeiros.

## Cuidados antes de decidir
- Não use bens nem dinheiro da herança antes de decidir: pode ser entendido como aceitação.
- Peça um mapa de responsabilidades de crédito do falecido ao Banco de Portugal e informe-se junto das Finanças e da Segurança Social sobre dívidas.
- O direito de aceitar caduca dez anos depois de o herdeiro saber que foi chamado à herança, mas um credor ou outro interessado pode pedir ao tribunal que o herdeiro decida antes.

## Quando falar com uma advogada
Antes de aceitar ou repudiar uma herança com dívidas, com empresas ou avales, ou quando há herdeiros menores. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes) e [o que fazer após a morte de um familiar](/guias/o-que-fazer-quando-alguem-morre).$c$, $c$[{"q": "O cônjuge fica com as dívidas do falecido?", "a": "Responde pelas dívidas comuns do casal, segundo as regras do regime de bens. As dívidas próprias do falecido são pagas pela herança, até ao valor dos bens."}, {"q": "Posso repudiar a herança e ficar com a casa?", "a": "Não. O repúdio abrange toda a herança. Quem repudia não recebe nenhum bem."}]$c$::jsonb, 'rascunho', 11),
  ($c$partilha-de-heranca$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Partilha de herança$c$, $c$Partilha de herança: como se faz, quanto custa e quanto demora$c$, $c$Partilha de herança por acordo (notário, Balcão das Heranças ou documento autenticado) ou por inventário: passos, tornas, impostos e custos.$c$, $c$Guia · Família e Sucessões$c$, $c$Partilha de herança: como se faz, quanto custa e quanto demora$c$, $c$A partilha é o ato que divide os bens da herança entre os herdeiros. Com acordo de todos, faz-se por escritura num notário, no Balcão das Heranças ou por documento particular autenticado, em poucas semanas. Sem acordo, recorre-se ao inventário, no notário ou no tribunal, o que pode demorar anos. Quem fica com mais do que a sua parte paga tornas aos outros.$c$, $c$## Antes da partilha
- [Habilitação de herdeiros](/guias/habilitacao-de-herdeiros) e [participação às Finanças](/guias/participacao-obito-financas).
- Lista de bens e dívidas, com os valores acordados entre os herdeiros.
- Se o falecido era casado, separa-se primeiro a meação do cônjuge (veja [o que herda o cônjuge](/guias/direitos-do-conjuge-na-heranca)).

## Partilha por acordo
- **Notário**: por escritura pública; preço livre.
- **Balcão das Heranças**: procedimento simplificado nas conservatórias, com preços tabelados, que pode incluir a habilitação, a partilha e o registo dos bens.
- **Documento particular autenticado**: preparado e autenticado por advogado, com registo dos imóveis.

## Tornas
Se um herdeiro ficar com bens de valor superior à sua quota, paga aos outros a diferença em dinheiro: são as tornas. Se esse excesso disser respeito a imóveis, paga também IMT e Imposto do Selo sobre ele.

## Sem acordo: inventário
Quando os herdeiros não se entendem, ou quando o Ministério Público o exige para proteger herdeiros menores ou incapazes, a partilha faz-se por inventário. Explicamos em [herdeiros não se entendem](/guias/herdeiros-nao-se-entendem-inventario).

## E se não se fizer a partilha?
A herança pode ficar indivisa durante anos, mas isso tem custos: os bens só podem ser vendidos com o acordo de todos, as decisões complicam-se a cada geração e a herança indivisa pode ficar sujeita ao Adicional ao IMI. Se os herdeiros só querem vender, veja [vender uma casa herdada](/guias/vender-casa-herdada).

## Quando falar com uma advogada
Quando há imóveis, empresas, doações em vida a considerar, herdeiros menores ou no estrangeiro, ou quando é preciso negociar valores e tornas. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Quanto tempo demora uma partilha?", "a": "Com acordo e documentos em ordem, poucas semanas. Por inventário, sobretudo se houver oposição ou recursos, pode demorar vários anos."}, {"q": "Há prazo para fazer a partilha?", "a": "Não há prazo legal para partilhar. Mas a participação às Finanças tem prazo, e manter a herança indivisa durante muito tempo costuma complicar a situação."}]$c$::jsonb, 'rascunho', 12),
  ($c$herdeiros-nao-se-entendem-inventario$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Herdeiros não se entendem$c$, $c$Herdeiros não se entendem: inventário no notário ou no tribunal$c$, $c$O que fazer quando os herdeiros não chegam a acordo: processo de inventário no notário ou no tribunal, fases, licitações, custos e alternativas.$c$, $c$Guia · Família e Sucessões$c$, $c$Herdeiros não se entendem: inventário no notário ou no tribunal$c$, $c$Quando os herdeiros não chegam a acordo, qualquer um pode pedir a partilha por inventário, num cartório notarial ou no tribunal. No inventário relacionam-se os bens, resolvem-se as reclamações e os bens são atribuídos por acordo ou por licitação entre os herdeiros. Desde 2020, se o processo começar no notário, herdeiros que representem mais de metade da herança podem pedir que passe para o tribunal.$c$, $c$## Notário ou tribunal
- O inventário pode ser pedido num cartório notarial ou no tribunal da comarca.
- Corre obrigatoriamente no tribunal em certos casos, por exemplo quando resulta de outro processo judicial ou quando há herdeiros menores, incapazes ou ausentes e o Ministério Público o requer.
- Questões complexas, como a validade de um testamento ou a qualidade de herdeiro, podem ter de ser decididas em tribunal.

## Fases principais
1. Pedido de inventário e nomeação do [cabeça de casal](/guias/cabeca-de-casal).
2. Relação de bens, apresentada pelo cabeça de casal.
3. Oposições e reclamações dos outros herdeiros: bens em falta, valores, dívidas, doações.
4. Conferência de interessados, onde se tenta o acordo.
5. Licitações: sem acordo, os bens são atribuídos a quem oferecer mais, e quem fica com mais do que a sua parte paga tornas.
6. Mapa da partilha e decisão final do juiz.

## Quanto demora e quanto custa
Depende muito do número de bens e do grau de conflito. Um inventário com oposições e recursos pode demorar anos. Há custas do processo (ou honorários notariais) e honorários de advogado. Quando se discutem questões de direito, ou em caso de recurso, a representação por advogado é obrigatória.

## Alternativas
- **Negociação ou mediação**: muitas vezes resolve o essencial em semanas.
- **Venda do quinhão**: um herdeiro pode vender o seu direito à herança, mas os outros herdeiros têm direito de preferência.
- **Venda do imóvel por acordo** e divisão do dinheiro (veja [vender uma casa herdada](/guias/vender-casa-herdada)).

## Quando falar com uma advogada
Logo que o conflito surja: um herdeiro a ocupar a casa, bens escondidos, contas por prestar ou doações em vida por considerar. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes) e [partilha de herança](/guias/partilha-de-heranca).$c$, $c$[{"q": "Um herdeiro pode impedir a venda da casa da herança?", "a": "Antes da partilha, sim: vender exige o acordo de todos. Sem acordo, o caminho é o inventário, onde o imóvel é atribuído a um herdeiro ou, em certos casos, vendido."}, {"q": "O herdeiro que vive na casa da herança tem de pagar renda?", "a": "Não automaticamente. Mas os outros herdeiros podem, em certos casos, exigir uma compensação pelo uso exclusivo do imóvel. É uma questão a discutir na partilha."}]$c$::jsonb, 'rascunho', 13),
  ($c$doacoes-em-vida-e-heranca$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Doações em vida e herança$c$, $c$Doações em vida: contam na herança? Colação, legítima e impostos$c$, $c$Doações aos filhos e a terceiros: quando contam na herança (colação), quando podem ser reduzidas por ofender a legítima, e que impostos se pagam.$c$, $c$Guia · Família e Sucessões$c$, $c$Doações em vida: contam na herança?$c$, $c$Sim, em regra. As doações feitas aos filhos presumem-se um adiantamento da herança: na partilha, o valor doado é tido em conta para igualar os herdeiros (colação), salvo se o doador a tiver dispensado. Além disso, nenhuma doação pode ofender a legítima dos herdeiros legitimários: se o fizer, pode ser reduzida depois da morte.$c$, $c$## Colação: igualar os filhos
- O que um filho recebeu em doação é imputado na sua parte da herança, para que todos fiquem em pé de igualdade.
- O doador pode dispensar a colação na doação ou em testamento. Nesse caso, a doação é imputada na quota disponível e o filho mantém a vantagem, desde que não ultrapasse esse limite.

## Redução por ofensa da legítima
Se as doações, somadas, ultrapassarem a quota disponível, os herdeiros legitimários podem pedir a sua redução até ao necessário para completar a legítima (veja [legítima e quota disponível](/guias/legitima-e-quota-disponivel)).

## Impostos
- **A cônjuge, unido de facto, filhos, netos, pais ou avós**: isentas do Imposto do Selo de 10%; se o bem doado for um imóvel, paga-se 0,8% de Imposto do Selo sobre o valor patrimonial.
- **A outras pessoas**: Imposto do Selo de 10% e, nos imóveis, também 0,8%.

## Formas habituais
- Doação de imóvel por escritura pública ou documento particular autenticado.
- Doação com reserva de usufruto: os pais doam a casa aos filhos, mas continuam a viver nela e a receber as rendas até morrerem.
- Uma doação, depois de aceite, só pode ser revogada em casos excecionais, como ingratidão grave.

## Quando falar com uma advogada
Antes de doar um imóvel ou uma empresa, sobretudo quando há vários filhos, filhos de relações diferentes ou um filho que deve ser compensado por cuidar dos pais. Veja também [fazer testamento](/guias/fazer-testamento) e a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Doar a casa a um filho prejudica os outros?", "a": "Não necessariamente: em regra, o valor doado é descontado na parte desse filho na herança. Só não é assim se houver dispensa de colação, e mesmo assim dentro do limite da quota disponível."}, {"q": "Doar em vida poupa impostos?", "a": "Entre pais e filhos, a doação e a herança estão ambas isentas da taxa de 10%, mas a doação de imóveis paga 0,8%. A decisão deve ter em conta sobretudo a família e a proteção de quem doa, e não só o imposto."}]$c$::jsonb, 'rascunho', 14),
  ($c$fazer-testamento$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Fazer testamento$c$, $c$Fazer testamento em Portugal: tipos, custos e o que pode incluir$c$, $c$Como fazer testamento em Portugal: testamento público ou cerrado, o que pode e não pode decidir, custos no notário, revogação e erros a evitar.$c$, $c$Guia · Família e Sucessões$c$, $c$Fazer testamento em Portugal: tipos, custos e o que pode incluir$c$, $c$Em Portugal, o testamento faz-se normalmente num notário, como testamento público ou cerrado. Permite deixar a quota disponível a quem quiser, atribuir bens concretos a cada herdeiro, nomear um testamenteiro e designar um tutor para filhos menores. Não permite afastar o cônjuge, os filhos ou os pais da sua legítima. Pode ser alterado ou revogado a todo o tempo.$c$, $c$## Tipos de testamento
- **Público**: escrito pelo notário a partir das suas declarações, na presença de duas testemunhas, e guardado no cartório. É o mais comum e o mais seguro.
- **Cerrado**: escrito e assinado por si (ou por outra pessoa a seu pedido) e aprovado pelo notário. Pode ficar consigo ou depositado.
- Um papel escrito à mão e guardado em casa, sem intervenção do notário, não é um testamento válido em Portugal.
- O testamento conjunto, de duas pessoas no mesmo documento, não é admitido pela lei portuguesa.

## O que pode decidir
- Deixar a [quota disponível](/guias/legitima-e-quota-disponivel) a familiares, ao companheiro, a amigos ou a instituições.
- Indicar que bens cabem a cada herdeiro, para facilitar a partilha.
- Deixar o usufruto de bens ao cônjuge ou ao companheiro.
- Nomear um testamenteiro para cumprir a sua vontade.
- Designar um tutor para filhos menores e reconhecer um filho.
- Dispensar doações feitas em vida da colação (veja [doações em vida](/guias/doacoes-em-vida-e-heranca)).

## Custos e registo
O preço é livre e varia de notário para notário. O testamento fica registado num registo central, que os herdeiros consultam depois da morte.

## Erros a evitar
- Deixar a um filho mais do que a quota disponível permite: os outros podem pedir a redução.
- Esquecer bens no estrangeiro ou a lei aplicável, se for estrangeiro (veja [testamento para estrangeiros](/guias/testamento-para-estrangeiros-em-portugal)).
- Não atualizar o testamento depois de um divórcio, casamento ou nascimento de filhos.

## Testamento vital
O testamento vital é outra coisa: são diretivas antecipadas sobre cuidados de saúde e não tratam de bens.

## Quando falar com uma advogada
Antes de ir ao notário, para preparar um testamento que cumpra a lei e evite conflitos entre os herdeiros. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Posso alterar o testamento mais tarde?", "a": "Sim. O testamento pode ser revogado ou alterado a todo o tempo, fazendo um novo testamento. Em regra, o mais recente prevalece no que for incompatível com o anterior."}, {"q": "Preciso de testamento se só tenho filhos?", "a": "Não é obrigatório: sem testamento, os filhos herdam em partes iguais. Mas pode ser útil para atribuir bens concretos, proteger um filho com deficiência, o cônjuge ou um companheiro, ou evitar conflitos."}]$c$::jsonb, 'rascunho', 15),
  ($c$deserdar-um-filho$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Deserdar um filho$c$, $c$É possível deserdar um filho? Causas, forma e alternativas$c$, $c$Quando a lei portuguesa permite deserdar um filho ou outro herdeiro legitimário: as causas, como se faz em testamento, a contestação e as alternativas.$c$, $c$Guia · Família e Sucessões$c$, $c$É possível deserdar um filho?$c$, $c$Só em casos muito limitados. A lei portuguesa permite deserdar um filho (ou o cônjuge ou os pais) apenas por causas graves e taxativas, como uma condenação por crime doloso contra o autor da herança ou a sua família, ou a recusa injustificada de alimentos. A deserdação tem de ser feita em testamento, com a indicação expressa da causa. O afastamento ou a falta de contacto não bastam.$c$, $c$## Causas admitidas
- Condenação por crime doloso contra a pessoa, os bens ou a honra do autor da herança, do cônjuge, de descendentes, ascendentes, adotante ou adotado, quando a pena seja superior a seis meses de prisão.
- Condenação por denúncia caluniosa ou falso testemunho contra essas pessoas.
- Recusa, sem justa causa, de prestar os alimentos devidos ao autor da herança ou ao seu cônjuge.

## Como se faz
Em [testamento](/guias/fazer-testamento), com declaração expressa da causa. O deserdado pode contestar a deserdação em tribunal, alegando que a causa não existe, no prazo de dois anos após a abertura do testamento.

## Efeitos
O deserdado perde a legítima, mas os filhos dele (netos do autor da herança) podem ser chamados no seu lugar.

## Alternativas quando não há causa legal
- Deixar a quota disponível a outros herdeiros ou pessoas (veja [legítima e quota disponível](/guias/legitima-e-quota-disponivel)), reduzindo a parte do filho ao mínimo legal.
- Planear doações em vida, dentro dos limites da lei (veja [doações em vida](/guias/doacoes-em-vida-e-heranca)).

## Indignidade
Diferente da deserdação, a indignidade afasta da herança quem, por exemplo, matou ou tentou matar o autor da herança ou o impediu de fazer testamento. Pode ser declarada pelo tribunal mesmo sem testamento.

## Quando falar com uma advogada
Antes de redigir uma deserdação: uma causa mal fundamentada leva quase sempre a litígio e pode ser anulada. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Posso deserdar um filho que não fala comigo há anos?", "a": "Não. O afastamento ou o mau relacionamento não são causas de deserdação. Pode, no entanto, deixar a quota disponível a outras pessoas."}, {"q": "Posso deserdar o cônjuge?", "a": "O cônjuge pode ser deserdado pelas mesmas causas graves previstas na lei. Fora disso, só deixa de ser herdeiro com o divórcio ou a separação judicial de pessoas e bens."}]$c$::jsonb, 'rascunho', 16),
  ($c$heranca-de-estrangeiros-em-portugal$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Herança de estrangeiros em Portugal$c$, $c$Herança de estrangeiros com bens em Portugal: lei aplicável e passos$c$, $c$Herança de um estrangeiro com casa ou contas em Portugal: que lei se aplica (Regulamento europeu), habilitação, Finanças, imposto e herdeiros no estrangeiro.$c$, $c$Guia · Família e Sucessões$c$, $c$Herança de estrangeiros com bens em Portugal$c$, $c$Quando morre um estrangeiro com bens em Portugal, a lei que decide quem herda é, em regra, a do país onde tinha residência habitual à data da morte, salvo se tiver escolhido em testamento a lei da sua nacionalidade. Mas os passos práticos fazem-se em Portugal: participação às Finanças, habilitação de herdeiros, Imposto do Selo sobre os bens situados em Portugal e registo dos imóveis.$c$, $c$## Que lei se aplica
- Nas mortes desde 17 de agosto de 2015 aplica-se o Regulamento europeu das sucessões, que Portugal aplica qualquer que seja a nacionalidade do falecido.
- **Regra**: a lei do país da residência habitual à data da morte. Um britânico ou francês que vivia no Algarve tem, em regra, a sucessão regulada pela lei portuguesa, com a [legítima](/guias/legitima-e-quota-disponivel) dos filhos e do cônjuge.
- **Exceção**: se escolheu em testamento a lei da sua nacionalidade, aplica-se essa lei a toda a sucessão (veja [testamento para estrangeiros](/guias/testamento-para-estrangeiros-em-portugal)).

## Passos em Portugal
- [Participação do óbito às Finanças](/guias/participacao-obito-financas), relacionando os bens situados em Portugal.
- [Habilitação de herdeiros](/guias/habilitacao-de-herdeiros) em Portugal ou, se a herança for tratada noutro país da União Europeia, certificado sucessório europeu.
- Desbloqueio das contas e registo dos imóveis em nome dos herdeiros.
- [Imposto do Selo](/guias/imposto-do-selo-na-heranca) de 10% para herdeiros não isentos, sobre os bens em Portugal.

## Documentos estrangeiros
Certidões de óbito, de casamento ou de nascimento e testamentos estrangeiros precisam, em regra, de apostila e de tradução certificada. Cada herdeiro precisa de número fiscal português (NIF).

## Herdeiros a viver no estrangeiro
Com procuração, a advogada pode representar os herdeiros em todas as fases sem que tenham de viajar: NIF, Finanças, habilitação, bancos, partilha e venda.

## Quando falar com uma advogada
Sempre que há elementos estrangeiros: falecido ou herdeiros estrangeiros, bens em vários países, testamentos feitos fora de Portugal. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes) e [vender uma casa herdada](/guias/vender-casa-herdada).$c$, $c$[{"q": "O testamento feito no meu país é válido em Portugal?", "a": "Em regra, sim, se respeitar as regras de forma do país onde foi feito ou de outro país previsto na lei. Deve ser apresentado com apostila e tradução."}, {"q": "Os herdeiros estrangeiros pagam imposto em Portugal?", "a": "Sobre os bens situados em Portugal aplica-se o Imposto do Selo português, com as mesmas isenções para cônjuge, filhos e pais. O país de residência dos herdeiros pode ter impostos próprios."}]$c$::jsonb, 'rascunho', 17),
  ($c$testamento-para-estrangeiros-em-portugal$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Testamento para estrangeiros$c$, $c$Testamento para estrangeiros com casa em Portugal: escolher a lei$c$, $c$Estrangeiros com casa no Algarve: porque fazer testamento em Portugal, como escolher a lei da nacionalidade e coordenar com o testamento do seu país.$c$, $c$Guia · Família e Sucessões$c$, $c$Testamento para estrangeiros com casa em Portugal$c$, $c$Um estrangeiro que vive em Portugal tem, em regra, a sucessão regulada pela lei portuguesa, incluindo a legítima de filhos e cônjuge. Se preferir a lei do seu país, pode escolhê-la expressamente num testamento. Um testamento português para os bens em Portugal, coordenado com o do país de origem, simplifica muito a vida dos herdeiros.$c$, $c$## Porque importa
- Quem reside habitualmente em Portugal fica, em regra, sujeito à lei portuguesa das sucessões, mesmo sendo estrangeiro (veja [herança de estrangeiros](/guias/heranca-de-estrangeiros-em-portugal)).
- A lei portuguesa reserva uma parte da herança ao cônjuge, filhos e pais. Para quem vem de um país com liberdade de testar, como o Reino Unido, isto pode ser uma surpresa.

## Escolher a lei da nacionalidade
- No testamento, pode escolher que toda a sucessão seja regulada pela lei do país de que é nacional.
- A escolha tem de ser expressa e clara. Quem tem mais de uma nacionalidade pode escolher qualquer uma delas.
- A escolha não depende de onde estão os bens: abrange também a casa em Portugal.

## Testamento português ou do país de origem?
- Um testamento feito no estrangeiro pode ser válido em Portugal, mas exige apostila, tradução e, por vezes, prova da lei estrangeira.
- Um testamento público feito num notário português, para os bens em Portugal, é mais rápido de usar pelos herdeiros.
- Os dois testamentos devem ser coordenados: um testamento novo pode revogar o anterior se não o ressalvar expressamente.
- O testamento conjunto de um casal, comum noutros países, não é admitido pela lei portuguesa e pode gerar dúvidas.

## O que pensar também
- Regime de bens do casamento e em nome de quem está a casa.
- Proteção do cônjuge ou companheiro que fica a viver em Portugal.
- Impostos sobre a herança em Portugal e no país dos herdeiros.

## Quando falar com uma advogada
Ao comprar casa em Portugal ou ao mudar a residência para cá. Atendemos em português, inglês e francês, presencialmente em Albufeira ou por videochamada. Veja [fazer testamento](/guias/fazer-testamento) e a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Sou britânico e vivo no Algarve. Que lei se aplica à minha herança?", "a": "Em regra, a portuguesa, por ser o país da sua residência habitual. Se preferir a lei inglesa, deve escolhê-la expressamente em testamento."}, {"q": "Preciso de um testamento em Portugal se já tenho um no meu país?", "a": "Não é obrigatório, mas é aconselhável para os bens em Portugal. Tem de ser redigido em coordenação com o testamento do seu país, para que um não revogue o outro."}]$c$::jsonb, 'rascunho', 18),
  ($c$advogado-de-herancas$c$, 'pt', 'guia', 'familia-e-sucessoes', 'Albufeira', $c$Preciso de advogado para a herança?$c$, $c$Preciso de advogado para tratar de uma herança? Quando compensa$c$, $c$Quando é útil (ou obrigatório) um advogado numa herança: habilitação, partilha, inventário, testamento e herdeiros no estrangeiro. Como se definem os honorários.$c$, $c$Guia · Família e Sucessões$c$, $c$Preciso de advogado para tratar de uma herança?$c$, $c$Nem sempre. Uma herança simples, com poucos bens, herdeiros de acordo e sem testamento, pode ser tratada diretamente no Balcão das Heranças. O advogado compensa quando há imóveis ou empresas, testamento, doações em vida, dívidas, herdeiros menores ou no estrangeiro, ou desacordo. No inventário, quando se discutem questões de direito, a representação por advogado é obrigatória.$c$, $c$## O que faz um advogado numa herança
- Organiza os passos e prazos, incluindo a [participação às Finanças](/guias/participacao-obito-financas) e a [habilitação de herdeiros](/guias/habilitacao-de-herdeiros).
- Identifica bens, contas e dívidas, e aconselha sobre aceitar ou repudiar (veja [herança com dívidas](/guias/heranca-com-dividas)).
- Calcula a legítima, as doações a considerar e as tornas, e negoceia a partilha.
- Prepara e autentica a partilha e trata do registo dos imóveis.
- Representa os herdeiros no [inventário](/guias/herdeiros-nao-se-entendem-inventario) e em tribunal.
- Representa herdeiros no estrangeiro por procuração.

## Quando compensa mais
- Herdeiros que não se entendem ou um herdeiro que ocupa a casa.
- Testamento, doações em vida ou filhos de relações diferentes.
- Herdeiros menores, incapazes ou no estrangeiro.
- Empresas, imóveis com problemas de registo ou heranças com dívidas.
- Planeamento: [testamento](/guias/fazer-testamento) e doações antes da morte.

## Honorários
Dependem do trabalho envolvido, do valor e da complexidade da herança e de haver ou não litígio. Após a primeira consulta, enviamos uma proposta de honorários clara, antes de começar.

## Quando falar connosco
O mais cedo possível, idealmente antes da participação às Finanças: é nessa fase que se organizam os bens e se evitam erros que atrasam a partilha. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Um só advogado pode representar todos os herdeiros?", "a": "Pode, quando os herdeiros estão de acordo e não há interesses em conflito. Se surgir conflito entre eles, cada herdeiro deve ter o seu advogado."}, {"q": "Atendem herdeiros que vivem fora de Portugal?", "a": "Sim. As consultas podem ser feitas por videochamada e, com procuração, a advogada trata de todos os passos em Portugal."}]$c$::jsonb, 'rascunho', 19)
on conflict (lang, slug) do nothing;
