-- Guias de Contencioso e Arbitragem (rascunho): o percurso de quem vai a tribunal ou procura alternativas
-- (ação cível, citação, custos, prescrição, julgados de paz, arbitragem, penhora). Uma página por pergunta.
-- Revistos e publicados pela sócia em Backoffice → Páginas do site.
-- • A página de serviço Contencioso e Arbitragem e as suas traduções passam a ter o tema 'contencioso', que as liga aos guias.
-- • Não altera páginas que já existam com o mesmo endereço.
update public.site_pages set topic = 'contencioso'
where topic is null and kind = 'servico'
  and coalesce(translation_of, id) = (select id from public.site_pages where slug = 'contencioso-e-arbitragem' and lang = 'pt' and translation_of is null);

insert into public.site_pages (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort) values
  ($c$acao-em-tribunal-como-funciona$c$, 'pt', 'guia', 'contencioso', 'Albufeira', $c$Como funciona uma ação em tribunal$c$, $c$Ação em tribunal: como funciona um processo civil em Portugal$c$, $c$As fases de uma ação cível em Portugal: petição inicial, citação, contestação em 30 dias, audiência prévia, julgamento, sentença e recurso. Prazos e alternativas.$c$, $c$Guia · Contencioso e Arbitragem$c$, $c$Ir a tribunal: como funciona uma ação cível$c$, $c$Uma ação cível começa com a petição inicial, em que quem reclama expõe os factos e o que pede. A outra parte é citada e tem, em regra, 30 dias para contestar. Segue-se, muitas vezes, uma audiência prévia, o julgamento com testemunhas e a sentença, de que se pode recorrer em 30 dias. Antes de avançar, convém ponderar alternativas mais rápidas e baratas, como a negociação, a mediação, os julgados de paz ou a injunção.$c$, $c$## Antes do processo
- Reunir a prova: contratos, faturas, mensagens, fotografias, testemunhas.
- Enviar uma carta a reclamar, com prazo para responder: muitas vezes resolve o assunto.
- Confirmar os prazos: alguns direitos prescrevem ou caducam (veja [prazos de prescrição](/guias/prazos-de-prescricao)).
- Ponderar as alternativas: para dívidas, a [injunção](/guias/injuncao); para valores até 15 000 €, os [julgados de paz e a mediação](/guias/julgados-de-paz-e-mediacao).

## As fases
1. **Petição inicial:** quem reclama descreve os factos, junta a prova e indica o que pede.
2. **Citação:** a outra parte é chamada ao processo.
3. **Contestação:** em regra, 30 dias para responder (veja [fui citado para uma ação](/guias/fui-citado-para-uma-acao)).
4. **Audiência prévia:** o juiz tenta o acordo, delimita o que está em discussão e marca o julgamento.
5. **Julgamento:** ouvem-se as partes e as testemunhas e analisa-se a prova.
6. **Sentença:** o juiz decide.
7. **Recurso:** em regra, 30 dias para recorrer, quando o valor o permite.

## Depois da sentença
Se quem perdeu não cumprir, a sentença permite avançar para a execução e a penhora de bens. Veja [penhora](/guias/penhora-o-que-pode-ser-penhorado).

## Quanto tempo e quanto custa
Uma ação contestada demora, em regra, de um a vários anos até à sentença final. Há taxas de justiça e honorários. Veja [quanto custa um processo em tribunal](/guias/quanto-custa-um-processo).

## Quando falar com uma advogada
Antes de enviar a primeira carta ou logo que receba uma citação. Veja [preciso de advogado para ir a tribunal?](/guias/advogado-de-contencioso) e a área de [Contencioso e Arbitragem](/servicos/contencioso-e-arbitragem).$c$, $c$[{"q": "Quanto tempo demora um processo em tribunal?", "a": "Depende muito da complexidade, da oposição da outra parte e do tribunal. Uma ação contestada demora, em regra, de um a vários anos, mais se houver recurso. Por isso, um acordo antes ou durante o processo é muitas vezes a melhor solução."}, {"q": "É obrigatório ter advogado?", "a": "Em regra, sim, quando o valor da ação é superior a 5 000 € e sempre nos recursos. Abaixo disso, a lei não o exige, mas um advogado ajuda a preparar a prova e a evitar erros de prazo."}]$c$::jsonb, 'rascunho', 1),
  ($c$fui-citado-para-uma-acao$c$, 'pt', 'guia', 'contencioso', 'Albufeira', $c$Fui citado para uma ação$c$, $c$Fui citado para uma ação em tribunal: prazos e o que fazer$c$, $c$O que fazer quando recebe uma citação do tribunal em Portugal: prazo de 30 dias para contestar, dilações, revelia, execução e oposição em 20 dias.$c$, $c$Guia · Contencioso e Arbitragem$c$, $c$Fui citado para uma ação: o que fazer$c$, $c$Receber uma citação significa que alguém iniciou um processo contra si. Na ação comum, tem, em regra, 30 dias para contestar, a que podem somar-se alguns dias de dilação, por exemplo se foi citado através de outra pessoa ou se vive no estrangeiro. Se não contestar, os factos alegados podem ser considerados confessados e a ação ser decidida contra si. Numa execução, o prazo para se opor é de 20 dias.$c$, $c$## Primeiro: identificar o tipo de processo
- **Ação declarativa:** alguém pede ao tribunal que reconheça um direito ou uma dívida. Prazo habitual para contestar: 30 dias.
- **Execução:** alguém já tem um título, como uma sentença ou uma injunção não contestada, e pede a penhora. Prazo para oposição: 20 dias.
- **Injunção:** o prazo é de 15 dias para pagar ou deduzir oposição (veja [injunção](/guias/injuncao)).
- **Processos urgentes ou especiais:** podem ter prazos mais curtos.

## Como se contam os prazos
- Os prazos judiciais correm de forma contínua, mas suspendem-se nas férias judiciais, salvo nos processos urgentes.
- Se o fim do prazo calhar num dia em que o tribunal está fechado, passa para o dia útil seguinte.
- Pode haver dilação, um prazo adicional, por exemplo quando a citação foi feita a outra pessoa ou quando o citado vive fora da comarca ou no estrangeiro.

## Se não responder
Na ação declarativa, a falta de contestação leva, em regra, a que os factos alegados se considerem confessados. A decisão pode depois servir para penhorar os seus bens.

## O que fazer já
- Guardar o envelope e anotar a data em que recebeu a citação.
- Reunir os documentos sobre o assunto.
- Falar com uma advogada o mais cedo possível: a contestação tem de ser preparada dentro do prazo, e em muitas ações é obrigatório advogado.

## Veja também
[Como funciona uma ação em tribunal](/guias/acao-em-tribunal-como-funciona) e [penhora](/guias/penhora-o-que-pode-ser-penhorado).$c$, $c$[{"q": "Recebi uma citação mas estava fora. O prazo já começou?", "a": "Depende da forma como foi feita a citação. Há regras próprias quando a carta é recebida por outra pessoa ou deixada em aviso. Leve a citação a uma advogada para confirmar a data exata a partir da qual o prazo conta."}, {"q": "Posso pedir mais tempo para contestar?", "a": "Em certos casos, sim, por exemplo quando há motivo justificado e a ação é complexa, mas a prorrogação não é automática. O mais seguro é preparar a contestação dentro do prazo normal."}]$c$::jsonb, 'rascunho', 2),
  ($c$quanto-custa-um-processo$c$, 'pt', 'guia', 'contencioso', 'Albufeira', $c$Quanto custa um processo$c$, $c$Quanto custa um processo em tribunal: taxas, custas e honorários$c$, $c$Os custos de uma ação em tribunal em Portugal: taxa de justiça, custas de parte, honorários de advogado, quem paga no fim e apoio judiciário.$c$, $c$Guia · Contencioso e Arbitragem$c$, $c$Quanto custa um processo em tribunal?$c$, $c$Um processo em tribunal tem três tipos de custos: a taxa de justiça, que cada parte paga e que depende do valor da ação; outros encargos, como perícias; e os honorários de advogado. No fim, quem perde paga as custas e uma parte das despesas de quem ganhou, mas raramente cobre tudo. Quem tem poucos rendimentos pode pedir apoio judiciário à Segurança Social.$c$, $c$## Taxa de justiça
- É paga por cada parte, ao entrar no processo, e calculada em unidades de conta, em função do valor da ação.
- Em ações mais complexas, pode haver uma taxa adicional no fim.

## Encargos
Perícias, deslocações, traduções e outras despesas do processo.

## Honorários de advogado
Dependem da complexidade, do tempo e da fase do processo. Após a primeira consulta, enviamos uma proposta de honorários clara, antes de começar.

## Quem paga no fim
- Quem perde é condenado nas custas.
- Quem ganha pode pedir à outra parte as custas de parte: a taxa de justiça que pagou e uma compensação pelos honorários, dentro de limites legais.
- Se cada parte ganhar em parte, as custas dividem-se na proporção.

## Alternativas mais baratas
- [Injunção](/guias/injuncao) para cobrar dívidas.
- [Julgados de paz e mediação](/guias/julgados-de-paz-e-mediacao), para valores até 15 000 €.
- Um acordo, antes ou durante o processo, que poupa tempo e custos a ambas as partes.

## Apoio judiciário
Pede-se à Segurança Social, com base nos rendimentos do agregado familiar. Pode dispensar o pagamento da taxa de justiça e incluir a nomeação de um advogado.$c$, $c$[{"q": "Quem ganha o processo recupera o que pagou ao advogado?", "a": "Em parte. As custas de parte incluem uma compensação pelos honorários, mas limitada por lei, por isso raramente cobrem tudo o que foi pago."}, {"q": "Quanto é a taxa de justiça?", "a": "Depende do valor da ação e do tipo de processo. É fixada em unidades de conta, segundo uma tabela legal. Na primeira consulta indicamos o valor aplicável ao seu caso."}]$c$::jsonb, 'rascunho', 3),
  ($c$prazos-de-prescricao$c$, 'pt', 'guia', 'contencioso', 'Albufeira', $c$Prazos de prescrição$c$, $c$Prazos de prescrição em Portugal: quanto tempo tem para reclamar$c$, $c$Os principais prazos de prescrição em Portugal: 20 anos, 5 anos, 3 anos para indemnizações, prescrições presuntivas, dívidas de serviços e como se interrompe o prazo.$c$, $c$Guia · Contencioso e Arbitragem$c$, $c$Prazos de prescrição: quanto tempo tem para reclamar$c$, $c$A prescrição é a perda do direito de exigir uma dívida ou uma indemnização por não ter sido exercido no prazo legal. O prazo geral é de 20 anos, mas muitos são bastante mais curtos: 5 anos para rendas e juros, 3 anos para indemnizações por danos, e apenas 6 meses para dívidas de serviços como a eletricidade ou as telecomunicações. Uma citação ou o reconhecimento da dívida interrompem o prazo.$c$, $c$## Prazos principais
- **20 anos:** prazo geral, por exemplo para a maioria das dívidas de contratos.
- **5 anos:** rendas, juros, quotas de condomínio e outras prestações periódicas.
- **3 anos:** indemnização por danos fora de um contrato, como um acidente, contados desde que o lesado soube do seu direito.
- **6 meses ou 2 anos (prescrições presuntivas):** certas dívidas do dia a dia, como as de comerciantes a consumidores, presumem-se pagas ao fim desse tempo.
- **6 meses:** serviços públicos essenciais, como água, luz, gás e telecomunicações, contados desde a prestação do serviço.
- **1 ano:** créditos laborais, a contar do fim do contrato de trabalho.

## Interromper o prazo
- A citação ou a notificação judicial do devedor.
- O reconhecimento da dívida pelo devedor, por exemplo um pagamento parcial ou uma proposta de pagamento por escrito.
- Depois da interrupção, o prazo recomeça do início.

## Prescrição e caducidade
A caducidade é diferente: é o prazo para praticar um ato ou propor uma ação, e em regra não se interrompe. Por exemplo, a impugnação de deliberações ou a denúncia de defeitos têm prazos de caducidade curtos.

## A prescrição tem de ser invocada
O tribunal não a aplica por iniciativa própria: quem é demandado tem de a alegar na contestação (veja [fui citado para uma ação](/guias/fui-citado-para-uma-acao)).

## Quando falar com uma advogada
Logo que perceba que tem um direito a reclamar ou uma dívida antiga a ser cobrada: o prazo pode estar perto do fim. Veja a área de [Contencioso e Arbitragem](/servicos/contencioso-e-arbitragem).$c$, $c$[{"q": "Uma dívida antiga ainda pode ser cobrada?", "a": "Pode, se não tiver prescrito. Se o prazo já passou, o devedor pode invocar a prescrição e deixar de ser obrigado a pagar. Mas tem de a invocar: se pagar, não pode depois pedir o dinheiro de volta."}, {"q": "Uma carta a cobrar interrompe a prescrição?", "a": "Uma carta simples, em regra, não. O prazo interrompe-se com a citação ou notificação judicial, ou com o reconhecimento da dívida pelo devedor."}]$c$::jsonb, 'rascunho', 4),
  ($c$julgados-de-paz-e-mediacao$c$, 'pt', 'guia', 'contencioso', 'Albufeira', $c$Julgados de paz e mediação$c$, $c$Julgados de paz e mediação: resolver conflitos sem tribunal$c$, $c$Como funcionam os julgados de paz em Portugal (até 15 000 €, taxa de 70 €), a mediação, os centros de arbitragem de consumo e quando compensam.$c$, $c$Guia · Contencioso e Arbitragem$c$, $c$Julgados de paz e mediação: alternativas ao tribunal$c$, $c$Os julgados de paz resolvem conflitos civis de valor até 15 000 €, de forma rápida e barata: a taxa é de 70 €, paga por quem perde, ou de 25 € por parte se houver acordo na mediação. Não tratam de família, heranças nem trabalho. A mediação, dentro ou fora dos julgados de paz, ajuda as partes a chegar a um acordo com a ajuda de um mediador. Para conflitos de consumo, há centros de arbitragem gratuitos ou de baixo custo.$c$, $c$## Julgados de paz
- Conflitos civis até 15 000 €, como dívidas, condomínio, arrendamento, responsabilidade civil e direitos sobre bens.
- Não tratam de família, heranças, trabalho nem crimes.
- Começa-se, em regra, por uma sessão de mediação. Sem acordo, segue para julgamento, com uma decisão rápida.
- A presença de advogado não é obrigatória, mas é possível e muitas vezes útil.
- Só funcionam em alguns concelhos: é preciso confirmar se há um competente para o seu caso.

## Mediação
- Um mediador imparcial ajuda as partes a negociar.
- O acordo pode ser homologado, ganhando a força de uma sentença.
- Funciona bem em conflitos entre vizinhos, sócios, familiares ou parceiros de negócio que querem manter a relação.

## Arbitragem de consumo
Conflitos entre consumidores e empresas, como compras, reparações ou serviços, podem ir a centros de arbitragem de consumo, com custos baixos ou nulos. Para empresas aderentes, a decisão é obrigatória.

## Arbitragem comercial
Para conflitos entre empresas, sobretudo de valor elevado ou internacionais, veja [arbitragem](/guias/arbitragem).

## Quando compensa ir a tribunal
Quando o valor é superior a 15 000 €, o assunto não é da competência dos julgados de paz ou a outra parte não quer negociar. Veja [como funciona uma ação em tribunal](/guias/acao-em-tribunal-como-funciona).$c$, $c$[{"q": "Quanto custa um processo num julgado de paz?", "a": "A taxa é de 70 €, paga por quem perde depois da decisão. Se houver acordo na mediação, cada parte paga 25 €."}, {"q": "A decisão de um julgado de paz tem o mesmo valor de uma sentença?", "a": "Sim. A decisão e o acordo homologado têm o valor de uma sentença e podem ser executados se não forem cumpridos."}]$c$::jsonb, 'rascunho', 5),
  ($c$arbitragem$c$, 'pt', 'guia', 'contencioso', 'Albufeira', $c$Arbitragem$c$, $c$Arbitragem: como funciona e quando compensa em vez do tribunal$c$, $c$Arbitragem voluntária em Portugal: cláusula compromissória, escolha dos árbitros, rapidez, confidencialidade, custos, recurso e anulação da decisão.$c$, $c$Guia · Contencioso e Arbitragem$c$, $c$Arbitragem: resolver conflitos fora dos tribunais$c$, $c$Na arbitragem, as partes acordam entregar o conflito a um ou mais árbitros que escolhem, em vez de um tribunal do Estado. A decisão, a sentença arbitral, tem a mesma força de uma sentença judicial. É, em regra, mais rápida e confidencial, e permite escolher árbitros especializados, mas é também mais cara. Só é possível quando as partes o acordam, normalmente através de uma cláusula no contrato.$c$, $c$## Como se chega à arbitragem
- **Cláusula compromissória:** uma cláusula no contrato que diz que os conflitos futuros vão para arbitragem.
- **Compromisso arbitral:** um acordo feito depois de o conflito surgir.
- A arbitragem pode ser institucional, num centro de arbitragem com regras próprias, ou ad hoc, organizada pelas partes.

## Vantagens
- Rapidez: os prazos são, em regra, muito mais curtos do que nos tribunais.
- Árbitros escolhidos pela especialização no tema.
- Confidencialidade.
- Útil em contratos internacionais, com partes de vários países.

## Desvantagens
- Custos: honorários dos árbitros e do centro de arbitragem.
- Recurso limitado: em regra, só há recurso se as partes o tiverem previsto.
- A sentença pode ser anulada pelo Tribunal da Relação, mas apenas por razões limitadas, como a violação de princípios fundamentais do processo.

## Quando compensa
- Contratos de valor elevado entre empresas.
- Conflitos técnicos, como construção, tecnologia ou contratos societários.
- Relações internacionais, em que nenhuma parte quer ir aos tribunais do outro país.

## Redigir a cláusula
Uma cláusula de arbitragem mal redigida pode gerar discussões antes mesmo de o conflito começar: quantos árbitros, que centro, que língua, que lei. Veja [contratos comerciais](/guias/contratos-comerciais).

## Alternativas
Para valores mais baixos, veja [julgados de paz e mediação](/guias/julgados-de-paz-e-mediacao).$c$, $c$[{"q": "A decisão arbitral é obrigatória?", "a": "Sim. Tem a mesma força de uma sentença judicial e pode ser executada nos tribunais se não for cumprida."}, {"q": "Posso recusar a arbitragem se assinei um contrato com essa cláusula?", "a": "Em regra, não: a cláusula obriga as partes. Se a outra parte for a tribunal, pode pedir que o processo seja remetido para a arbitragem. A cláusula só pode ser afastada se for inválida ou se ambas as partes o acordarem."}]$c$::jsonb, 'rascunho', 6),
  ($c$penhora-o-que-pode-ser-penhorado$c$, 'pt', 'guia', 'contencioso', 'Albufeira', $c$Penhora$c$, $c$Penhora: o que pode ser penhorado e como reagir a uma execução$c$, $c$Como funciona a penhora em Portugal: execução, agente de execução, limites à penhora do salário e da conta bancária, casa de família e oposição em 20 dias.$c$, $c$Guia · Contencioso e Arbitragem$c$, $c$Penhora: o que pode ser penhorado e como reagir$c$, $c$Quando um credor tem uma sentença ou outro título executivo e o devedor não paga, pode pedir a execução e a penhora de bens. A penhora é feita por um agente de execução e pode atingir contas bancárias, salários, imóveis e veículos, com limites: em regra, dois terços do salário são impenhoráveis, e numa conta fica protegido um valor equivalente ao salário mínimo. O executado tem 20 dias para se opor à execução.$c$, $c$## Como começa
- O credor apresenta o requerimento executivo, com o título: uma sentença, uma injunção sem oposição, um documento assinado pelo devedor reconhecendo a dívida, entre outros.
- Um agente de execução procura bens e faz a penhora.
- O executado é citado e pode pagar, acordar um plano de pagamentos ou opor-se.

## Limites à penhora
- **Salário e pensões:** em regra, dois terços do valor líquido são impenhoráveis, com um limite máximo e um limite mínimo ligados ao salário mínimo nacional.
- **Conta bancária:** fica protegido um valor equivalente ao salário mínimo nacional.
- **Bens essenciais:** objetos indispensáveis à vida da casa e instrumentos de trabalho têm proteção.
- **Casa de família:** tem alguma proteção. Em regra, só é penhorada quando outros bens não chegam para pagar a dívida em prazo razoável, e nas dívidas às Finanças a venda da habitação própria e permanente está, em regra, impedida.

## Como reagir
- **Oposição à execução:** 20 dias a contar da citação, por exemplo se a dívida não existe, já foi paga ou prescreveu (veja [prazos de prescrição](/guias/prazos-de-prescricao)).
- **Oposição à penhora:** quando foram penhorados bens que não podiam ser, ou em excesso.
- **Acordo de pagamento:** o credor e o executado podem acordar um plano em prestações.

## Para credores
Uma sentença ou uma injunção sem oposição permitem avançar para a penhora. Veja [cobrar dívidas a clientes](/guias/cobrar-dividas-a-clientes).

## Quando falar com uma advogada
Logo que receba a citação ou a notificação da penhora: o prazo de 20 dias é curto. Veja a área de [Contencioso e Arbitragem](/servicos/contencioso-e-arbitragem).$c$, $c$[{"q": "Podem penhorar todo o meu salário?", "a": "Não. Em regra, dois terços do salário líquido são impenhoráveis, dentro de limites ligados ao salário mínimo nacional. Se o salário for o único rendimento, fica sempre protegido um valor equivalente ao salário mínimo."}, {"q": "Podem penhorar a minha casa?", "a": "Podem, mas a casa de família tem alguma proteção: em regra, só é penhorada quando outros bens não chegam. Nas dívidas às Finanças, a venda da habitação própria e permanente está, em regra, impedida."}]$c$::jsonb, 'rascunho', 7),
  ($c$advogado-de-contencioso$c$, 'pt', 'guia', 'contencioso', 'Albufeira', $c$Preciso de advogado para ir a tribunal?$c$, $c$Preciso de advogado para ir a tribunal? Quando é obrigatório$c$, $c$Quando é obrigatório ter advogado num processo cível em Portugal: ações acima de 5 000 €, recursos e execuções. Quando compensa, alternativas e honorários.$c$, $c$Guia · Contencioso e Arbitragem$c$, $c$Preciso de advogado para ir a tribunal?$c$, $c$Numa ação cível, o advogado é obrigatório, em regra, quando o valor é superior a 5 000 € e sempre nos recursos. Abaixo desse valor, e nos julgados de paz, pode intervir sem advogado. Mas mesmo quando não é obrigatório, o advogado faz muitas vezes a diferença: prazos curtos, prova bem preparada e a escolha do caminho certo, que por vezes é um acordo e não um processo.$c$, $c$## Quando é obrigatório
- Ações de valor superior a 5 000 €.
- Recursos, qualquer que seja o valor.
- Execuções acima de certos valores e quando há oposição.

## O que faz um advogado num litígio
- Avalia se o caso tem fundamento e quanto pode custar, antes de começar.
- Envia a primeira carta e negoceia um acordo.
- Escolhe o caminho mais adequado: [injunção](/guias/injuncao), [julgado de paz ou mediação](/guias/julgados-de-paz-e-mediacao), [arbitragem](/guias/arbitragem) ou [ação em tribunal](/guias/acao-em-tribunal-como-funciona).
- Prepara a petição ou a contestação e a prova.
- Representa-o no julgamento e nos recursos.
- Acompanha a execução e a penhora (veja [penhora](/guias/penhora-o-que-pode-ser-penhorado)).

## Apoio judiciário
Quem tem poucos rendimentos pode pedir à Segurança Social a nomeação de um advogado e a dispensa das taxas. Veja [quanto custa um processo](/guias/quanto-custa-um-processo).

## Honorários
Dependem da complexidade, do valor e da fase do processo. Após a primeira consulta, enviamos uma proposta de honorários clara, antes de começar.

## Quando falar connosco
Antes de enviar a primeira carta ou logo que receba uma citação (veja [fui citado para uma ação](/guias/fui-citado-para-uma-acao)). Atendemos em português, inglês e francês, presencialmente em Albufeira ou por videochamada. Veja a área de [Contencioso e Arbitragem](/servicos/contencioso-e-arbitragem).$c$, $c$[{"q": "Posso defender-me sozinho num processo de pequeno valor?", "a": "Nas ações de valor até 5 000 € e nos julgados de paz, a lei permite. Mesmo assim, os prazos e as regras da prova são exigentes, e um erro pode custar o processo."}, {"q": "Atendem pessoas e empresas de fora do Algarve?", "a": "Sim. Acompanhamos processos em todo o país e clientes no estrangeiro, com consultas por videochamada e procuração."}]$c$::jsonb, 'rascunho', 8)
on conflict (lang, slug) do nothing;
