-- Novos guias (rascunho), em três subtemas que ficam ligados à página da área:
-- • Acidentes e seguros (contencioso/acidentes-e-seguros): 6 guias
-- • Proteção de idosos e casamento (familia-e-sucessoes/protecao-e-casamento): 5 guias
-- • Vizinhos e licenças (imobiliario/vizinhos-e-licencas): 6 guias
-- Revistos e publicados pela sócia em Backoffice → Páginas do site. Não altera páginas que já existam com o mesmo endereço.
insert into public.site_pages (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort) values
  ($c$acidente-de-viacao-o-que-fazer$c$, 'pt', 'guia', 'contencioso/acidentes-e-seguros', 'Albufeira', $c$Acidente de viação: o que fazer$c$, $c$Acidente de viação: o que fazer no local e nos dias seguintes$c$, $c$Os passos depois de um acidente de carro em Portugal: segurança, declaração amigável, polícia, participação à seguradora em 8 dias, provas e indemnização.$c$, $c$Guia · Acidentes e seguros$c$, $c$Acidente de viação: o que fazer no local e nos dias seguintes$c$, $c$Depois de um acidente, a prioridade é a segurança: sinalizar o local e, se houver feridos, ligar 112. Se não houver feridos e os condutores estiverem de acordo, preenche-se a declaração amigável; se não houver acordo, chama-se a polícia. O acidente tem de ser participado à seguradora, em regra no prazo de 8 dias. O que se faz nas primeiras horas pesa muito na indemnização que vier a receber.$c$, $c$## No local
- Ligar os quatro piscas, vestir o colete e colocar o triângulo.
- Havendo feridos, ligar 112 e não mexer nos feridos, salvo perigo.
- Fotografar a posição dos carros, os danos, as matrículas, a estrada e os sinais.
- Anotar nomes, contactos e testemunhas.

## Declaração amigável ou polícia
- **Com acordo:** preencham juntos a declaração amigável de acidente automóvel e assinem os dois. Uma cópia fica com cada condutor.
- **Sem acordo, com feridos ou com suspeita de álcool:** chame a PSP ou a GNR, que elabora o auto. Não assine uma declaração com a qual não concorda.

## Nos dias seguintes
- Participar o acidente à sua seguradora, em regra no prazo de 8 dias.
- Ir ao médico, mesmo com lesões ligeiras, e guardar todos os relatórios e faturas.
- Guardar recibos de táxi, transportes, aluguer de carro e outras despesas.
- Se o outro condutor for o responsável, a seguradora dele deve contactá-lo, peritar o carro e responder dentro de prazos fixados na lei.

## Situações especiais
- Condutor sem seguro ou que fugiu: veja [Fundo de Garantia Automóvel](/guias/acidente-sem-seguro-fundo-de-garantia).
- Carro alugado ou com matrícula estrangeira: veja [acidente com carro alugado ou estrangeiro](/guias/acidente-com-carro-alugado-ou-estrangeiro).
- Carro sem reparação possível: veja [perda total](/guias/perda-total-do-carro).
- Acidente a caminho do trabalho: pode ser também [acidente de trabalho](/guias/acidente-de-trabalho).

## A indemnização
Veja [indemnização por acidente de viação](/guias/indemnizacao-acidente-de-viacao) e, se a seguradora recusar, [seguradora não paga](/guias/seguradora-nao-paga).$c$, $c$[{"q": "Tenho de chamar a polícia num acidente sem feridos?", "a": "Não é obrigatório se os condutores estiverem de acordo e preencherem a declaração amigável. Mas chame a polícia se não houver acordo, se o outro condutor não tiver documentos ou se suspeitar de álcool."}, {"q": "Quanto tempo tenho para participar o acidente à seguradora?", "a": "Em regra, 8 dias. Participar fora do prazo pode criar problemas com a sua própria seguradora, por isso faça-o logo que possível."}]$c$::jsonb, 'rascunho', 9),
  ($c$indemnizacao-acidente-de-viacao$c$, 'pt', 'guia', 'contencioso/acidentes-e-seguros', 'Albufeira', $c$Indemnização por acidente de viação$c$, $c$Indemnização por acidente de viação: o que pode pedir e prazos$c$, $c$O que pode pedir depois de um acidente de viação em Portugal: danos no carro, despesas, lesões, perda de rendimentos, danos morais e prazo de 3 anos.$c$, $c$Guia · Acidentes e seguros$c$, $c$Indemnização por acidente de viação: o que pode pedir$c$, $c$Quem sofre um acidente causado por outro condutor tem direito a ser indemnizado por todos os danos: a reparação do carro, as despesas, os tratamentos, os rendimentos perdidos e o sofrimento causado. É a seguradora do responsável que paga. A proposta da seguradora nem sempre inclui tudo, e pode ser negociada ou contestada. O prazo para reclamar em tribunal é, em regra, de 3 anos.$c$, $c$## Danos materiais
- Reparação do veículo ou, na [perda total](/guias/perda-total-do-carro), o seu valor.
- Privação do uso: um carro de substituição ou uma compensação pelos dias sem carro.
- Objetos danificados, como telemóveis, cadeiras de criança ou bagagem.

## Danos pessoais
- Despesas médicas, medicamentos, fisioterapia e transportes.
- Rendimentos perdidos durante a baixa e, se houver incapacidade permanente, a perda de capacidade de ganho.
- Dano biológico: a afetação da integridade física, mesmo sem perda de rendimentos.
- Danos não patrimoniais: dores, sofrimento, cicatrizes e perda de qualidade de vida.

## A proposta da seguradora
- As seguradoras usam tabelas legais para calcular as propostas, mas os tribunais não estão limitados a elas.
- Antes de aceitar, confirme se a proposta inclui todos os danos e se a avaliação médica é definitiva.
- Assinar uma quitação total impede, em regra, reclamações futuras.

## Prazos
- Em regra, 3 anos a contar do momento em que soube do seu direito.
- Se o acidente for também crime, o prazo pode ser mais longo (veja [prazos de prescrição](/guias/prazos-de-prescricao)).

## Se não houver acordo
Pode reclamar junto da seguradora, recorrer a mediação ou arbitragem, ou avançar para tribunal. Veja [seguradora não paga](/guias/seguradora-nao-paga).$c$, $c$[{"q": "A seguradora ofereceu-me uma indemnização. Devo aceitar?", "a": "Só depois de confirmar que inclui todos os danos, incluindo lesões que ainda estejam em tratamento. Uma vez assinada a quitação, é muito difícil pedir mais."}, {"q": "Tenho direito a carro de substituição?", "a": "Se o carro ficar imobilizado por culpa de outro condutor, tem direito a ser compensado pela privação do uso, em regra com um veículo de substituição durante a reparação."}]$c$::jsonb, 'rascunho', 10),
  ($c$seguradora-nao-paga$c$, 'pt', 'guia', 'contencioso/acidentes-e-seguros', 'Albufeira', $c$Seguradora não paga$c$, $c$Seguradora não paga ou recusa o sinistro: o que pode fazer$c$, $c$O que fazer quando a seguradora recusa ou atrasa o pagamento: reclamação, provedor do cliente, ASF, arbitragem de seguros e ação em tribunal.$c$, $c$Guia · Acidentes e seguros$c$, $c$Seguradora não paga: o que pode fazer$c$, $c$Quando a seguradora recusa assumir a responsabilidade, oferece um valor baixo ou simplesmente não responde, há vários passos antes do tribunal: uma reclamação escrita e fundamentada, o provedor do cliente da seguradora, a Autoridade de Supervisão de Seguros e Fundos de Pensões (ASF) e os centros de arbitragem de seguros. Se nada disso resultar, a ação em tribunal continua disponível, dentro dos prazos de prescrição.$c$, $c$## 1. Pedir a decisão por escrito
Peça à seguradora a posição fundamentada por escrito e o relatório da peritagem. Nos seguros automóvel, a lei fixa prazos para a seguradora contactar, peritar e responder, e prevê juros agravados quando não os cumpre.

## 2. Reclamar
- Reclamação escrita à seguradora, com os factos, os documentos e o que pede.
- Livro de Reclamações, também em formato eletrónico.
- Provedor do cliente da seguradora.

## 3. ASF
A Autoridade de Supervisão de Seguros e Fundos de Pensões recebe reclamações contra seguradoras. Não decide indemnizações, mas pode levar a seguradora a rever a posição.

## 4. Mediação e arbitragem
Há centros de mediação e arbitragem especializados em seguros, mais rápidos e baratos do que o tribunal. Veja também [julgados de paz e mediação](/guias/julgados-de-paz-e-mediacao).

## 5. Tribunal
Se não houver solução, a ação em tribunal pode pedir a indemnização completa, com juros. Veja [como funciona uma ação em tribunal](/guias/acao-em-tribunal-como-funciona) e não deixe passar o prazo de [prescrição](/guias/prazos-de-prescricao).

## Seguros de casa e outros
Os mesmos passos aplicam-se a seguros multirriscos, de saúde ou de vida. Leia a apólice: as exclusões e os prazos de participação são muitas vezes o motivo da recusa.

## Quando falar com uma advogada
Quando a recusa ou o valor proposto não tem fundamento claro, ou quando há lesões. Veja a área de [Contencioso e Arbitragem](/servicos/contencioso-e-arbitragem).$c$, $c$[{"q": "A seguradora pode recusar pagar por eu ter participado tarde?", "a": "Pode invocar o atraso, sobretudo se ele a prejudicou. Mas a recusa tem de ser fundamentada e pode ser contestada, em especial quando o atraso não mudou nada na avaliação do sinistro."}, {"q": "Reclamar à ASF obriga a seguradora a pagar?", "a": "Não diretamente. A ASF supervisiona as seguradoras e analisa a reclamação, mas não fixa indemnizações. Para isso, é preciso acordo, arbitragem ou tribunal."}]$c$::jsonb, 'rascunho', 11),
  ($c$perda-total-do-carro$c$, 'pt', 'guia', 'contencioso/acidentes-e-seguros', 'Albufeira', $c$Perda total do carro$c$, $c$Perda total do carro: quando acontece e quanto deve receber$c$, $c$Quando há perda total do carro após um acidente: regra dos 100% e 120% do valor venal, valor do salvado, como se calcula a indemnização e como contestar.$c$, $c$Guia · Acidentes e seguros$c$, $c$Perda total do carro: quando acontece e quanto recebe$c$, $c$Depois de um acidente, a seguradora pode declarar perda total em vez de pagar a reparação. Isso acontece quando o custo da reparação, somado ao valor do salvado, ultrapassa o valor venal do carro antes do acidente: 100% desse valor, ou 120% se o carro tiver menos de dois anos. Nesse caso, recebe o valor venal, e pode ficar com o salvado descontando o seu valor. O valor venal proposto pode e deve ser verificado.$c$, $c$## Quando há perda total
- Reparação mais salvado acima de 100% do valor venal, nos carros com dois ou mais anos.
- Acima de 120%, nos carros com menos de dois anos.
- Também quando o carro desapareceu ou a reparação não é tecnicamente possível.

## Quanto recebe
- O valor venal: o que custaria comprar um carro equivalente imediatamente antes do acidente.
- Se ficar com o salvado (o carro danificado), a seguradora desconta o valor dele.
- Pode ter também direito à privação do uso até receber a indemnização.

## Como contestar o valor
- Reúna anúncios de carros iguais, com a mesma idade, quilometragem e equipamento.
- Junte faturas de manutenção, extras e pneus novos.
- Responda por escrito à seguradora com esses elementos.

## Crédito automóvel
Se o carro ainda estiver a ser pago, a indemnização pode ter de ser entregue, em parte, à financeira. Confirme o contrato antes de aceitar.

## Veja também
[Indemnização por acidente de viação](/guias/indemnizacao-acidente-de-viacao) e [seguradora não paga](/guias/seguradora-nao-paga).$c$, $c$[{"q": "Posso exigir a reparação em vez da perda total?", "a": "Se a reparação ultrapassar os limites legais, a seguradora pode optar pela perda total. Pode negociar, por exemplo ficando com o salvado e fazendo a reparação por sua conta."}, {"q": "O valor venal proposto pela seguradora é definitivo?", "a": "Não. Pode contestá-lo com anúncios de carros equivalentes e documentos sobre o estado do seu carro antes do acidente."}]$c$::jsonb, 'rascunho', 12),
  ($c$acidente-sem-seguro-fundo-de-garantia$c$, 'pt', 'guia', 'contencioso/acidentes-e-seguros', 'Albufeira', $c$Condutor sem seguro ou que fugiu$c$, $c$Acidente com condutor sem seguro ou que fugiu: Fundo de Garantia$c$, $c$O que fazer quando o responsável pelo acidente não tem seguro ou não foi identificado: Fundo de Garantia Automóvel, o que cobre e como participar.$c$, $c$Guia · Acidentes e seguros$c$, $c$Condutor sem seguro ou que fugiu: o Fundo de Garantia Automóvel$c$, $c$Quando o responsável pelo acidente não tem seguro, ou não é identificado, o lesado pode pedir indemnização ao Fundo de Garantia Automóvel (FGA), gerido pela Autoridade de Supervisão de Seguros. O Fundo paga os danos corporais nestes casos. Os danos materiais têm regras mais restritas: em regra, só são pagos quando o responsável é conhecido e não tem seguro, ou quando há também danos corporais graves.$c$, $c$## O que o Fundo cobre
- **Danos corporais:** quando o responsável é desconhecido ou não tem seguro válido.
- **Danos materiais com responsável conhecido sem seguro:** cobertos.
- **Danos materiais com responsável desconhecido:** em regra, só se houver também danos corporais significativos.
- Sempre até aos limites do seguro obrigatório.

## O que não cobre
- Os danos do próprio condutor que circulava sem seguro.
- Danos materiais quando o responsável fugiu e não houve feridos graves, salvo situações específicas.

## Como participar
- Chame a polícia ao local, para o auto do acidente: é essencial, sobretudo se o outro condutor fugir.
- Participe ao Fundo, através do serviço online ou dos formulários próprios, com o auto, fotografias e documentos médicos.
- O Fundo analisa e responde; depois, exige ao responsável o reembolso do que pagou.

## Prazos
Os prazos para reclamar são curtos e diferem entre danos materiais e corporais. Participe logo que possível (veja [prazos de prescrição](/guias/prazos-de-prescricao)).

## Veja também
[Acidente de viação: o que fazer](/guias/acidente-de-viacao-o-que-fazer) e, se o Fundo recusar, [seguradora não paga](/guias/seguradora-nao-paga).$c$, $c$[{"q": "O condutor que me bateu fugiu. Quem paga os danos no carro?", "a": "Se não houver feridos graves, o Fundo de Garantia Automóvel, em regra, não paga os danos materiais. O seu seguro de danos próprios, se o tiver, pode cobrir. Chame sempre a polícia ao local."}, {"q": "O Fundo paga se o outro condutor não tinha seguro?", "a": "Sim. Paga os danos corporais e, se o responsável for identificado, também os danos materiais, dentro dos limites do seguro obrigatório."}]$c$::jsonb, 'rascunho', 13),
  ($c$acidente-com-carro-alugado-ou-estrangeiro$c$, 'pt', 'guia', 'contencioso/acidentes-e-seguros', 'Albufeira', $c$Acidente com carro alugado ou estrangeiro$c$, $c$Acidente com carro alugado ou matrícula estrangeira no Algarve$c$, $c$O que fazer num acidente em Portugal com um carro de aluguer ou com matrícula estrangeira: seguro, franquia, Carta Verde e indemnização a turistas.$c$, $c$Guia · Acidentes e seguros$c$, $c$Acidente com carro alugado ou com matrícula estrangeira$c$, $c$No Algarve, muitos acidentes envolvem carros de aluguer ou com matrícula estrangeira. Os carros alugados têm sempre seguro obrigatório, mas os danos no próprio carro dependem das coberturas contratadas e da franquia. Quando o responsável é um carro estrangeiro, a indemnização é tratada em Portugal através do representante da seguradora estrangeira. Um turista lesado pode, em regra, reclamar também a partir do seu país.$c$, $c$## Carro de aluguer
- O seguro de responsabilidade civil está sempre incluído: cobre os danos que causar a terceiros.
- Os danos no carro alugado dependem das coberturas contratadas (por exemplo, a redução da franquia) e do valor da franquia ou caução.
- Preencha a declaração amigável e informe a empresa de aluguer de imediato, seguindo as instruções do contrato.
- Guarde fotografias do carro na entrega e na devolução.

## Carro com matrícula estrangeira
- Os carros da União Europeia e de países do sistema Carta Verde têm cobertura em Portugal.
- A indemnização é tratada pelo representante da seguradora estrangeira em Portugal ou através do Gabinete Português de Carta Verde.
- Anote a matrícula, a seguradora e o número da apólice do outro condutor.

## Turistas lesados em Portugal
- Pode reclamar à seguradora do responsável em Portugal.
- Residentes noutros países da União Europeia podem, em regra, reclamar também através do representante dessa seguradora no seu próprio país.
- O processo pode acompanhar-se à distância, com advogado e procuração.

## Álcool e infrações
Turistas estão sujeitos às mesmas regras de trânsito. Veja [condução sob o efeito de álcool](/guias/conducao-sob-efeito-de-alcool).

## Veja também
[Acidente de viação: o que fazer](/guias/acidente-de-viacao-o-que-fazer) e [indemnização por acidente de viação](/guias/indemnizacao-acidente-de-viacao). Atendemos em português, inglês e francês.$c$, $c$[{"q": "Tive um acidente com um carro alugado. Tenho de pagar a franquia?", "a": "Se tiver culpa ou se o responsável não for identificado, a empresa de aluguer pode cobrar a franquia, salvo se contratou a sua redução. Se o outro condutor for o responsável, a seguradora dele deve pagar os danos."}, {"q": "Sou turista e fui ferido num acidente no Algarve. Posso tratar de tudo a partir do meu país?", "a": "Em regra, sim. Pode reclamar através do representante da seguradora no seu país ou acompanhar o processo em Portugal à distância, com uma advogada e uma procuração."}]$c$::jsonb, 'rascunho', 14),
  ($c$maior-acompanhado$c$, 'pt', 'guia', 'familia-e-sucessoes/protecao-e-casamento', 'Albufeira', $c$Maior acompanhado$c$, $c$Maior acompanhado: proteger um familiar que já não decide sozinho$c$, $c$O regime do maior acompanhado, que substituiu a interdição: quem pode pedir, como decide o tribunal, o papel do acompanhante e a revisão das medidas.$c$, $c$Guia · Família e Sucessões$c$, $c$Maior acompanhado: quando um familiar já não consegue decidir sozinho$c$, $c$Quando um adulto, por doença, deficiência ou idade avançada, deixa de conseguir tratar dos seus assuntos, o tribunal pode decretar o acompanhamento. Este regime substituiu, em 2019, a interdição e a inabilitação. O tribunal nomeia um acompanhante e define, caso a caso, o que ele pode fazer: só ajudar, administrar os bens ou representar a pessoa em certos atos. A pessoa mantém todos os direitos que o tribunal não limitar.$c$, $c$## Quando faz sentido
- Demência, doença mental ou deficiência que impeça a pessoa de gerir o dinheiro, assinar contratos ou tomar decisões.
- Situações de risco: dívidas, abuso financeiro, burlas ou abandono.

## Quem pode pedir
- A própria pessoa.
- O cônjuge, o unido de facto ou um parente que seja herdeiro, em regra com autorização da pessoa, salvo se esta não a puder dar.
- O Ministério Público.

## Como decide o tribunal
- O juiz ouve pessoalmente a pessoa, pede uma perícia médica, se necessário, e ouve a família.
- Escolhe o acompanhante, dando preferência a quem a pessoa indicar.
- Define as medidas à medida: por exemplo, autorização prévia para vender imóveis, administração total ou parcial dos bens, ou representação em certos atos.
- As medidas são revistas periodicamente, pelo menos de cinco em cinco anos.

## O acompanhante
- Deve agir no interesse da pessoa acompanhada e respeitar a sua vontade, sempre que possível.
- Presta contas ao tribunal quando administra bens.
- Atos importantes, como vender a casa, podem exigir autorização do tribunal.

## Planear antes
Quem quer escolher desde já quem trata dos seus assuntos pode fazer um mandato para esse fim e um testamento vital. Veja [procuração e mandato](/guias/procuracao-e-mandato) e [testamento vital](/guias/testamento-vital).

## Quando falar com uma advogada
Quando um familiar começa a ter dificuldades e há bens, contas ou decisões urgentes a tomar. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "O acompanhamento tira todos os direitos à pessoa?", "a": "Não. O tribunal limita apenas o que for necessário. Em tudo o resto, a pessoa mantém os seus direitos, incluindo, em regra, os direitos pessoais, como casar ou fazer testamento, salvo decisão em contrário."}, {"q": "Os filhos podem pedir o acompanhamento de um pai com demência?", "a": "Sim, como parentes herdeiros. Se o pai não puder autorizar o pedido, o tribunal pode dispensar essa autorização. O Ministério Público também pode pedir."}]$c$::jsonb, 'rascunho', 35),
  ($c$procuracao-e-mandato$c$, 'pt', 'guia', 'familia-e-sucessoes/protecao-e-casamento', 'Albufeira', $c$Procuração e mandato$c$, $c$Procuração: tipos, forma, revogação e mandato para o futuro$c$, $c$Como fazer uma procuração em Portugal: geral ou especial, forma exigida para vender imóveis, procurações do estrangeiro, revogação e mandato para incapacidade futura.$c$, $c$Guia · Família e Sucessões$c$, $c$Procuração: como fazer e quando usar$c$, $c$A procuração dá a outra pessoa poderes para agir em seu nome: assinar uma escritura, tratar de uma herança, movimentar contas ou representá-lo nas Finanças. Pode ser geral ou para atos concretos, e tem de ter a forma exigida para o ato a praticar. Para vender um imóvel, por exemplo, a procuração tem de ser feita com intervenção de notário, advogado ou solicitador. Desde 2018, a lei prevê também um mandato pensado para o caso de a pessoa vir a perder capacidade.$c$, $c$## Tipos
- **Geral:** poderes de administração corrente.
- **Especial:** poderes para atos concretos, como vender uma casa determinada ou aceitar uma herança.
- Quanto mais concretos os poderes, menos dúvidas levanta junto de bancos, notários e conservatórias.

## Forma
- A procuração tem de ter a forma exigida para o ato. Para imóveis, é feita por documento autenticado ou com assinatura reconhecida, consoante o ato.
- **Feita no estrangeiro:** perante notário ou consulado, apostilada e traduzida, quando necessário. É a forma habitual de estrangeiros com bens no Algarve tratarem dos assuntos à distância.

## Revogação e fim
- Pode ser revogada a qualquer momento, salvo quando foi dada também no interesse do procurador.
- Termina com a morte de quem a deu.
- Comunique a revogação ao procurador e às entidades onde a procuração foi usada.

## Mandato para o futuro
A lei permite fazer um mandato para que alguém trate dos seus interesses se vier a perder capacidade. O tribunal tem-no em conta se for necessário decretar o [acompanhamento](/guias/maior-acompanhado).

## Cuidados
- Escolha alguém da sua total confiança: a procuração dá poder real sobre os seus bens.
- Evite poderes muito amplos sem limites de tempo ou de valor.
- Para decisões de saúde, veja [testamento vital](/guias/testamento-vital).

## Quando falar com uma advogada
Antes de dar poderes para vender imóveis, tratar de heranças ou movimentar contas. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Posso vender a minha casa em Portugal sem estar presente?", "a": "Sim, através de uma procuração com poderes especiais e a forma exigida, feita em Portugal ou no estrangeiro, perante notário ou consulado, apostilada e traduzida quando necessário."}, {"q": "A procuração continua válida se a pessoa ficar com demência?", "a": "Pode ser posta em causa. Para essa situação, a lei prevê um mandato próprio e o regime do maior acompanhado, em que o tribunal define quem decide e com que limites."}]$c$::jsonb, 'rascunho', 36),
  ($c$testamento-vital$c$, 'pt', 'guia', 'familia-e-sucessoes/protecao-e-casamento', 'Albufeira', $c$Testamento vital$c$, $c$Testamento vital: como fazer as diretivas antecipadas de vontade$c$, $c$O que é o testamento vital em Portugal: diretivas antecipadas de vontade, procurador de cuidados de saúde, como se faz, registo no RENTEV e validade de 5 anos.$c$, $c$Guia · Família e Sucessões$c$, $c$Testamento vital: decidir hoje os cuidados de saúde de amanhã$c$, $c$O testamento vital, ou diretivas antecipadas de vontade, é um documento em que a pessoa indica os cuidados de saúde que quer ou não quer receber se um dia não puder exprimir a sua vontade. Pode também nomear um procurador de cuidados de saúde. Faz-se por escrito, perante notário ou num balcão do Registo Nacional do Testamento Vital (RENTEV), e é válido por cinco anos, renováveis. Não tem nada a ver com a herança.$c$, $c$## O que pode incluir
- Recusar tratamentos que apenas prolonguem a vida de forma artificial em situações irreversíveis.
- Aceitar ou recusar certos tratamentos ou meios de suporte de vida.
- Receber cuidados paliativos adequados.
- Participar ou não em ensaios clínicos.
- Nomear um procurador de cuidados de saúde, que decide em seu nome.

## Como se faz
- Documento escrito e assinado, perante notário ou funcionário do RENTEV.
- Pode usar o modelo oficial.
- O registo no RENTEV permite que os médicos o consultem quando necessário.
- É válido por cinco anos e pode ser renovado, alterado ou revogado a qualquer momento.

## Testamento vital e testamento
São documentos diferentes: o testamento decide o destino dos bens depois da morte (veja [fazer testamento](/guias/fazer-testamento)).

## Planeamento completo
Muitas pessoas fazem, ao mesmo tempo, o testamento vital, uma [procuração ou mandato](/guias/procuracao-e-mandato) para os assuntos financeiros e o testamento. Assim, a família sabe o que fazer se a pessoa deixar de poder decidir.

## Quando falar com uma advogada
Para planear em conjunto os cuidados de saúde, a gestão dos bens e a herança. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "O testamento vital tem prazo?", "a": "Sim. É válido por cinco anos a contar da assinatura e pode ser renovado. Pode também ser alterado ou revogado a qualquer momento."}, {"q": "Um estrangeiro residente em Portugal pode fazer testamento vital?", "a": "Sim. Quem vive em Portugal pode fazer as diretivas antecipadas de vontade e registá-las no RENTEV, para que os médicos portugueses as possam consultar."}]$c$::jsonb, 'rascunho', 37),
  ($c$convencao-antenupcial$c$, 'pt', 'guia', 'familia-e-sucessoes/protecao-e-casamento', 'Albufeira', $c$Convenção antenupcial$c$, $c$Convenção antenupcial: escolher o regime de bens antes de casar$c$, $c$Como fazer uma convenção antenupcial em Portugal: regimes de bens, onde se faz, renúncia à herança entre cônjuges, casais estrangeiros e o que acontece sem convenção.$c$, $c$Guia · Família e Sucessões$c$, $c$Convenção antenupcial: escolher o regime de bens antes de casar$c$, $c$A convenção antenupcial é o acordo, feito antes do casamento, em que os noivos escolhem o regime de bens. Sem ela, aplica-se a comunhão de adquiridos. Faz-se por escritura num notário ou por auto na conservatória, durante o processo de casamento, e não pode, em regra, ser alterada depois. Desde 2018, os noivos que escolhem a separação de bens podem também renunciar a ser herdeiros um do outro.$c$, $c$## Regimes de bens
- **Comunhão de adquiridos:** o regime aplicado sem convenção. São comuns os bens adquiridos durante o casamento, exceto heranças e doações.
- **Comunhão geral:** quase todos os bens são comuns, incluindo os anteriores ao casamento.
- **Separação de bens:** cada um mantém os seus. É obrigatória para quem casa com 60 anos ou mais.
- É possível adaptar regras dentro destes regimes.

## Renúncia à herança
Na separação de bens, os noivos podem renunciar reciprocamente à condição de herdeiro legitimário do outro. Útil, por exemplo, em segundos casamentos com filhos de relações anteriores (veja [legítima e quota disponível](/guias/legitima-e-quota-disponivel)).

## Onde e quando
- Por escritura num notário ou por declaração na conservatória, antes do casamento.
- É registada, para valer perante terceiros.
- Depois do casamento, o regime não pode, em regra, ser alterado.

## Casais com estrangeiros
Os casais podem escolher a lei que rege os seus bens, por exemplo a do país de um deles. Essa escolha conta muito num futuro divórcio ou herança (veja [divórcio de estrangeiros](/guias/divorcio-de-estrangeiros-em-portugal)).

## No divórcio
O regime de bens decide o que se divide. Veja [partilha de bens no divórcio](/guias/partilha-de-bens-no-divorcio).

## Quando falar com uma advogada
Antes de marcar o casamento, sobretudo quando há empresas, imóveis, filhos de outras relações ou um dos noivos é estrangeiro. Veja [casar em Portugal](/guias/casar-em-portugal) e a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Posso mudar o regime de bens depois de casar?", "a": "Em regra, não. O regime escolhido antes do casamento mantém-se, por isso a decisão deve ser tomada com tempo e aconselhamento."}, {"q": "A separação de bens protege da herança do cônjuge?", "a": "Não por si só: o cônjuge continua a ser herdeiro. Para isso, é preciso a renúncia recíproca à condição de herdeiro, feita na convenção antenupcial."}]$c$::jsonb, 'rascunho', 38),
  ($c$casar-em-portugal$c$, 'pt', 'guia', 'familia-e-sucessoes/protecao-e-casamento', 'Albufeira', $c$Casar em Portugal$c$, $c$Casar em Portugal: processo de casamento, documentos e estrangeiros$c$, $c$Como casar em Portugal: processo na conservatória, documentos, certificado de capacidade matrimonial para estrangeiros, casamento civil ou religioso e regime de bens.$c$, $c$Guia · Família e Sucessões$c$, $c$Casar em Portugal: o que é preciso$c$, $c$Para casar em Portugal, os noivos abrem o processo preliminar de casamento numa conservatória do registo civil, que verifica se não há impedimentos. Estrangeiros precisam, em regra, de um certificado de capacidade matrimonial emitido pelo seu país, legalizado e traduzido. O casamento pode ser civil, católico ou civil sob forma religiosa. No Algarve, muitos casamentos envolvem noivos estrangeiros, e os documentos devem ser preparados com meses de antecedência.$c$, $c$## O processo preliminar
- Declaração de casamento numa conservatória, pelos noivos ou por procurador.
- Documentos de identificação e, para estrangeiros, certidão de nascimento e certificado de capacidade matrimonial.
- A conservatória verifica os impedimentos e autoriza o casamento, que tem de ser celebrado dentro de um prazo limitado.

## Noivos estrangeiros
- O certificado de capacidade matrimonial é emitido pelas autoridades do país de cada noivo. Alguns países não o emitem, e há alternativas.
- Documentos estrangeiros precisam, em regra, de apostila e tradução certificada.
- O casamento celebrado em Portugal deve depois ser registado no país de origem, se a lei desse país o exigir.

## Tipos de casamento
- **Civil:** na conservatória ou noutro local autorizado, com um conservador.
- **Católico:** com efeitos civis, depois de registado.
- **Civil sob forma religiosa:** celebrado por ministro de outra confissão religiosa reconhecida.

## Regime de bens
Sem convenção antenupcial, aplica-se a comunhão de adquiridos; com 60 anos ou mais, a separação de bens. Veja [convenção antenupcial](/guias/convencao-antenupcial).

## União de facto
Viver em união de facto dá alguns direitos, mas menos do que o casamento, sobretudo na herança. Veja [união de facto e herança](/guias/uniao-de-facto-e-heranca).

## Quando falar com uma advogada
Quando um dos noivos é estrangeiro, há bens a proteger ou um casamento anterior noutro país. Atendemos em português, inglês e francês. Veja a área de [Família e Sucessões](/servicos/familia-e-sucessoes).$c$, $c$[{"q": "Dois estrangeiros podem casar em Portugal?", "a": "Sim. Precisam de abrir o processo numa conservatória, com o certificado de capacidade matrimonial de cada um ou documento equivalente, legalizado e traduzido. O casamento deve depois ser reconhecido no país de cada um, se necessário."}, {"q": "Com quanto tempo de antecedência devemos começar?", "a": "Para noivos estrangeiros, convém começar vários meses antes, por causa dos documentos do país de origem. O processo na conservatória é, em si, rápido quando os documentos estão completos."}]$c$::jsonb, 'rascunho', 39),
  ($c$problemas-com-vizinhos$c$, 'pt', 'guia', 'imobiliario/vizinhos-e-licencas', 'Albufeira', $c$Problemas com vizinhos$c$, $c$Problemas com vizinhos: ruído, árvores, infiltrações e muros$c$, $c$Como resolver problemas com vizinhos em Portugal: ruído, árvores e raízes, infiltrações, águas, muros e passagens. Do diálogo à mediação e ao tribunal.$c$, $c$Guia · Direito Imobiliário$c$, $c$Problemas com vizinhos: o que diz a lei$c$, $c$A maioria dos conflitos entre vizinhos resolve-se com uma conversa ou uma carta. Quando isso não chega, a lei dá respostas concretas: o ruído noturno pode levar à intervenção da polícia, os ramos e raízes que invadem o seu terreno podem ser cortados, e as infiltrações vindas de outra casa dão direito a reparação e indemnização. Os julgados de paz, onde existem, resolvem muitos destes casos de forma rápida e barata.$c$, $c$## Ruído
- O ruído de vizinhança à noite, como música alta ou festas, pode levar a polícia a ordenar que pare.
- Obras ruidosas têm horários e dias permitidos fixados por lei e pelos regulamentos municipais.
- Em casos repetidos, pode haver queixa à câmara municipal ou ação em tribunal.

## Árvores, ramos e raízes
- Pode cortar as raízes que entrem no seu terreno.
- Quanto aos ramos, deve pedir ao vizinho que os corte; se ele não o fizer em poucos dias, pode cortá-los.
- Árvores que ameaçam cair podem justificar um pedido urgente ao vizinho ou à câmara.

## Águas e infiltrações
- Ninguém pode fazer escorrer águas dos telhados diretamente para o prédio vizinho.
- As infiltrações vindas de outra casa ou das partes comuns obrigam a reparar e a indemnizar. Num prédio, veja também [problemas com o condomínio](/guias/problemas-condominio).
- Acione o seguro multirriscos: muitos cobrem danos por água.

## Muros, limites e passagens
- Dúvidas sobre os limites do terreno resolvem-se com documentos, levantamento topográfico e, se for preciso, ação de demarcação.
- Para o direito de passar pelo terreno vizinho, veja [servidão de passagem](/guias/servidao-de-passagem).

## Como resolver
1. Falar com o vizinho e registar o problema (fotografias, datas, vídeos).
2. Carta registada, de preferência de advogado.
3. Mediação ou [julgado de paz](/guias/julgados-de-paz-e-mediacao).
4. Ação em tribunal, quando necessário.

## Quando falar com uma advogada
Quando o problema se repete, causa danos ou envolve limites e passagens. Veja a área de [Direito Imobiliário](/servicos/direito-imobiliario).$c$, $c$[{"q": "O ramo da árvore do vizinho passa para o meu terreno. Posso cortá-lo?", "a": "Primeiro deve pedir ao vizinho que o corte. Se ele não o fizer em poucos dias, pode cortá-lo. As raízes que entram no seu terreno pode cortar diretamente."}, {"q": "A partir de que horas o vizinho tem de fazer silêncio?", "a": "O ruído de vizinhança à noite pode levar a polícia a ordenar que pare. Durante o dia, o ruído excessivo e repetido também pode ser ilegal. As regras concretas constam da lei do ruído e dos regulamentos municipais."}]$c$::jsonb, 'rascunho', 21),
  ($c$obras-sem-licenca$c$, 'pt', 'guia', 'imobiliario/vizinhos-e-licencas', 'Albufeira', $c$Obras sem licença$c$, $c$Obras sem licença: riscos, coimas e como legalizar a casa$c$, $c$O que acontece quando uma casa tem obras sem licença: obras isentas, licença e comunicação prévia, coimas, demolição, legalização e riscos na compra e venda.$c$, $c$Guia · Direito Imobiliário$c$, $c$Obras sem licença: riscos e como legalizar$c$, $c$Muitas casas no Algarve têm ampliações, anexos, piscinas ou alterações feitas sem licença. Algumas obras pequenas estão isentas, mas a maioria precisa de licença ou de comunicação prévia à câmara municipal. Obras ilegais podem levar a coimas, embargo e, nos casos mais graves, demolição. A boa notícia é que muitas podem ser legalizadas, se cumprirem as regras urbanísticas, através de um procedimento próprio na câmara.$c$, $c$## Que obras precisam de controlo
- **Isentas:** obras de escassa relevância urbanística e obras interiores que não mexam na estrutura nem na fachada, entre outras.
- **Comunicação prévia ou licença:** ampliações, novas construções, anexos, piscinas e alterações de fachada ou de uso, consoante o caso e o plano municipal.
- O Plano Diretor Municipal e as restrições do terreno decidem o que é possível.

## Riscos de obras ilegais
- Coimas, embargo da obra e ordem de demolição.
- Dificuldade em obter crédito habitação ou seguro.
- Desvalorização e problemas na venda.

## Legalizar
- Pedido à câmara municipal, com projeto e levantamento do que existe.
- Só é possível se a obra cumprir as normas urbanísticas em vigor, ou se a lei permitir dispensas para construções antigas.
- Pode implicar obras de correção e o pagamento de taxas.

## Comprar ou vender uma casa com obras ilegais
- A escritura já não exige a apresentação da licença de utilização, mas o problema não desaparece: passa para o comprador.
- Antes de comprar, compare a planta aprovada na câmara com a casa real (veja [o que verificar antes de comprar](/guias/verificar-antes-de-comprar-casa)).
- Quem vende deve informar o comprador; o contrato pode prever a legalização ou um ajuste do preço.

## Veja também
[Licença de utilização](/guias/licenca-de-utilizacao) e [comprar terreno rústico](/guias/comprar-terreno-rustico).

## Quando falar com uma advogada
Antes de comprar ou vender uma casa com alterações não licenciadas, ou quando recebe uma notificação da câmara. Veja a área de [Direito Imobiliário](/servicos/direito-imobiliario).$c$, $c$[{"q": "Posso vender uma casa com um anexo ilegal?", "a": "Pode, mas deve informar o comprador, e o anexo pode ser alvo de coima ou de ordem de demolição. Muitas vezes compensa legalizar antes de vender, ou acordar no contrato quem trata disso."}, {"q": "A câmara pode mandar demolir uma obra antiga?", "a": "Pode, se a obra for ilegal e não puder ser legalizada. Antes disso, a câmara deve dar a oportunidade de legalizar, quando a obra cumpre as regras urbanísticas."}]$c$::jsonb, 'rascunho', 22),
  ($c$licenca-de-utilizacao$c$, 'pt', 'guia', 'imobiliario/vizinhos-e-licencas', 'Albufeira', $c$Licença de utilização$c$, $c$Licença de utilização: para que serve e o que mudou com o Simplex$c$, $c$O que é a licença ou autorização de utilização, quando é precisa, casas anteriores a 1951, o que mudou na compra e venda com o Simplex Urbanístico e riscos.$c$, $c$Guia · Direito Imobiliário$c$, $c$Licença de utilização: o que é e o que mudou$c$, $c$A licença de utilização, hoje chamada autorização de utilização, confirma que um imóvel foi construído de acordo com o projeto aprovado e pode ser usado para o fim indicado, como habitação, comércio ou alojamento local. Desde março de 2024, com o Simplex Urbanístico, deixou de ser obrigatório apresentá-la na escritura de compra e venda. Mas continua a ser importante: sem ela, o banco pode recusar o crédito e a venda futura fica mais difícil.$c$, $c$## Para que serve
- Prova que a construção corresponde ao projeto aprovado pela câmara.
- Define o uso permitido: habitação, comércio, serviços, turismo.
- É pedida por bancos, seguradoras e para o [alojamento local](/guias/alojamento-local-albufeira).

## Casas antigas
Os edifícios construídos antes de 1951, quando passou a ser exigida, podem não ter licença. Nesse caso, a câmara emite uma certidão que o comprova.

## O que mudou com o Simplex Urbanístico
- Desde março de 2024, a escritura de compra e venda já não exige a apresentação da licença de utilização nem da ficha técnica da habitação.
- O contrato-promessa continua a referir a licença (veja [CPCV](/guias/cpcv-contrato-promessa-compra-e-venda)).
- A dispensa na escritura não legaliza nada: se a casa não tiver licença ou tiver obras ilegais, o problema passa para quem compra.
- A lei urbanística continua a ser revista; confirme as regras em vigor à data da compra.

## Antes de comprar
- Peça a licença à câmara ou confirme que existe, e se o uso é o pretendido.
- Compare a planta aprovada com a casa real.
- Veja [o que verificar antes de comprar](/guias/verificar-antes-de-comprar-casa) e [obras sem licença](/guias/obras-sem-licenca).

## Quando falar com uma advogada
Quando a casa não tem licença, tem um uso diferente do pretendido ou alterações não licenciadas. Veja a área de [Direito Imobiliário](/servicos/direito-imobiliario).$c$, $c$[{"q": "Posso comprar uma casa sem licença de utilização?", "a": "Pode: desde março de 2024, a escritura já não exige a licença. Mas sem ela pode não conseguir crédito, e a venda futura fica mais difícil. Confirme a situação na câmara antes de pagar o sinal."}, {"q": "A minha casa é antiga e não tem licença. É ilegal?", "a": "Não necessariamente. Os edifícios construídos antes de 1951 não precisavam de licença, e a câmara pode emitir uma certidão que o comprova."}]$c$::jsonb, 'rascunho', 23),
  ($c$usucapiao$c$, 'pt', 'guia', 'imobiliario/vizinhos-e-licencas', 'Albufeira', $c$Usucapião$c$, $c$Usucapião: como adquirir um imóvel pela posse prolongada$c$, $c$O que é a usucapião em Portugal, prazos de 10 a 20 anos consoante a boa-fé e o registo, como se prova a posse e como se regista: justificação notarial ou tribunal.$c$, $c$Guia · Direito Imobiliário$c$, $c$Usucapião: quando a posse prolongada dá a propriedade$c$, $c$A usucapião permite adquirir a propriedade de um imóvel pela posse prolongada, pública e pacífica, como se fosse dono. Os prazos vão, em regra, de 10 a 20 anos, consoante haja ou não registo e boa-fé. É muito usada no Algarve para regularizar terrenos e casas herdadas ou compradas há décadas sem escritura. Para registar o imóvel, a usucapião é reconhecida por justificação notarial, na conservatória ou em tribunal.$c$, $c$## Requisitos
- Posse: usar o imóvel como dono, por exemplo cultivando, habitando, pagando o IMI ou fazendo obras.
- Pública: à vista de todos, sem esconder.
- Pacífica: sem violência.
- Durante o prazo exigido por lei.

## Prazos (imóveis)
- **Com título registado:** 10 anos de boa-fé, 15 de má-fé.
- **Só com a posse registada:** prazos mais curtos.
- **Sem registo:** 15 anos de boa-fé, 20 de má-fé.
- A boa-fé existe quando quem possui ignorava estar a lesar o direito de outra pessoa.

## Como se reconhece
- **Justificação notarial:** escritura em que o possuidor declara a posse, confirmada por três testemunhas, com publicação e possibilidade de oposição.
- **Processo de justificação na conservatória.**
- **Ação em tribunal:** quando há oposição ou o caso é complexo.
- Depois, o imóvel é registado em nome do novo proprietário.

## Casos frequentes
- Terrenos comprados há décadas por "papel" sem escritura.
- Casas de família em que nunca se fez a partilha.
- Diferenças de áreas ou de limites entre vizinhos.

## Cuidados
- Os herdeiros e os vizinhos podem opor-se.
- Uma justificação com declarações falsas é crime.
- Veja também [partilha de herança](/guias/partilha-de-heranca) e [comprar terreno rústico](/guias/comprar-terreno-rustico).

## Quando falar com uma advogada
Antes de iniciar a justificação, para confirmar o prazo, a prova e os riscos de oposição. Veja a área de [Direito Imobiliário](/servicos/direito-imobiliario).$c$, $c$[{"q": "Comprei um terreno há 30 anos sem escritura. Posso registá-lo?", "a": "Em regra, sim, através da usucapião, se teve a posse pública e pacífica durante o prazo legal. Faz-se por justificação notarial, na conservatória ou em tribunal."}, {"q": "Um herdeiro que vive na casa da família pode ficar com ela por usucapião?", "a": "É difícil: quem vive na casa com autorização dos outros herdeiros não possui como dono exclusivo. Só se tiver passado a agir como único dono, de forma clara para os outros, durante o prazo legal."}]$c$::jsonb, 'rascunho', 24),
  ($c$comprar-terreno-rustico$c$, 'pt', 'guia', 'imobiliario/vizinhos-e-licencas', 'Albufeira', $c$Comprar terreno rústico$c$, $c$Comprar terreno rústico: pode construir? Riscos e preferência$c$, $c$O que verificar antes de comprar um terreno rústico em Portugal: se é possível construir, PDM, RAN e REN, direito de preferência dos vizinhos, IMT e registo.$c$, $c$Guia · Direito Imobiliário$c$, $c$Comprar terreno rústico: o que verificar antes$c$, $c$Um terreno rústico destina-se, em regra, a uso agrícola ou florestal, e comprar um não dá direito a construir. Se pode ou não construir depende do Plano Diretor Municipal e das restrições do terreno, como a Reserva Agrícola ou a Reserva Ecológica. Antes de comprar, peça uma informação prévia à câmara municipal. Atenção também ao direito de preferência dos vizinhos, que podem ficar com o terreno pelo mesmo preço.$c$, $c$## Pode construir?
- Consulte o Plano Diretor Municipal e as plantas de ordenamento e condicionantes.
- Verifique se o terreno está na Reserva Agrícola Nacional, na Reserva Ecológica Nacional ou em zona protegida.
- Peça um pedido de informação prévia à câmara: é a forma mais segura de saber o que é possível construir.
- Uma ruína ou construção antiga não garante que possa reconstruir ou ampliar.

## Direito de preferência
- Os proprietários de terrenos confinantes podem ter direito de preferência na venda, quando o terreno tem área inferior à unidade de cultura.
- Se não forem avisados, podem pedir em tribunal para ficar com o terreno pelo mesmo preço.

## Documentos e limites
- Caderneta predial e certidão do registo predial: confirme o dono, a área e os ónus.
- Diferenças de área são frequentes: considere um levantamento topográfico.
- Verifique o registo dos limites no cadastro ou no BUPi, onde exista.
- Caminhos e acessos: o terreno tem acesso a via pública? Veja [servidão de passagem](/guias/servidao-de-passagem).

## Impostos
O IMT dos prédios rústicos é de 5%, a que se soma o Imposto do Selo. Veja [quanto custa comprar casa](/guias/custos-de-comprar-casa).

## Terrenos sem escritura
Terrenos herdados ou comprados sem escritura podem precisar de regularização. Veja [usucapião](/guias/usucapiao).

## Quando falar com uma advogada
Antes de assinar o contrato-promessa, sobretudo se o objetivo for construir. Veja [comprar casa no Algarve](/guias/comprar-casa-no-algarve) e a área de [Direito Imobiliário](/servicos/direito-imobiliario).$c$, $c$[{"q": "Posso construir uma casa num terreno rústico?", "a": "Depende do Plano Diretor Municipal e das restrições do terreno. Muitos terrenos rústicos não permitem construção. Peça uma informação prévia à câmara antes de comprar."}, {"q": "O vizinho pode ficar com o terreno que comprei?", "a": "Pode, se tiver direito de preferência e não tiver sido avisado da venda. Por isso, quem vende deve comunicar o negócio aos confinantes antes da escritura."}]$c$::jsonb, 'rascunho', 25),
  ($c$servidao-de-passagem$c$, 'pt', 'guia', 'imobiliario/vizinhos-e-licencas', 'Albufeira', $c$Servidão de passagem$c$, $c$Servidão de passagem: direito de passar pelo terreno do vizinho$c$, $c$Como funciona a servidão de passagem em Portugal: prédio encravado, constituição por acordo, usucapião ou tribunal, indemnização, obstruções e extinção.$c$, $c$Guia · Direito Imobiliário$c$, $c$Servidão de passagem: quando pode passar pelo terreno do vizinho$c$, $c$Uma servidão de passagem é o direito de atravessar o terreno de outra pessoa para chegar ao seu. O dono de um terreno sem acesso à via pública, um prédio encravado, pode exigir que os vizinhos lhe deem passagem, mediante indemnização. A servidão pode nascer de um acordo, de usucapião, da forma como os terrenos foram divididos ou de uma decisão do tribunal. Bloquear uma passagem existente pode levar a uma ação judicial.$c$, $c$## Prédio encravado
- Um terreno sem comunicação com a via pública, ou com acesso insuficiente, pode exigir passagem pelos prédios vizinhos.
- A passagem deve ser feita pelo local que cause menos prejuízo.
- O dono do terreno atravessado tem direito a indemnização.

## Como nasce uma servidão
- **Contrato:** por escritura ou documento autenticado, com registo.
- **Usucapião:** uso aparente e continuado durante o prazo legal (veja [usucapião](/guias/usucapiao)).
- **Divisão de terrenos:** quando um terreno foi dividido e uma parte ficou a servir a outra.
- **Decisão judicial:** quando não há acordo.

## Direitos e deveres
- Quem tem a servidão pode fazer as obras necessárias para a usar, como pavimentar o caminho.
- O dono do terreno atravessado não pode impedir nem dificultar a passagem.
- A servidão não pode ser alargada para além do que foi constituído.

## Extinção
- Por não uso durante 20 anos.
- Por desnecessidade, por exemplo se o terreno passou a ter outro acesso, declarada pelo tribunal.
- Por acordo ou por o mesmo dono ficar com os dois terrenos.

## Conflitos
Portões fechados, muros ou alterações ao caminho são causas frequentes de conflito. Veja [problemas com vizinhos](/guias/problemas-com-vizinhos).

## Quando falar com uma advogada
Antes de comprar um terreno sem acesso direto à via pública ou quando a passagem é bloqueada. Veja [comprar terreno rústico](/guias/comprar-terreno-rustico) e a área de [Direito Imobiliário](/servicos/direito-imobiliario).$c$, $c$[{"q": "O vizinho fechou o caminho que uso há 30 anos. O que posso fazer?", "a": "Se a passagem se tiver constituído, por exemplo por usucapião, pode exigir que o caminho seja reaberto, se necessário em tribunal. Reúna provas do uso ao longo dos anos."}, {"q": "O meu terreno não tem acesso à estrada. Tenho direito a passagem?", "a": "Sim, se o terreno estiver encravado. Pode exigir passagem pelos vizinhos, pelo local que cause menos prejuízo, pagando uma indemnização ao dono do terreno atravessado."}]$c$::jsonb, 'rascunho', 26)
on conflict (lang, slug) do nothing;

-- Correção: desde março de 2024 (Simplex Urbanístico) a escritura já não exige a licença de utilização.
-- Atualiza a resposta da pergunta frequente no guia «O que verificar antes de comprar» e nas suas traduções,
-- só se o texto antigo ainda lá estiver (não mexe em respostas já revistas e alteradas).
update public.site_pages set faq = replace(faq::text, $o$Em regra, a escritura exige a licença de utilização ou um documento que a dispense, por exemplo em edifícios construídos antes da obrigatoriedade. Se a licença não existir ou não corresponder ao imóvel, o problema tem de ser resolvido antes da compra.$o$, $n$Pode: desde março de 2024, com o Simplex Urbanístico, a escritura já não exige a apresentação da licença de utilização. Mas o imóvel continua a precisar de estar legal: sem licença, o banco pode recusar o crédito e a venda futura fica mais difícil. Confirme a situação na câmara municipal antes de pagar o sinal.$n$)::jsonb
where lang = 'pt' and slug = 'verificar-antes-de-comprar-casa' and strpos(faq::text, $o$Em regra, a escritura exige a licença de utilização ou um documento que a dispense, por exemplo em edifícios construídos antes da obrigatoriedade. Se a licença não existir ou não corresponder ao imóvel, o problema tem de ser resolvido antes da compra.$o$) > 0;
update public.site_pages set faq = replace(faq::text, $o$As a rule, the deed requires the habitation licence or a document exempting it, for example for buildings built before it became compulsory. If the licence does not exist or does not match the property, the problem must be solved before the purchase.$o$, $n$Yes: since March 2024, under the Simplex Urbanístico reform, the deed no longer requires the habitation licence to be shown. But the property still needs to be lawful: without a licence, the bank may refuse a mortgage and selling later becomes harder. Check the position with the municipality before paying a deposit.$n$)::jsonb
where lang = 'en' and slug = 'property-checks-before-buying' and strpos(faq::text, $o$As a rule, the deed requires the habitation licence or a document exempting it, for example for buildings built before it became compulsory. If the licence does not exist or does not match the property, the problem must be solved before the purchase.$o$) > 0;
update public.site_pages set faq = replace(faq::text, $o$En règle générale, l’acte exige le permis d’habiter ou un document qui en dispense, par exemple pour les bâtiments construits avant qu’il ne devienne obligatoire. Si le permis n’existe pas ou ne correspond pas au bien, le problème doit être réglé avant l’achat.$o$, $n$Oui : depuis mars 2024, avec la réforme Simplex Urbanístico, l’acte n’exige plus la présentation du permis d’habiter. Mais le bien doit rester en règle : sans permis, la banque peut refuser le crédit et la revente devient plus difficile. Vérifiez la situation auprès de la mairie avant de verser un acompte.$n$)::jsonb
where lang = 'fr' and slug = 'verifications-avant-achat-immobilier' and strpos(faq::text, $o$En règle générale, l’acte exige le permis d’habiter ou un document qui en dispense, par exemple pour les bâtiments construits avant qu’il ne devienne obligatoire. Si le permis n’existe pas ou ne correspond pas au bien, le problème doit être réglé avant l’achat.$o$) > 0;
