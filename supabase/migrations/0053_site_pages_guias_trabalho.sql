-- Guias de Direito do Trabalho (rascunho): o percurso do trabalhador (despedimento, saída, créditos, contratos,
-- assédio, acidentes) e do empregador (contratar, processo disciplinar). Uma página por pergunta.
-- Revistos e publicados pela sócia em Backoffice → Páginas do site.
-- • A página de serviço Direito do Trabalho e as suas traduções passam a ter o tema 'trabalho', que as liga aos guias.
-- • Não altera páginas que já existam com o mesmo endereço.
update public.site_pages set topic = 'trabalho'
where topic is null and kind = 'servico'
  and coalesce(translation_of, id) = (select id from public.site_pages where slug = 'direito-do-trabalho' and lang = 'pt' and translation_of is null);

insert into public.site_pages (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort) values
  ($c$fui-despedido-o-que-fazer$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Fui despedido: o que fazer$c$, $c$Fui despedido: o que fazer, prazos e direitos do trabalhador$c$, $c$O que fazer depois de um despedimento em Portugal: documentos a pedir, prazo de 60 dias para impugnar, compensação, contas finais e subsídio de desemprego.$c$, $c$Guia · Direito do Trabalho$c$, $c$Fui despedido: o que fazer e em que prazos$c$, $c$Depois de um despedimento, há um prazo que não pode falhar: em regra, o trabalhador tem 60 dias para impugnar o despedimento em tribunal, a contar da comunicação ou do fim do contrato. Antes de assinar qualquer documento, convém perceber que tipo de despedimento foi, se foi feito como a lei exige e quanto lhe é devido: compensação, férias, subsídios e outras contas finais. Este guia organiza os passos e liga para as respostas detalhadas.$c$, $c$## 1. Guarde tudo o que recebeu
- A carta ou comunicação de despedimento, o contrato, os recibos de vencimento e as mensagens trocadas com a empresa.
- Se o despedimento foi só verbal, anote a data, quem o comunicou e quem estava presente.

## 2. Não assine sem ler
Um "acordo de revogação" ou uma declaração de que "nada mais é devido" pode fazer perder direitos. Antes de assinar, confirme o que está a aceitar.

## 3. Perceba que despedimento foi
- **Por justa causa**, depois de um processo disciplinar.
- **Coletivo, por extinção do posto de trabalho ou por inadaptação**, com direito a compensação.
- **Fim de um contrato a termo**, que também dá direito a compensação (veja [contrato a termo](/guias/contrato-a-termo)).
- **Durante o período experimental**, em regra sem compensação (veja [período experimental](/guias/periodo-experimental)).

## 4. Prazos
- Impugnar o despedimento: em regra, 60 dias. Veja [despedimento ilícito](/guias/despedimento-ilicito).
- Reclamar créditos salariais: um ano a contar do dia seguinte ao fim do contrato.

## 5. O que lhe é devido
Compensação, quando a lei a prevê, e as contas finais: férias não gozadas, proporcionais de férias e subsídios, horas de formação e salários em atraso. Veja [indemnização por despedimento](/guias/indemnizacao-por-despedimento) e [contas finais](/guias/contas-finais-fim-do-contrato).

## 6. Subsídio de desemprego
O despedimento, o fim de um contrato a termo por iniciativa da empresa e a [rescisão com justa causa](/guias/rescisao-com-justa-causa) contam como desemprego involuntário. A empresa tem de entregar a declaração de situação de desemprego, e o pedido faz-se à Segurança Social no prazo de 90 dias.

## Quando falar com uma advogada
Logo que receba a comunicação, e sempre antes de assinar um acordo. Veja [preciso de advogado de trabalho?](/guias/advogado-de-trabalho) e a área de [Direito do Trabalho](/servicos/direito-do-trabalho).$c$, $c$[{"q": "Quanto tempo tenho para contestar um despedimento?", "a": "Em regra, 60 dias a contar da comunicação do despedimento ou, se for posterior, do fim do contrato. Nos despedimentos comunicados por escrito, a ação começa com um formulário entregue no tribunal."}, {"q": "Tenho direito a subsídio de desemprego se for despedido?", "a": "Em regra, sim, desde que tenha o prazo de garantia de descontos exigido pela Segurança Social. O pedido deve ser feito no prazo de 90 dias a contar do desemprego."}]$c$::jsonb, 'rascunho', 1),
  ($c$despedimento-ilicito$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Despedimento ilícito$c$, $c$Despedimento ilícito: como impugnar, prazos e o que pode receber$c$, $c$Quando um despedimento é ilícito em Portugal, como se impugna no prazo de 60 dias, reintegração ou indemnização de 15 a 45 dias por ano e salários intercalares.$c$, $c$Guia · Direito do Trabalho$c$, $c$Despedimento ilícito: como impugnar e o que pode receber$c$, $c$Um despedimento é ilícito quando não tem fundamento ou quando a empresa não cumpriu o procedimento que a lei exige. Nesse caso, o trabalhador pode impugná-lo em tribunal, em regra no prazo de 60 dias. Se o tribunal lhe der razão, tem direito aos salários que deixou de receber desde o despedimento e pode escolher entre voltar ao posto de trabalho ou receber uma indemnização.$c$, $c$## Quando um despedimento é ilícito
- Não há justa causa ou o motivo invocado não existe ou não é suficiente.
- Não houve processo disciplinar, ou o processo teve falhas graves, como a falta de nota de culpa ou de audição do trabalhador.
- É um despedimento verbal, sem qualquer procedimento.
- Foi motivado por razões discriminatórias, políticas, ideológicas, étnicas ou religiosas.
- Grávidas, puérperas, lactantes ou trabalhadores em licença parental: a lei exige o parecer prévio da entidade competente para a igualdade no trabalho.

## Como se impugna
- **Despedimento individual comunicado por escrito:** a ação começa com um formulário próprio, entregue no tribunal do trabalho no prazo de 60 dias. A empresa é depois chamada a justificar o despedimento.
- **Outros casos, como o despedimento verbal ou o coletivo:** seguem uma ação própria, com prazos específicos. Convém agir logo.

## O que pode receber
- **Salários intercalares:** as retribuições que deixou de receber desde o despedimento até à decisão, com alguns descontos, como o que ganhou noutro emprego entretanto.
- **Reintegração:** voltar ao mesmo posto de trabalho, sem perder antiguidade.
- **Ou indemnização em vez da reintegração:** entre 15 e 45 dias de retribuição base e diuturnidades por cada ano de antiguidade, com um mínimo de três meses. O valor depende da gravidade da ilicitude e da retribuição.
- Indemnização por danos não patrimoniais, quando os houver.

## E o subsídio de desemprego?
Pode pedi-lo enquanto o processo corre. Se depois receber salários intercalares, parte do subsídio terá de ser devolvida à Segurança Social.

## Veja também
[Fui despedido: o que fazer](/guias/fui-despedido-o-que-fazer), [indemnização por despedimento](/guias/indemnizacao-por-despedimento) e [preciso de advogado de trabalho?](/guias/advogado-de-trabalho).$c$, $c$[{"q": "Fui despedido verbalmente. É válido?", "a": "Não. Um despedimento sem procedimento escrito é ilícito. Guarde provas da data e das circunstâncias e procure aconselhamento rapidamente."}, {"q": "Se ganhar o processo, tenho de voltar para a empresa?", "a": "Não. Pode optar pela reintegração ou por uma indemnização de 15 a 45 dias de retribuição por cada ano de antiguidade, com o mínimo de três meses."}]$c$::jsonb, 'rascunho', 2),
  ($c$indemnizacao-por-despedimento$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Indemnização por despedimento$c$, $c$Indemnização por despedimento: como se calcula a compensação$c$, $c$Como se calcula a compensação por despedimento em Portugal: despedimento coletivo, extinção do posto, fim do contrato a termo e despedimento ilícito.$c$, $c$Guia · Direito do Trabalho$c$, $c$Indemnização por despedimento: quanto tem a receber$c$, $c$Nem todos os despedimentos dão direito a compensação. Têm direito o despedimento coletivo, a extinção do posto de trabalho, a inadaptação e o fim do contrato a termo por iniciativa da empresa. Desde maio de 2023, a compensação é de 14 dias de retribuição base e diuturnidades por ano de antiguidade no despedimento coletivo ou por extinção do posto, e de 24 dias no fim do contrato a termo. Para contratos antigos, o cálculo junta regras diferentes consoante os períodos.$c$, $c$## Compensação e indemnização não são o mesmo
- **Compensação:** é devida quando o contrato termina por motivos da empresa ou pelo fim do termo, sem culpa de ninguém.
- **Indemnização:** é devida quando o despedimento é ilícito, ou quando o trabalhador rescinde com justa causa. Varia entre 15 e 45 dias por ano, com mínimo de três meses (veja [despedimento ilícito](/guias/despedimento-ilicito) e [rescisão com justa causa](/guias/rescisao-com-justa-causa)).

## Quanto vale a compensação
- **Despedimento coletivo, extinção do posto ou inadaptação:** 14 dias de retribuição base e diuturnidades por ano completo de antiguidade, contados desde maio de 2023.
- **Fim do contrato a termo:** 24 dias por ano completo, também desde maio de 2023 (veja [contrato a termo](/guias/contrato-a-termo)).
- As frações de ano contam proporcionalmente.

## Contratos antigos
A lei mudou em 2012, em 2013 e em 2023, e cada período tem a sua regra. Um contrato que começou antes de novembro de 2012 é calculado por partes: os anos mais antigos valem mais dias por ano do que os recentes. Há ainda limites ao valor total da compensação e à retribuição considerada.

## O que não dá direito a compensação
- Despedimento com justa causa, se for lícito.
- Denúncia durante o [período experimental](/guias/periodo-experimental).
- Demissão por iniciativa do trabalhador (veja [demissão e aviso prévio](/guias/demissao-aviso-previo)).

## Não esqueça as contas finais
Além da compensação, recebe sempre férias, subsídios e outros créditos. Veja [contas finais](/guias/contas-finais-fim-do-contrato).

## Revogação por acordo
Quando empresa e trabalhador acordam o fim do contrato, o valor é negociado. Convém confirmar se o acordo permite receber subsídio de desemprego antes de assinar.$c$, $c$[{"q": "Quanto recebo por ano de trabalho num despedimento coletivo?", "a": "Desde maio de 2023, 14 dias de retribuição base e diuturnidades por cada ano completo. Os anos anteriores contam pelas regras em vigor em cada período, que eram, em regra, mais favoráveis para os mais antigos."}, {"q": "O fim de um contrato a termo dá direito a compensação?", "a": "Sim, quando o contrato acaba por iniciativa da empresa: 24 dias por cada ano completo de antiguidade, contados desde maio de 2023. Se for o trabalhador a não querer renovar, não há compensação."}]$c$::jsonb, 'rascunho', 3),
  ($c$rescisao-com-justa-causa$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Rescisão com justa causa$c$, $c$Rescisão com justa causa pelo trabalhador: salários em atraso$c$, $c$Quando o trabalhador pode rescindir com justa causa: salários em atraso, assédio, violação de direitos, prazo de 30 dias, indemnização e subsídio de desemprego.$c$, $c$Guia · Direito do Trabalho$c$, $c$Rescisão com justa causa: sair da empresa com direito a indemnização$c$, $c$O trabalhador pode pôr fim ao contrato de imediato, sem aviso prévio, quando a empresa falha gravemente com as suas obrigações. Os casos mais comuns são os salários em atraso, o assédio e a violação de direitos. A comunicação é feita por escrito, no prazo de 30 dias a contar do conhecimento dos factos. Se a justa causa for reconhecida, há direito a indemnização e a subsídio de desemprego.$c$, $c$## Motivos
- Falta de pagamento pontual da retribuição. Com salários em atraso há 60 dias, a lei presume que a falta é culposa.
- Violação culposa de garantias legais ou convencionais do trabalhador, como baixar o salário ou mudar as funções sem acordo.
- Aplicação de sanção abusiva.
- Falta de condições de segurança e saúde no trabalho.
- Ofensas à integridade física ou moral, à liberdade, honra ou dignidade, incluindo [assédio](/guias/assedio-no-trabalho).

## Como se faz
- Carta à empresa, de preferência registada com aviso de receção, que descreva os factos concretos que justificam a rescisão.
- Prazo: 30 dias a contar do conhecimento dos factos. Só os factos indicados na carta podem ser invocados depois em tribunal.
- Não é preciso aviso prévio.

## O que pode receber
- Indemnização de 15 a 45 dias de retribuição base e diuturnidades por cada ano de antiguidade, com mínimo de três meses, fixada pelo tribunal se a empresa não a pagar.
- As [contas finais](/guias/contas-finais-fim-do-contrato), incluindo os salários em atraso.
- Subsídio de desemprego: a rescisão com justa causa conta como desemprego involuntário. A Segurança Social pode pedir prova dos motivos, como uma declaração da ACT sobre os salários em atraso.

## Cuidado
Se o tribunal concluir que não havia justa causa, a rescisão vale como demissão sem aviso prévio e o trabalhador pode ter de indemnizar a empresa. Por isso, a carta deve ser bem fundamentada (veja [demissão e aviso prévio](/guias/demissao-aviso-previo)).

## Quando falar com uma advogada
Antes de enviar a carta: a forma como os factos são descritos decide o resultado. Veja a área de [Direito do Trabalho](/servicos/direito-do-trabalho).$c$, $c$[{"q": "Com quantos meses de salários em atraso posso rescindir?", "a": "Pode rescindir logo que haja falta culposa de pagamento. Com salários em atraso há 60 dias, a lei presume que a falta é culposa, o que torna a prova mais fácil."}, {"q": "Tenho direito a subsídio de desemprego se rescindir com justa causa?", "a": "Sim. A rescisão com justa causa por iniciativa do trabalhador conta como desemprego involuntário, desde que cumpra o prazo de garantia e prove os motivos."}]$c$::jsonb, 'rascunho', 4),
  ($c$demissao-aviso-previo$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Demissão e aviso prévio$c$, $c$Demissão: aviso prévio, carta e o que recebe ao sair da empresa$c$, $c$Como se demitir em Portugal: aviso prévio de 30 ou 60 dias (15 ou 30 no contrato a termo), carta de demissão, o que acontece sem aviso e contas finais.$c$, $c$Guia · Direito do Trabalho$c$, $c$Demissão: aviso prévio e como sair da empresa$c$, $c$O trabalhador pode demitir-se a qualquer momento, sem dar motivo, desde que cumpra o aviso prévio. No contrato sem termo, o aviso é de 30 dias até dois anos de antiguidade e de 60 dias a partir daí. No contrato a termo, é de 30 dias se o contrato tiver seis meses ou mais e de 15 dias se tiver menos. Quem se demite recebe as contas finais, mas não tem direito a compensação nem, em regra, a subsídio de desemprego.$c$, $c$## Aviso prévio
- **Contrato sem termo:** 30 dias com até dois anos de antiguidade; 60 dias com mais de dois anos. O contrato coletivo ou o contrato individual podem alargar o aviso até seis meses para cargos de direção ou de elevada responsabilidade.
- **Contrato a termo:** 30 dias se a duração do contrato for de seis meses ou mais; 15 dias se for inferior.
- Durante o [período experimental](/guias/periodo-experimental), em regra, não há aviso prévio.

## A carta de demissão
- Por escrito, com a data a partir da qual deixa de trabalhar.
- Entregue em mão, com cópia assinada pela empresa, ou por carta registada com aviso de receção.
- Pode revogar a demissão até ao sétimo dia seguinte à data em que chega à empresa, por escrito, salvo se a assinatura tiver sido reconhecida presencialmente.

## E se não cumprir o aviso?
O trabalhador tem de pagar à empresa uma indemnização igual à retribuição base e diuturnidades do período de aviso em falta. A empresa pode descontar esse valor nas contas finais, e pode ainda pedir outros danos que prove.

## O que recebe
As [contas finais](/guias/contas-finais-fim-do-contrato): férias não gozadas, proporcionais de férias e subsídios, e horas de formação não dadas. Não há compensação por antiguidade.

## Se a empresa não cumpre
Se sai porque a empresa não paga os salários ou viola os seus direitos, não deve apresentar uma demissão simples: pode ter direito a sair com indemnização e subsídio de desemprego. Veja [rescisão com justa causa](/guias/rescisao-com-justa-causa).$c$, $c$[{"q": "Posso sair antes do fim do aviso prévio se a empresa aceitar?", "a": "Sim. Se a empresa aceitar dispensar o aviso, convém ficar por escrito, para que não seja descontada nenhuma indemnização nas contas finais."}, {"q": "Quem se demite tem direito a subsídio de desemprego?", "a": "Em regra, não, porque o desemprego é voluntário. A exceção é a rescisão com justa causa, por exemplo por salários em atraso."}]$c$::jsonb, 'rascunho', 5),
  ($c$contas-finais-fim-do-contrato$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Contas finais no fim do contrato$c$, $c$Contas finais no fim do contrato: o que a empresa tem de pagar$c$, $c$O que recebe quando o contrato de trabalho acaba: férias não gozadas, proporcionais de férias, subsídio de férias e de Natal, formação, compensação e prazo para reclamar.$c$, $c$Guia · Direito do Trabalho$c$, $c$Contas finais: o que recebe quando o contrato acaba$c$, $c$Quando o contrato de trabalho termina, seja por despedimento, demissão ou fim do termo, a empresa tem de pagar as contas finais. Incluem as férias vencidas e não gozadas, os proporcionais de férias, de subsídio de férias e de subsídio de Natal do ano da saída, e as horas de formação que não foram dadas. O trabalhador tem um ano, a contar do dia seguinte ao fim do contrato, para reclamar o que não for pago.$c$, $c$## O que entra nas contas finais
- **Salário** dos dias trabalhados no último mês.
- **Férias vencidas e não gozadas** a 1 de janeiro desse ano, e o respetivo subsídio de férias.
- **Proporcionais do ano da saída:** férias, subsídio de férias e subsídio de Natal, em proporção do tempo trabalhado nesse ano.
- **Horas de formação** não proporcionadas: o trabalhador tem direito a 40 horas de formação por ano, e as horas em falta são pagas no fim do contrato, dentro de certos limites.
- **Horas extra, trabalho noturno ou outros valores** em dívida (veja [horas extra](/guias/horas-extra)).
- **Compensação**, quando a lei a prevê (veja [indemnização por despedimento](/guias/indemnizacao-por-despedimento)).

## Exemplo simples
Quem sai a 30 de junho, sem férias por gozar do ano anterior, recebe metade das férias, metade do subsídio de férias e metade do subsídio de Natal desse ano, além do salário de junho. Veja [férias e subsídios](/guias/ferias-subsidio-de-ferias-e-natal).

## Documentos que a empresa tem de entregar
- Certificado de trabalho, com as datas e as funções desempenhadas.
- Declaração de situação de desemprego, quando o desemprego é involuntário.

## Prazo para reclamar
Os créditos laborais prescrevem um ano depois do dia seguinte ao fim do contrato. Pode reclamar por escrito, fazer queixa à Autoridade para as Condições do Trabalho (ACT) ou avançar para tribunal.

## Cuidado com as declarações de quitação
Assinar uma declaração em que diz que "nada mais tem a receber" pode dificultar reclamações futuras. Confirme as contas antes de assinar.$c$, $c$[{"q": "A empresa pode pagar as contas finais mais tarde?", "a": "As contas finais devem ser pagas no fim do contrato. Se não forem, o trabalhador pode reclamar por escrito, fazer queixa à ACT ou recorrer ao tribunal, no prazo de um ano."}, {"q": "Se não gozei as férias, perco-as quando saio?", "a": "Não. As férias vencidas e não gozadas são pagas no fim do contrato, com o respetivo subsídio, além dos proporcionais do ano da saída."}]$c$::jsonb, 'rascunho', 6),
  ($c$ferias-subsidio-de-ferias-e-natal$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Férias e subsídios$c$, $c$Férias, subsídio de férias e de Natal: quanto e quando receber$c$, $c$Quantos dias de férias tem por ano, regras no ano de admissão e nos contratos curtos, como se calcula o subsídio de férias e quando é pago o subsídio de Natal.$c$, $c$Guia · Direito do Trabalho$c$, $c$Férias, subsídio de férias e subsídio de Natal$c$, $c$O trabalhador tem direito a 22 dias úteis de férias por ano, que se vencem a 1 de janeiro e se referem ao trabalho do ano anterior. Recebe também um subsídio de férias e um subsídio de Natal, cada um igual a um mês de retribuição. No ano de admissão, as regras são diferentes: tem direito a dois dias úteis por cada mês completo, até 20 dias, que pode gozar ao fim de seis meses.$c$, $c$## Férias
- 22 dias úteis por ano, gozados no ano em que se vencem.
- **No ano de admissão:** 2 dias úteis por cada mês completo de contrato, até 20 dias, gozados depois de seis meses completos de trabalho.
- **Contratos com menos de seis meses:** 2 dias úteis por cada mês completo, gozados até ao fim do contrato.
- As férias são marcadas por acordo. Sem acordo, a empresa marca-as entre 1 de maio e 31 de outubro, salvo regras diferentes do contrato coletivo.
- Não podem ser trocadas por dinheiro, a não ser no fim do contrato.

## Subsídio de férias
- Igual à retribuição base e às outras prestações pagas pelo modo específico de executar o trabalho, como o subsídio de turno.
- É pago, em regra, antes do início do período de férias, ou de forma proporcional quando as férias são gozadas em partes.

## Subsídio de Natal
- Igual a um mês de retribuição, pago até 15 de dezembro.
- No ano de admissão, no ano em que o contrato acaba e em caso de suspensão do contrato, é proporcional ao tempo de serviço.

## Duodécimos
O pagamento dos subsídios em duodécimos, isto é, repartidos pelos 12 meses, só é possível por acordo ou se o contrato coletivo o permitir.

## No fim do contrato
As férias por gozar e os proporcionais são pagos nas [contas finais](/guias/contas-finais-fim-do-contrato).

## Trabalho sazonal
Quem trabalha só na época alta também tem direito a férias e subsídios proporcionais. Veja [trabalho sazonal no Algarve](/guias/trabalho-sazonal-algarve).$c$, $c$[{"q": "Comecei a trabalhar em março. Quantos dias de férias tenho este ano?", "a": "Dois dias úteis por cada mês completo, até 20 dias, que pode gozar a partir de setembro, ao fim de seis meses. No ano seguinte, a 1 de janeiro, vencem-se os 22 dias úteis."}, {"q": "A empresa pode obrigar-me a gozar férias numa data que não quero?", "a": "Sem acordo, a empresa pode marcar as férias entre 1 de maio e 31 de outubro, salvo regras diferentes no contrato coletivo. Fora desse período, só por acordo."}]$c$::jsonb, 'rascunho', 7),
  ($c$horas-extra$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Horas extra$c$, $c$Horas extra: como se pagam, limites e descanso compensatório$c$, $c$Como se paga o trabalho suplementar em Portugal: acréscimos de 25% a 100%, regras acima de 100 horas por ano, limites anuais, banco de horas e como reclamar.$c$, $c$Guia · Direito do Trabalho$c$, $c$Horas extra: quanto valem e quais os limites$c$, $c$O trabalho prestado fora do horário normal é trabalho suplementar e tem de ser pago com um acréscimo. Até 100 horas por ano, o acréscimo é de 25% na primeira hora e 37,5% nas seguintes em dia útil, e de 50% em dia de descanso ou feriado. A partir das 100 horas anuais, os acréscimos sobem para 50%, 75% e 100%. A lei fixa limites: em regra, 175 horas por ano nas empresas com menos de 50 trabalhadores e 150 nas restantes.$c$, $c$## Quanto se paga
- **Até 100 horas por ano, dia útil:** mais 25% na primeira hora ou fração e mais 37,5% nas seguintes.
- **Até 100 horas por ano, descanso semanal ou feriado:** mais 50% por hora.
- **Acima de 100 horas por ano, dia útil:** mais 50% na primeira hora e mais 75% nas seguintes.
- **Acima de 100 horas por ano, descanso semanal ou feriado:** mais 100% por hora.
- O contrato coletivo pode prever valores diferentes.

## Limites
- 175 horas por ano em micro e pequenas empresas e 150 horas em médias e grandes empresas, salvo regras do contrato coletivo.
- Em regra, até 2 horas por dia normal de trabalho.
- O trabalho suplementar tem de ser prévia e expressamente determinado pela empresa, ou realizado de forma que esta não possa ignorar.

## Descanso compensatório
Quem trabalha no dia de descanso semanal obrigatório tem direito a um dia de descanso pago num dos três dias úteis seguintes.

## Banco de horas e adaptabilidade
Em certos regimes, como o banco de horas previsto no contrato coletivo ou aprovado em grupo, as horas a mais são compensadas com tempo livre ou pagas segundo as regras desse regime, e não como trabalho suplementar.

## Como provar e reclamar
- A empresa é obrigada a manter um registo dos tempos de trabalho, a que o trabalhador pode ter acesso.
- Guarde as suas próprias provas: escalas, mensagens e registos de entrada e saída.
- Pode fazer queixa à ACT ou reclamar em tribunal, até um ano depois do fim do contrato (veja [contas finais](/guias/contas-finais-fim-do-contrato)).

## Hotelaria e restauração
São setores com horários longos na época alta. Veja [trabalho sazonal no Algarve](/guias/trabalho-sazonal-algarve).$c$, $c$[{"q": "A empresa pode recusar pagar horas extra que não pediu?", "a": "Pode, se o trabalho não foi determinado pela empresa. Mas se a empresa sabia e aceitou que o trabalhador ficasse para além do horário, as horas contam como trabalho suplementar."}, {"q": "Posso recusar fazer horas extra?", "a": "Em regra, o trabalhador é obrigado a prestar trabalho suplementar, salvo se pedir dispensa por motivos atendíveis. Há exceções, por exemplo para grávidas e trabalhadores com filhos pequenos, em certas condições."}]$c$::jsonb, 'rascunho', 8),
  ($c$contrato-a-termo$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Contrato a termo$c$, $c$Contrato a termo: duração, renovações, motivos e compensação$c$, $c$Regras do contrato a termo certo e incerto em Portugal: motivos admitidos, duração máxima, renovações, aviso de não renovação, compensação e quando passa a efetivo.$c$, $c$Guia · Direito do Trabalho$c$, $c$Contrato a termo: regras, renovações e quando passa a efetivo$c$, $c$O contrato a termo só é válido para necessidades temporárias da empresa, como substituir um trabalhador ausente, um acréscimo excecional de atividade ou uma atividade sazonal, e o motivo tem de estar escrito no contrato de forma concreta. O contrato a termo certo dura, no máximo, dois anos, com até três renovações; o termo incerto, até quatro anos. Se estas regras não forem cumpridas, o contrato considera-se sem termo: o trabalhador passa a efetivo.$c$, $c$## Motivos admitidos
- Substituição de um trabalhador ausente ou impedido.
- Atividade sazonal ou com irregularidades no ciclo anual, como a época alta do turismo (veja [trabalho sazonal no Algarve](/guias/trabalho-sazonal-algarve)).
- Acréscimo excecional de atividade.
- Execução de uma tarefa ou obra determinada e não duradoura.
- Início de laboração de uma empresa ou de um estabelecimento, em certas condições, e contratação de desempregados de muito longa duração.

## Forma
O contrato tem de ser escrito e indicar o termo e o motivo, com os factos concretos que o justificam. Uma frase genérica, como "acréscimo de trabalho", não chega.

## Duração e renovações
- **Termo certo:** até dois anos, incluindo renovações. Pode ser renovado até três vezes, e a soma das renovações não pode exceder a duração inicial.
- **Termo incerto:** dura enquanto durar o motivo, até quatro anos.
- Ultrapassados estes limites, o contrato converte-se em contrato sem termo.

## Fim do contrato
- No termo certo, a empresa tem de comunicar a não renovação por escrito com 15 dias de antecedência; o trabalhador, com 8 dias. Sem comunicação, o contrato renova-se automaticamente, se a renovação for permitida.
- Se for a empresa a pôr fim ao contrato, o trabalhador tem direito a uma compensação de 24 dias de retribuição base e diuturnidades por ano completo, desde maio de 2023 (veja [indemnização por despedimento](/guias/indemnizacao-por-despedimento)).
- Recebe também as [contas finais](/guias/contas-finais-fim-do-contrato).

## Quando o contrato passa a efetivo
- Falta de contrato escrito, do motivo ou da sua justificação concreta.
- Motivo falso ou que não corresponde a uma necessidade temporária.
- Ultrapassagem da duração máxima ou do número de renovações.
- Continuação do trabalho depois do fim do contrato sem novo acordo, em certas situações.

## Período experimental
Também existe no contrato a termo, com duração mais curta (veja [período experimental](/guias/periodo-experimental)).$c$, $c$[{"q": "Quantas vezes pode ser renovado um contrato a termo certo?", "a": "Até três vezes, com uma duração total máxima de dois anos. A soma das renovações não pode ser superior à duração do contrato inicial."}, {"q": "Tenho direito a compensação quando o contrato a termo acaba?", "a": "Sim, se for a empresa a não renovar: 24 dias de retribuição base e diuturnidades por ano completo, desde maio de 2023. Se for o trabalhador a não querer renovar, não há compensação."}]$c$::jsonb, 'rascunho', 9),
  ($c$trabalho-sazonal-algarve$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Trabalho sazonal no Algarve$c$, $c$Trabalho sazonal no Algarve: contrato, horários e direitos$c$, $c$Direitos de quem trabalha na época alta no Algarve: contrato a termo, contratos de muito curta duração, horários, horas extra, férias e fim da época.$c$, $c$Guia · Direito do Trabalho$c$, $c$Trabalho sazonal no Algarve: o que diz a lei$c$, $c$No Algarve, a hotelaria, a restauração e o turismo contratam muitos trabalhadores só para a época alta. O trabalho sazonal é um motivo válido para um contrato a termo, mas os trabalhadores sazonais têm os mesmos direitos que os outros: contrato escrito, descanso semanal, pagamento das horas extra, férias e subsídios proporcionais e, no fim da época, compensação e acesso ao subsídio de desemprego, se cumprirem as condições.$c$, $c$## Que contrato
- **Contrato a termo por atividade sazonal:** escrito, com o motivo explicado (veja [contrato a termo](/guias/contrato-a-termo)).
- **Contrato de muito curta duração:** para atividade sazonal agrícola ou eventos turísticos, até 35 dias, sem forma escrita mas com comunicação à Segurança Social. A soma destes contratos com a mesma empresa não pode ultrapassar 70 dias de trabalho por ano. Ultrapassado o limite, o contrato considera-se feito por seis meses.
- Trabalhar sem contrato e sem descontos não retira direitos: a relação de trabalho pode ser reconhecida pela ACT ou pelo tribunal.

## Contrato coletivo
Na hotelaria e na restauração do Algarve aplicam-se, em regra, contratos coletivos do setor, que podem prever salários mínimos por categoria, subsídios e regras de horário mais favoráveis do que a lei. Pergunte à empresa qual se aplica e confirme as tabelas.

## Horários e descanso
- Horário normal: em regra, até 8 horas por dia e 40 por semana, salvo regimes de adaptabilidade ou banco de horas.
- Pelo menos um dia de descanso semanal, e um intervalo de descanso diário.
- O trabalho além do horário é [trabalho suplementar](/guias/horas-extra), pago com acréscimo.

## Fim da época
- Compensação de 24 dias por ano de antiguidade, proporcional ao tempo de contrato, se for a empresa a não renovar.
- [Contas finais](/guias/contas-finais-fim-do-contrato): proporcionais de férias, subsídio de férias e de Natal (veja [férias e subsídios](/guias/ferias-subsidio-de-ferias-e-natal)).
- Declaração de situação de desemprego, para pedir o subsídio de desemprego, se tiver os descontos necessários.

## Trabalhadores estrangeiros
Têm os mesmos direitos, independentemente da nacionalidade. A empresa é responsável por confirmar que o trabalhador tem autorização para trabalhar em Portugal.

## Para empregadores
Contratar bem na época alta evita problemas no fim dela. Veja [contratar um trabalhador](/guias/contratar-trabalhador-obrigacoes).$c$, $c$[{"q": "Trabalhei a época toda sem contrato escrito. Tenho direitos?", "a": "Sim. A existência de uma relação de trabalho não depende de papel assinado. Pode fazer queixa à ACT ou reclamar em tribunal os salários, férias e subsídios em falta, até um ano depois do fim do trabalho."}, {"q": "No fim da época tenho direito a subsídio de desemprego?", "a": "Se o contrato terminou por iniciativa da empresa e cumpre o prazo de garantia de descontos exigido pela Segurança Social, sim. O pedido faz-se no prazo de 90 dias."}]$c$::jsonb, 'rascunho', 10),
  ($c$periodo-experimental$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Período experimental$c$, $c$Período experimental: duração, aviso e direitos do trabalhador$c$, $c$Quanto dura o período experimental em Portugal (90, 180 ou 240 dias; 15 ou 30 no contrato a termo), aviso prévio, redução por estágio ou contrato anterior e direitos.$c$, $c$Guia · Direito do Trabalho$c$, $c$Período experimental: quanto dura e o que pode acontecer$c$, $c$No período experimental, empresa e trabalhador podem pôr fim ao contrato sem invocar justa causa e sem indemnização. Nos contratos sem termo, dura em regra 90 dias, 180 dias em cargos de complexidade técnica ou de elevada responsabilidade e 240 dias em cargos de direção. Nos contratos a termo, dura 30 dias se o contrato tiver seis meses ou mais e 15 dias se for mais curto. A partir de 60 dias de período experimental, quem põe fim ao contrato tem de dar aviso prévio.$c$, $c$## Duração
- **Contrato sem termo:** 90 dias para a generalidade dos trabalhadores; 180 dias para cargos de complexidade técnica, elevado grau de responsabilidade ou que exijam especial qualificação, e para desempregados de longa duração; 240 dias para cargos de direção ou quadros superiores.
- **Contrato a termo:** 30 dias se a duração for igual ou superior a seis meses; 15 dias se for inferior, ou no termo incerto que se preveja não ultrapassar esse limite.
- O contrato coletivo ou o contrato escrito podem reduzir o período experimental, mas não aumentá-lo.

## Redução ou exclusão
O período experimental é reduzido ou excluído quando o trabalhador já desempenhou as mesmas funções antes, por exemplo num contrato a termo ou num estágio profissional com avaliação positiva, consoante a duração desse trabalho anterior.

## Aviso prévio para pôr fim ao contrato
- Até 60 dias de período experimental: sem aviso.
- Mais de 60 dias: 7 dias de aviso.
- Mais de 120 dias: 15 dias de aviso.
- Sem aviso, é devida a retribuição correspondente ao aviso em falta.

## Limites
A liberdade de pôr fim ao contrato não é absoluta: não pode ser discriminatória nem abusiva, por exemplo por motivo de gravidez. Nos casos de desempregados de longa duração, a empresa tem de comunicar a cessação à ACT.

## O que recebe
Mesmo no período experimental, o trabalhador recebe o salário dos dias trabalhados e os proporcionais de férias e subsídios. Veja [contas finais](/guias/contas-finais-fim-do-contrato).

## Veja também
[Contrato a termo](/guias/contrato-a-termo) e [fui despedido: o que fazer](/guias/fui-despedido-o-que-fazer).$c$, $c$[{"q": "A empresa pode despedir-me no período experimental sem dar motivo?", "a": "Sim, em regra, sem justa causa nem indemnização. Mas não pode fazê-lo por motivos discriminatórios, e a partir de 60 dias de período experimental tem de dar aviso prévio."}, {"q": "O estágio que fiz na mesma empresa conta para o período experimental?", "a": "Pode contar. Um estágio profissional com avaliação positiva, nas mesmas funções, reduz ou exclui o período experimental, consoante a sua duração."}]$c$::jsonb, 'rascunho', 11),
  ($c$assedio-no-trabalho$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Assédio no trabalho$c$, $c$Assédio moral no trabalho: o que é, provas e como reagir$c$, $c$O que é assédio moral ou sexual no trabalho em Portugal, que provas reunir, queixa à ACT, indemnização, rescisão com justa causa e proteção de quem denuncia.$c$, $c$Guia · Direito do Trabalho$c$, $c$Assédio no trabalho: o que é e como reagir$c$, $c$Assédio é o comportamento indesejado, repetido ou não, que tem o objetivo ou o efeito de perturbar ou constranger a pessoa, afetar a sua dignidade ou criar um ambiente intimidativo, hostil, degradante, humilhante ou desestabilizador. É proibido e pode ser moral ou sexual. A vítima tem direito a indemnização, pode fazer queixa à ACT e pode rescindir o contrato com justa causa. A lei protege quem denuncia e as testemunhas contra represálias.$c$, $c$## Exemplos
- Humilhações, gritos e críticas sistemáticas em frente a colegas.
- Isolamento: deixar de dar trabalho, retirar funções, excluir de reuniões.
- Atribuição de tarefas impossíveis, inúteis ou muito abaixo das funções.
- Pressão para que o trabalhador se despeça.
- Comentários, convites ou contactos de natureza sexual indesejados.

## Reunir provas
- Registe datas, factos, palavras usadas e quem estava presente.
- Guarde e-mails, mensagens e documentos.
- Identifique testemunhas.
- Relatórios médicos ou psicológicos ajudam a provar os efeitos na saúde.

## O que pode fazer
- **Comunicar internamente**, segundo o código de conduta que as empresas com sete ou mais trabalhadores são obrigadas a ter.
- **Queixa à ACT**, que pode inspecionar e aplicar coimas.
- **[Rescisão com justa causa](/guias/rescisao-com-justa-causa)**, com direito a indemnização e a subsídio de desemprego.
- **Ação em tribunal**, para pedir indemnização pelos danos patrimoniais e não patrimoniais.
- Quando os factos são crime, como ameaças, coação ou importunação sexual, pode haver também queixa criminal.

## Proteção de quem denuncia
O trabalhador que denuncia e as testemunhas não podem ser alvo de sanções disciplinares por causa disso, salvo se agirem com dolo. Uma sanção aplicada até um ano depois da denúncia presume-se abusiva.

## Quando falar com uma advogada
Antes de sair da empresa ou de enviar comunicações formais: a estratégia e as provas decidem o resultado. Veja a área de [Direito do Trabalho](/servicos/direito-do-trabalho).$c$, $c$[{"q": "Um único episódio pode ser assédio?", "a": "Pode. A lei não exige repetição: um comportamento grave que afete a dignidade do trabalhador ou crie um ambiente hostil pode bastar. Na prática, os casos mais frequentes envolvem condutas repetidas."}, {"q": "Se fizer queixa, a empresa pode despedir-me?", "a": "Não por causa da queixa. A lei protege quem denuncia e as testemunhas, e uma sanção aplicada até um ano depois da denúncia presume-se abusiva."}]$c$::jsonb, 'rascunho', 12),
  ($c$acidente-de-trabalho$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Acidente de trabalho$c$, $c$Acidente de trabalho: o que fazer, seguro e indemnização$c$, $c$O que fazer após um acidente de trabalho em Portugal: participação, seguro obrigatório, acidente no trajeto, incapacidade, indemnizações e tribunal.$c$, $c$Guia · Direito do Trabalho$c$, $c$Acidente de trabalho: passos, seguro e indemnização$c$, $c$Todas as empresas são obrigadas a ter seguro de acidentes de trabalho. Depois de um acidente, o trabalhador deve comunicá-lo à empresa, em regra no prazo de 48 horas, e a empresa participa-o à seguradora. A seguradora paga o tratamento e as indemnizações pelo tempo de incapacidade. Se houver desacordo, por exemplo sobre o grau de incapacidade, o processo corre no tribunal do trabalho, com intervenção do Ministério Público.$c$, $c$## O que é acidente de trabalho
- O acidente no local e no tempo de trabalho que causa lesão, doença ou morte.
- Também o acidente no trajeto entre casa e o trabalho, em certas condições.
- E outros casos, como acidentes em deslocações ao serviço da empresa ou durante formação.

## O que fazer
- Receba assistência médica e guarde os documentos clínicos.
- Comunique o acidente à empresa, verbalmente ou por escrito, em regra nas 48 horas seguintes.
- Identifique testemunhas.
- A empresa participa o acidente à seguradora, que passa a acompanhar o tratamento.

## O que a seguradora paga
- Assistência médica, medicamentos, transportes e reabilitação.
- **Incapacidade temporária:** uma indemnização calculada sobre a retribuição, em regra 70% nos primeiros 12 meses e 75% a partir daí, na incapacidade absoluta.
- **Incapacidade permanente:** uma pensão ou um capital, consoante o grau.
- Em caso de morte, pensões aos familiares e despesas de funeral.

## Quando há desacordo
- O processo começa no tribunal do trabalho, numa fase conciliatória dirigida pelo Ministério Público, que pode patrocinar o trabalhador.
- Se não houver acordo, segue-se uma fase contenciosa, com exames médicos e decisão do juiz.
- Prazo: o direito de ação caduca um ano depois da alta clínica formalmente comunicada.

## Se a empresa não tinha seguro
A empresa responde diretamente. Se não pagar, o Fundo de Acidentes de Trabalho pode assegurar as prestações.

## Proteção no emprego
O trabalhador acidentado não pode ser despedido por causa do acidente, e a empresa deve adaptar as funções quando há incapacidade parcial. Veja [despedimento ilícito](/guias/despedimento-ilicito).$c$, $c$[{"q": "Um acidente a caminho do trabalho conta como acidente de trabalho?", "a": "Pode contar, se acontecer no trajeto normal entre a casa e o local de trabalho, sem desvios ou interrupções que não sejam justificados."}, {"q": "Quanto tempo tenho para reclamar uma indemnização por acidente de trabalho?", "a": "O direito de ação caduca um ano depois da alta clínica formalmente comunicada ao trabalhador. Convém não esperar pelo fim desse prazo."}]$c$::jsonb, 'rascunho', 13),
  ($c$contratar-trabalhador-obrigacoes$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Contratar um trabalhador$c$, $c$Contratar um trabalhador em Portugal: obrigações do empregador$c$, $c$O que a empresa tem de fazer ao contratar: contrato, comunicação à Segurança Social, seguro de acidentes, informação ao trabalhador e estrangeiros.$c$, $c$Guia · Direito do Trabalho$c$, $c$Contratar um trabalhador: obrigações da empresa$c$, $c$Antes de o trabalhador começar, a empresa tem de comunicar a admissão à Segurança Social e ter seguro de acidentes de trabalho. Tem também de informar o trabalhador, por escrito, sobre os elementos essenciais do contrato, aplicar o contrato coletivo do setor quando exista, organizar a segurança e saúde no trabalho e manter o registo dos tempos de trabalho. Os erros mais comuns, como contratos a termo mal justificados, saem caros mais tarde.$c$, $c$## Antes do primeiro dia
- **Comunicação de admissão à Segurança Social**, até ao início do contrato, em regra nas 24 horas anteriores.
- **Seguro de acidentes de trabalho** que cubra o novo trabalhador (veja [acidente de trabalho](/guias/acidente-de-trabalho)).
- **Contrato escrito**, obrigatório no contrato a termo e noutros casos, e sempre recomendável.

## Informação ao trabalhador
A empresa tem de informar por escrito, entre outros pontos, a identificação das partes, o local de trabalho, a categoria e funções, a retribuição, o horário, a duração das férias, o período experimental, os prazos de aviso prévio e o contrato coletivo aplicável.

## Escolher o contrato certo
- Contrato sem termo, a regra.
- [Contrato a termo](/guias/contrato-a-termo), só para necessidades temporárias e com o motivo concreto escrito.
- Contrato de muito curta duração, para picos sazonais (veja [trabalho sazonal no Algarve](/guias/trabalho-sazonal-algarve)).

## Durante o contrato
- Pagar pelo menos o salário mínimo nacional ou o valor do contrato coletivo, se for superior.
- Registo dos tempos de trabalho e pagamento das [horas extra](/guias/horas-extra).
- Serviços de segurança e saúde no trabalho e exames de medicina do trabalho.
- 40 horas de formação por ano por trabalhador.
- Código de conduta contra o assédio, nas empresas com sete ou mais trabalhadores.

## Trabalhadores estrangeiros
Confirme que o trabalhador tem título que o autorize a trabalhar em Portugal e guarde cópia. Contratar quem não tem autorização pode dar origem a coimas e responsabilidade criminal.

## Quando as coisas correm mal
Se for preciso sancionar ou despedir, siga o procedimento. Veja [processo disciplinar](/guias/processo-disciplinar).$c$, $c$[{"q": "Posso contratar a termo um trabalhador só para testar?", "a": "Não. Para testar o trabalhador existe o período experimental. O contrato a termo exige uma necessidade temporária concreta, escrita no contrato; sem ela, o contrato considera-se sem termo."}, {"q": "O que acontece se não comunicar a admissão à Segurança Social?", "a": "É uma contraordenação, e a lei presume que o trabalhador começou a trabalhar no início do ano civil anterior, o que pode levar a pagar contribuições em atraso."}]$c$::jsonb, 'rascunho', 14),
  ($c$processo-disciplinar$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Processo disciplinar$c$, $c$Processo disciplinar: prazos, nota de culpa e despedimento$c$, $c$Como funciona o processo disciplinar em Portugal: prazo de 60 dias, nota de culpa, resposta em 10 dias úteis, decisão, sanções e despedimento com justa causa.$c$, $c$Guia · Direito do Trabalho$c$, $c$Processo disciplinar: como funciona e que prazos cumprir$c$, $c$Para aplicar uma sanção ou despedir com justa causa, a empresa tem de seguir um processo disciplinar com prazos rigorosos. Tem 60 dias, a contar do conhecimento da infração, para o iniciar, e a infração prescreve um ano depois de praticada. No despedimento, a empresa envia uma nota de culpa, o trabalhador tem 10 dias úteis para responder e a decisão tem de ser tomada em 30 dias. Uma falha de procedimento pode tornar o despedimento ilícito.$c$, $c$## Sanções possíveis
- Repreensão e repreensão registada.
- Sanção pecuniária e perda de dias de férias, dentro de limites legais.
- Suspensão do trabalho com perda de retribuição e antiguidade.
- Despedimento sem indemnização ou compensação, nos casos de justa causa.

A sanção tem de ser proporcional à gravidade da infração e à culpa do trabalhador.

## Prazos
- **60 dias** para iniciar o processo, a contar do momento em que a empresa ou o superior hierárquico com competência disciplinar teve conhecimento da infração.
- **Um ano** para a infração prescrever, salvo se os factos forem também crime.
- **10 dias úteis** para o trabalhador responder à nota de culpa e pedir diligências de prova.
- **30 dias** para a decisão, depois da última diligência; passado esse prazo, o direito de aplicar a sanção caduca.

## Despedimento com justa causa
- **Nota de culpa:** descrição detalhada dos factos, com a intenção de despedimento.
- **Resposta do trabalhador** e diligências de prova, como ouvir testemunhas.
- **Decisão fundamentada**, por escrito, comunicada ao trabalhador.
- A empresa pode suspender preventivamente o trabalhador durante o processo, mantendo o pagamento da retribuição.

## Microempresas
Nas empresas com menos de dez trabalhadores, algumas formalidades são simplificadas, mas a nota de culpa, a defesa do trabalhador e a decisão fundamentada continuam a ser obrigatórias.

## Para o trabalhador
Se receber uma nota de culpa, responda dentro do prazo e indique as suas provas: é a sua defesa. Se for despedido, veja [despedimento ilícito](/guias/despedimento-ilicito).

## Quando falar com uma advogada
Antes de enviar a nota de culpa, no caso da empresa, ou logo que a receba, no caso do trabalhador. Veja a área de [Direito do Trabalho](/servicos/direito-do-trabalho).$c$, $c$[{"q": "A empresa descobriu uma falta há três meses. Ainda pode abrir processo disciplinar?", "a": "Em regra, não. O processo tem de começar nos 60 dias seguintes ao conhecimento da infração pela empresa ou pelo superior com competência disciplinar."}, {"q": "Quanto tempo tenho para responder a uma nota de culpa?", "a": "10 dias úteis. Na resposta, pode apresentar a sua versão dos factos, juntar documentos e indicar testemunhas."}]$c$::jsonb, 'rascunho', 15),
  ($c$advogado-de-trabalho$c$, 'pt', 'guia', 'trabalho', 'Albufeira', $c$Preciso de advogado de trabalho?$c$, $c$Preciso de advogado de trabalho? Quando compensa e quanto custa$c$, $c$Quando compensa ter advogado de trabalho: despedimento, rescisão, créditos, acidente, assédio e, do lado da empresa, contratos e processos disciplinares.$c$, $c$Guia · Direito do Trabalho$c$, $c$Preciso de advogado de direito do trabalho?$c$, $c$Nem sempre. Uma queixa à Autoridade para as Condições do Trabalho (ACT) pode resolver salários em atraso ou falhas de registo, e o Ministério Público pode patrocinar trabalhadores em certas ações. O advogado compensa quando há prazos curtos e decisões difíceis de desfazer: um despedimento, uma rescisão com justa causa, um acordo de saída, um processo disciplinar ou uma indemnização por acidente ou assédio.$c$, $c$## Para trabalhadores
- Analisar um despedimento e impugná-lo no prazo de 60 dias (veja [despedimento ilícito](/guias/despedimento-ilicito)).
- Rever um acordo de revogação antes de assinar.
- Preparar uma [rescisão com justa causa](/guias/rescisao-com-justa-causa), cuja carta decide o resultado.
- Calcular e reclamar [contas finais](/guias/contas-finais-fim-do-contrato), horas extra e compensações.
- Casos de [assédio](/guias/assedio-no-trabalho) e [acidentes de trabalho](/guias/acidente-de-trabalho).

## Para empresas
- Escolher e redigir os contratos (veja [contratar um trabalhador](/guias/contratar-trabalhador-obrigacoes)).
- Conduzir [processos disciplinares](/guias/processo-disciplinar) sem falhas de procedimento.
- Negociar saídas por acordo e preparar despedimentos por extinção do posto de trabalho.
- Responder a inspeções da ACT e a ações em tribunal.

## Honorários
Dependem do trabalho envolvido e de haver ou não processo em tribunal. Após a primeira consulta, enviamos uma proposta de honorários clara, antes de começar.

## Quando falar connosco
Logo que receba uma comunicação da empresa ou do trabalhador, e sempre antes de assinar. Atendemos presencialmente em Albufeira ou por videochamada, em português, inglês e francês. Veja a área de [Direito do Trabalho](/servicos/direito-do-trabalho) e o guia [fui despedido: o que fazer](/guias/fui-despedido-o-que-fazer).$c$, $c$[{"q": "Posso fazer queixa à ACT sem advogado?", "a": "Sim. A queixa à ACT é gratuita e não exige advogado. A ACT pode inspecionar a empresa e aplicar coimas, mas não decide indemnizações: essas são pedidas em tribunal."}, {"q": "Atendem empresas e trabalhadores?", "a": "Sim, desde que não haja conflito de interesses: nunca representamos as duas partes no mesmo assunto."}]$c$::jsonb, 'rascunho', 16)
on conflict (lang, slug) do nothing;
