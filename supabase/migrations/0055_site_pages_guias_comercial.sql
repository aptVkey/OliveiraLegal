-- Guias de Comercial e Societário (rascunho): o percurso de quem cria, compra, gere, protege ou encerra
-- uma empresa (sócios, trespasse, contratos, cobranças, gerência, marca, insolvência). Uma página por pergunta.
-- Revistos e publicados pela sócia em Backoffice → Páginas do site.
-- • A página de serviço Comercial e Societário e as suas traduções passam a ter o tema 'comercial', que as liga aos guias.
-- • Não altera páginas que já existam com o mesmo endereço.
update public.site_pages set topic = 'comercial'
where topic is null and kind = 'servico'
  and coalesce(translation_of, id) = (select id from public.site_pages where slug = 'comercial-e-societario' and lang = 'pt' and translation_of is null);

insert into public.site_pages (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort) values
  ($c$abrir-empresa-em-portugal$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Abrir empresa em Portugal$c$, $c$Abrir empresa em Portugal: passos, custos e obrigações$c$, $c$Como abrir uma empresa em Portugal: escolher a forma jurídica, Empresa na Hora ou online, capital social, Finanças, Segurança Social, beneficiário efetivo e licenças.$c$, $c$Guia · Comercial e Societário$c$, $c$Abrir empresa em Portugal: passo a passo$c$, $c$Em Portugal, uma sociedade pode ser constituída num só dia, através da Empresa na Hora (360 €) ou da Empresa Online (220 € com pacto pré-aprovado). Antes disso, é preciso escolher a forma jurídica, o nome e o objeto. Depois, há obrigações que não podem falhar: a declaração de início de atividade, o contabilista certificado, a Segurança Social, o registo do beneficiário efetivo e, consoante a atividade, as licenças do município.$c$, $c$## 1. Escolher a forma jurídica
Empresário em nome individual, sociedade unipessoal por quotas ou sociedade por quotas (Lda). A escolha decide a responsabilidade pelas dívidas e os impostos. Veja [Lda, unipessoal ou em nome individual](/guias/lda-unipessoal-ou-empresario-em-nome-individual).

## 2. Nome, objeto e sócios
- **Firma (nome):** pode ser escolhida de uma bolsa de nomes pré-aprovados ou pedida no Registo Nacional de Pessoas Coletivas. A firma não protege o nome como marca (veja [registo de marca](/guias/registo-de-marca)).
- **Objeto:** a descrição das atividades e os respetivos códigos CAE.
- **Sócios e quotas:** quem entra, com quanto e quem é gerente. Com mais de um sócio, convém um [acordo parassocial](/guias/acordo-parassocial).

## 3. Constituir a sociedade
- **Empresa na Hora:** num balcão, com pacto pré-aprovado, por 360 €.
- **Empresa Online:** pela internet, com Cartão de Cidadão ou certificado digital, por 220 € com pacto pré-aprovado ou 360 € com pacto próprio.
- **Capital social:** livre, com o mínimo de 1 € por quota. As entradas em dinheiro podem ser feitas até ao fim do primeiro exercício.

## 4. Depois da constituição
- Declaração de início de atividade nas Finanças e nomeação de um contabilista certificado.
- Inscrição na Segurança Social da sociedade e dos gerentes.
- Declaração do beneficiário efetivo, no prazo de 30 dias, a confirmar todos os anos.
- Conta bancária em nome da sociedade.

## 5. Licenças e espaço
Restaurantes, lojas, alojamento local e outras atividades precisam de comunicação prévia ou licença na câmara municipal. Se for arrendar ou comprar um espaço com negócio já a funcionar, veja [trespasse](/guias/trespasse-de-estabelecimento).

## Estrangeiros
Quem não reside em Portugal precisa de NIF e, em certos casos, de representante fiscal. Veja [abrir empresa em Portugal sendo estrangeiro](/guias/abrir-empresa-em-portugal-estrangeiro).

## Quando falar com uma advogada
Antes de assinar o pacto social e sempre que houver vários sócios, imóveis ou investimento estrangeiro. Veja [preciso de advogado para a minha empresa?](/guias/advogado-de-empresas) e a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "Quanto custa abrir uma empresa em Portugal?", "a": "Na Empresa Online, 220 € com pacto social pré-aprovado ou 360 € com pacto próprio; na Empresa na Hora, 360 €. A estes valores juntam-se o contabilista certificado e, se for o caso, licenças e honorários de advogado."}, {"q": "Qual é o capital mínimo de uma sociedade por quotas?", "a": "O capital é livre, com o mínimo de 1 € por quota. Ainda assim, um capital muito baixo pode transmitir pouca confiança a bancos, senhorios e fornecedores."}]$c$::jsonb, 'rascunho', 1),
  ($c$lda-unipessoal-ou-empresario-em-nome-individual$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Lda, unipessoal ou nome individual$c$, $c$Lda, unipessoal ou empresário em nome individual: qual escolher$c$, $c$Diferenças entre empresário em nome individual, sociedade unipessoal e Lda em Portugal: responsabilidade pelas dívidas, IRS ou IRC, contabilidade, custos e sócios.$c$, $c$Guia · Comercial e Societário$c$, $c$Lda, unipessoal ou empresário em nome individual?$c$, $c$A grande diferença está na responsabilidade pelas dívidas. O empresário em nome individual responde com todo o seu património pessoal. Numa sociedade unipessoal ou numa Lda, em regra, só responde o património da sociedade. A fiscalidade também muda: o empresário em nome individual paga IRS; as sociedades pagam IRC, que em 2026 é de 19%, com taxa de 15% sobre os primeiros 50 000 € de lucro das PME.$c$, $c$## Empresário em nome individual
- Abre-se com uma declaração de início de atividade nas Finanças, sem custos de constituição.
- Responde pelas dívidas do negócio com o património pessoal e, em certos casos, com os bens comuns do casal.
- Paga IRS sobre os rendimentos da atividade, no regime simplificado ou com contabilidade organizada.
- Adequado para atividades pequenas e com pouco risco.

## Sociedade unipessoal por quotas
- Um único sócio, que pode ser uma pessoa ou outra sociedade.
- A responsabilidade fica, em regra, limitada ao património da sociedade.
- Paga IRC e tem contabilidade organizada obrigatória.
- Adequada para quem quer separar o património pessoal do negócio sem ter sócios.

## Sociedade por quotas (Lda)
- Dois ou mais sócios, cada um com a sua quota.
- Responsabilidade limitada, IRC e contabilidade organizada, como na unipessoal.
- As regras entre sócios ficam no pacto social e, de preferência, num [acordo parassocial](/guias/acordo-parassocial).

## Sociedade anónima
Pensada para projetos maiores: exige, em regra, cinco acionistas e um capital mínimo de 50 000 €.

## A responsabilidade limitada tem limites
- Os bancos pedem muitas vezes avales pessoais dos sócios.
- Os gerentes podem responder por dívidas fiscais e à Segurança Social. Veja [responsabilidade dos gerentes](/guias/responsabilidade-dos-gerentes).

## Como decidir
Ponderam-se o risco da atividade, o lucro previsto, a vontade de ter sócios ou investidores e os custos de contabilidade. Muitas vezes compensa começar com uma forma e mudar mais tarde. Veja [abrir empresa em Portugal](/guias/abrir-empresa-em-portugal) e, se não residir em Portugal, [empresa em Portugal para estrangeiros](/guias/abrir-empresa-em-portugal-estrangeiro).$c$, $c$[{"q": "Compensa mais pagar IRS ou IRC?", "a": "Depende do lucro e de como o retira da empresa. Com lucros baixos, o IRS do regime simplificado pode compensar; com lucros mais altos, a sociedade costuma ser mais eficiente. Convém fazer a conta com o contabilista."}, {"q": "Posso passar de empresário em nome individual para sociedade?", "a": "Sim. Pode constituir uma sociedade e transferir para ela o negócio, incluindo o estabelecimento, os contratos e os trabalhadores, com cuidados fiscais na transmissão."}]$c$::jsonb, 'rascunho', 2),
  ($c$abrir-empresa-em-portugal-estrangeiro$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Empresa em Portugal para estrangeiros$c$, $c$Abrir empresa em Portugal sendo estrangeiro: NIF, sócios e vistos$c$, $c$Como um estrangeiro abre empresa em Portugal: NIF, representante fiscal, sociedade estrangeira como sócia, beneficiário efetivo, conta bancária e residência.$c$, $c$Guia · Comercial e Societário$c$, $c$Abrir empresa em Portugal sendo estrangeiro$c$, $c$Um estrangeiro pode ser sócio e gerente de uma sociedade portuguesa nas mesmas condições que um português. O primeiro passo é obter o número de identificação fiscal (NIF); quem vive fora da União Europeia precisa, em regra, de representante fiscal. Depois, a sociedade constitui-se como qualquer outra. Viver e trabalhar em Portugal é uma questão diferente: para cidadãos de fora da UE, exige uma autorização de residência própria.$c$, $c$## Antes de constituir
- **NIF** de cada sócio e gerente, pedido nas Finanças, presencialmente ou através de representante.
- **Representante fiscal**, em regra obrigatório para quem reside fora da União Europeia.
- **Documentos de identificação** válidos e, se forem estrangeiros, eventualmente traduzidos.

## Uma sociedade estrangeira como sócia
É possível. É preciso uma certidão do registo comercial da sociedade estrangeira, apostilada e traduzida, e a identificação de quem a representa. A sociedade estrangeira também precisa de NIF português.

## Beneficiário efetivo
Tem de ser declarada a pessoa singular que, em última análise, controla a sociedade, mesmo quando o sócio é uma estrutura estrangeira. A declaração faz-se no prazo de 30 dias após a constituição e confirma-se todos os anos.

## Conta bancária
Os bancos aplicam regras de prevenção do branqueamento de capitais e pedem, normalmente, prova da origem dos fundos, do plano de negócio e dos beneficiários efetivos. Prepare estes documentos com antecedência.

## Residência e trabalho
- Cidadãos da União Europeia podem viver e trabalhar em Portugal, registando a residência.
- Cidadãos de outros países precisam de visto e de autorização de residência, por exemplo como empreendedores ou para atividade profissional independente. Ter uma empresa não dá, por si, direito de residência.

## Fiscalidade
A sociedade paga IRC em Portugal. Os dividendos pagos a sócios no estrangeiro podem beneficiar de convenções para evitar a dupla tributação. Convém planear com um contabilista antes de começar.

## Veja também
[Abrir empresa em Portugal](/guias/abrir-empresa-em-portugal) e [Lda, unipessoal ou nome individual](/guias/lda-unipessoal-ou-empresario-em-nome-individual). Atendemos em português, inglês e francês.$c$, $c$[{"q": "Preciso de viver em Portugal para ter uma empresa portuguesa?", "a": "Não. Pode ser sócio e gerente a partir do estrangeiro. Precisa de NIF e, se viver fora da União Europeia, em regra de representante fiscal."}, {"q": "Ter uma empresa em Portugal dá-me direito a viver cá?", "a": "Não automaticamente. Cidadãos de fora da União Europeia precisam de visto e de autorização de residência, que têm requisitos próprios."}]$c$::jsonb, 'rascunho', 3),
  ($c$acordo-parassocial$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Acordo parassocial$c$, $c$Acordo parassocial: o que deve prever um acordo entre sócios$c$, $c$O que é um acordo parassocial e o que deve incluir: gestão, decisões importantes, entrada e saída de sócios, preferência, impasses e não concorrência.$c$, $c$Guia · Comercial e Societário$c$, $c$Acordo parassocial: as regras entre sócios$c$, $c$O pacto social é público e regula a sociedade. O acordo parassocial é um contrato privado entre os sócios que completa o pacto: define quem decide o quê, como se resolvem impasses, o que acontece se um sócio quiser sair ou morrer e quanto vale a sua quota. É o documento que mais evita conflitos entre sócios, e é muito mais barato fazê-lo no início do que discutir depois.$c$, $c$## O que costuma incluir
- **Gestão:** quem é gerente, como se escolhe e como se substitui.
- **Decisões que exigem unanimidade ou maioria reforçada**, como vender ativos, contrair empréstimos ou admitir novos sócios.
- **Entradas e financiamento:** quem põe dinheiro, quando e em que condições.
- **Distribuição de lucros:** política de dividendos e reinvestimento.
- **Não concorrência e dedicação** de cada sócio ao negócio.

## Saída de sócios
- **Direito de preferência** na venda de quotas (veja [cessão de quotas](/guias/cessao-de-quotas)).
- **Arrastamento (drag along)** e **acompanhamento (tag along)**, para venda da empresa a terceiros.
- **Opções de compra e de venda** em caso de saída, incapacidade, divórcio ou morte de um sócio.
- **Fórmula de avaliação** da quota, para evitar discussões sobre o preço.

## Impasses
Numa sociedade com dois sócios a 50%, um desacordo pode paralisar a empresa. O acordo pode prever mediação, voto de qualidade, um terceiro independente ou um mecanismo de compra entre sócios.

## Valor do acordo
O acordo obriga os sócios entre si, mas, em regra, não pode ser invocado contra a sociedade para invalidar deliberações. Por isso, as regras mais importantes devem constar também do pacto social.

## Quando há conflito
Se o conflito já existe, veja [conflito entre sócios](/guias/conflito-entre-socios).

## Quando falar com uma advogada
Na constituição da sociedade ou quando entra um novo sócio ou investidor. Veja a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "O acordo parassocial tem de ser registado?", "a": "Não. É um contrato privado entre os sócios e não é público, ao contrário do pacto social, que fica no registo comercial."}, {"q": "Vale a pena um acordo parassocial numa sociedade pequena?", "a": "Sim, sobretudo com dois sócios a 50% ou entre familiares e amigos. É nessas sociedades que um impasse ou a saída de um sócio mais facilmente paralisa o negócio."}]$c$::jsonb, 'rascunho', 4),
  ($c$trespasse-de-estabelecimento$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Trespasse$c$, $c$Trespasse de restaurante ou loja: regras, senhorio e cuidados$c$, $c$Como funciona o trespasse de um estabelecimento comercial em Portugal: forma escrita, comunicação e preferência do senhorio, trabalhadores, licenças e dívidas.$c$, $c$Guia · Comercial e Societário$c$, $c$Trespasse: comprar ou vender um restaurante ou uma loja$c$, $c$O trespasse é a transmissão de um estabelecimento comercial como um todo: o espaço arrendado, o equipamento, a clientela e, em regra, os trabalhadores. Não precisa de autorização do senhorio, mas tem de ser feito por escrito e comunicado ao senhorio no prazo de 15 dias. Se o trespasse for uma venda, o senhorio tem direito de preferência, salvo se o contrato de arrendamento o excluir. No Algarve, é a forma mais comum de comprar um restaurante, bar ou loja já a funcionar.$c$, $c$## Trespasse ou cessão de quotas?
- **Trespasse:** compra-se o estabelecimento. As dívidas da sociedade que vende ficam, em regra, com ela.
- **Cessão de quotas:** compra-se a sociedade que é dona do negócio, com tudo o que ela tem e deve. Veja [cessão de quotas](/guias/cessao-de-quotas).

## O arrendamento
- O contrato de arrendamento passa para quem compra, sem autorização do senhorio.
- O trespasse tem de ser comunicado ao senhorio no prazo de 15 dias.
- Na venda, o senhorio tem direito de preferência: pode ficar com o estabelecimento pelo mesmo preço, salvo convenção em contrário.
- Confirme a renda, o prazo e as condições de renovação do contrato.

## Trabalhadores
Os contratos de trabalho passam automaticamente para quem compra, com a antiguidade. Quem vende continua, durante um período, solidariamente responsável pelas dívidas aos trabalhadores vencidas até à transmissão. Peça a lista de trabalhadores, salários e créditos em dívida.

## O que verificar antes de assinar
- Licenças: a comunicação prévia ou licença de utilização do espaço para essa atividade.
- Dívidas de renda, fornecedores, Finanças e Segurança Social.
- Equipamento: o que está incluído, se está pago e se há contratos de aluguer ou leasing.
- Faturação real dos últimos anos.

## Forma
O trespasse tem de ser feito por escrito. É recomendável um contrato completo, com inventário, preço, garantias de quem vende e uma cláusula de não concorrência na zona.

## Quando falar com uma advogada
Antes de pagar qualquer sinal. Veja a área de [Comercial e Societário](/servicos/comercial-e-societario) e, para negociar o arrendamento e os restantes contratos, [contratos comerciais](/guias/contratos-comerciais).$c$, $c$[{"q": "Preciso de autorização do senhorio para fazer um trespasse?", "a": "Não. Mas o trespasse tem de ser comunicado ao senhorio no prazo de 15 dias e, se for uma venda, o senhorio tem direito de preferência, salvo convenção em contrário."}, {"q": "As dívidas do restaurante passam para quem compra?", "a": "No trespasse, em regra, as dívidas a fornecedores, às Finanças e à Segurança Social ficam com a empresa que vende. As dívidas aos trabalhadores e os contratos de trabalho seguem regras próprias, por isso convém verificá-las antes."}]$c$::jsonb, 'rascunho', 5),
  ($c$cessao-de-quotas$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Cessão de quotas$c$, $c$Cessão de quotas: como vender ou comprar uma quota numa Lda$c$, $c$Como funciona a cessão de quotas em Portugal: forma escrita, consentimento da sociedade, direito de preferência, registo, IMT quando há imóveis e cuidados na compra.$c$, $c$Guia · Comercial e Societário$c$, $c$Cessão de quotas: vender ou comprar parte de uma Lda$c$, $c$A cessão de quotas é a venda de uma participação numa sociedade por quotas. Faz-se por documento escrito, sem escritura, e tem de ser registada no registo comercial no prazo de dois meses. Em regra, a cessão a terceiros precisa do consentimento da sociedade, salvo se for para o cônjuge, pais, filhos ou outros sócios. Quem compra uma quota compra uma parte da sociedade com tudo o que ela tem e deve.$c$, $c$## Passos
- **Verificar o pacto social e o [acordo parassocial](/guias/acordo-parassocial)**, que podem prever preferência dos outros sócios ou limites à venda.
- **Consentimento da sociedade**, quando necessário, dado por deliberação dos sócios.
- **Contrato de cessão**, por escrito, com o preço e as garantias.
- **Registo comercial**, no prazo de dois meses, e comunicação à sociedade.
- Se o comprador passar a ser gerente, nomeação e registo.

## Comprar uma sociedade: o que verificar
- Contas dos últimos anos e situação perante as Finanças e a Segurança Social.
- Dívidas a bancos, fornecedores e trabalhadores, e processos em tribunal.
- Contratos importantes, como o arrendamento do espaço, e licenças.
- Garantias de quem vende: uma cláusula que o obrigue a pagar dívidas anteriores que só apareçam depois.

## Impostos
- Quem vende pode ter mais-valias, tributadas em IRS ou IRC.
- Se a sociedade tiver imóveis e o comprador ficar com 75% ou mais do capital, pode haver IMT.

## Trespasse como alternativa
Se o objetivo é comprar só o negócio, sem a sociedade e o seu passado, o [trespasse](/guias/trespasse-de-estabelecimento) pode ser mais seguro.

## Quando falar com uma advogada
Antes de assinar e, sobretudo, antes de pagar. Veja a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "A cessão de quotas precisa de escritura?", "a": "Não. Basta um documento escrito, mas a cessão tem de ser registada no registo comercial no prazo de dois meses."}, {"q": "Os outros sócios podem impedir a venda da minha quota?", "a": "Em regra, a venda a terceiros precisa do consentimento da sociedade, e o pacto ou o acordo parassocial podem dar preferência aos outros sócios. A venda ao cônjuge, a pais, filhos ou a outros sócios é, em regra, livre."}]$c$::jsonb, 'rascunho', 6),
  ($c$contratos-comerciais$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Contratos comerciais$c$, $c$Contratos comerciais: cláusulas essenciais para proteger a empresa$c$, $c$Cláusulas a incluir num contrato comercial em Portugal: objeto, preço, prazos de pagamento, penalizações, responsabilidade, confidencialidade, rescisão, lei e tribunal.$c$, $c$Guia · Comercial e Societário$c$, $c$Contratos comerciais: o que não pode faltar$c$, $c$A maioria dos litígios entre empresas nasce de contratos vagos ou inexistentes. Um bom contrato comercial define com clareza o que se compra ou presta, o preço e os prazos de pagamento, o que acontece em caso de atraso ou incumprimento, quem responde pelos danos e como se termina a relação. Os contratos de fornecimento, distribuição, prestação de serviços e arrendamento comercial são os mais frequentes nas pequenas empresas.$c$, $c$## Cláusulas essenciais
- **Partes e objeto:** quem contrata e o que está incluído, com o detalhe necessário.
- **Preço e pagamento:** valores, faturação, prazos e juros de mora.
- **Prazos de entrega ou de execução**, e o que acontece se não forem cumpridos.
- **Cláusula penal:** um valor fixado à partida para o caso de incumprimento.
- **Limitação de responsabilidade**, dentro do que a lei permite.
- **Confidencialidade** e proteção de dados.
- **Duração, renovação e denúncia**, com os prazos de aviso.
- **Lei aplicável e tribunal competente**, ou arbitragem.

## Condições gerais
Quando a empresa usa os mesmos termos para todos os clientes, aplicam-se as regras das cláusulas contratuais gerais: têm de ser comunicadas e explicadas, e algumas cláusulas são proibidas. Se forem mal comunicadas, podem não valer.

## Prazos de pagamento entre empresas
Nas transações comerciais, há prazos máximos de pagamento e juros de mora comerciais. Em caso de atraso, o credor tem direito a uma indemnização mínima de 40 € por fatura pelos custos de cobrança. Veja [cobrar dívidas a clientes](/guias/cobrar-dividas-a-clientes).

## Arrendamento comercial
O arrendamento de lojas, restaurantes e escritórios tem regras próprias: prazo, renda, obras, transmissão por [trespasse](/guias/trespasse-de-estabelecimento) e direitos do senhorio. Negociar bem o arrendamento é muitas vezes decisivo para o negócio.

## Quando falar com uma advogada
Antes de assinar contratos de valor elevado, longa duração ou com exclusividade. Veja a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "Um acordo por e-mail vale como contrato?", "a": "Pode valer, se mostrar a vontade de ambas as partes sobre os elementos essenciais. Mas é mais difícil de provar e deixa muitas questões em aberto, como prazos, penalizações e responsabilidade."}, {"q": "Posso cobrar juros a um cliente que paga tarde?", "a": "Sim. Nas transações entre empresas, aplicam-se os juros de mora comerciais e uma indemnização mínima de 40 € por fatura pelos custos de cobrança, mesmo que o contrato não o diga."}]$c$::jsonb, 'rascunho', 7),
  ($c$cobrar-dividas-a-clientes$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Cobrar dívidas a clientes$c$, $c$Cobrar dívidas a clientes: da carta à injunção e ao tribunal$c$, $c$Como uma empresa cobra faturas em atraso em Portugal: interpelação, juros comerciais, indemnização de 40 €, injunção, ação em tribunal, execução e insolvência do devedor.$c$, $c$Guia · Comercial e Societário$c$, $c$Como cobrar dívidas de clientes$c$, $c$Uma fatura por pagar deve ser cobrada cedo: quanto mais tempo passa, menor a probabilidade de receber. O caminho habitual é uma interpelação escrita e, se não resultar, uma injunção, que é rápida e barata e, sem oposição, dá ao credor um título para avançar para a penhora. Nas transações entre empresas, o credor tem direito a juros de mora comerciais e a uma indemnização mínima de 40 € por fatura pelos custos de cobrança.$c$, $c$## 1. Organize a prova
Contrato ou proposta aceite, encomendas, guias de entrega, faturas, e-mails e mensagens em que o cliente reconhece a dívida.

## 2. Interpelação escrita
Uma carta, de preferência de advogado, com o valor, os juros e um prazo para pagar. Muitas dívidas resolvem-se nesta fase, por pagamento ou plano de prestações.

## 3. Injunção
Para dívidas de contratos até 15 000 € e, nas transações comerciais, de qualquer valor. É um procedimento online, com taxa de justiça reduzida. O devedor tem um prazo para pagar ou deduzir oposição; sem oposição, o credor obtém um título executivo. Veja [injunção](/guias/injuncao).

## 4. Ação em tribunal
Quando a dívida não cabe na injunção ou quando há oposição, o caso segue em tribunal, onde se discute se a dívida existe e quanto vale.

## 5. Execução e penhora
Com um título executivo, o credor pede a penhora de contas, créditos, salários ou bens do devedor, através de um agente de execução.

## Juros e custos
- Juros de mora comerciais, a uma taxa publicada todos os semestres.
- Indemnização mínima de 40 € por fatura pelos custos de cobrança, nas transações entre empresas.

## Se o devedor estiver insolvente
É preciso reclamar o crédito no processo de insolvência, dentro do prazo fixado na sentença. Veja [insolvência de empresa](/guias/insolvencia-de-empresa).

## Prevenir
Contratos claros, adiantamentos e garantias reduzem o risco. Veja [contratos comerciais](/guias/contratos-comerciais).$c$, $c$[{"q": "Quanto tempo tenho para cobrar uma fatura?", "a": "Depende do tipo de crédito. Alguns créditos de fornecimentos a consumidores presumem-se pagos ao fim de dois anos, e outros prescrevem em prazos mais longos. O mais seguro é agir nos primeiros meses de atraso."}, {"q": "Vale a pena cobrar uma dívida pequena?", "a": "Muitas vezes, sim: a injunção tem custos reduzidos e, nas transações entre empresas, o devedor paga também juros comerciais e uma indemnização mínima de 40 € por fatura."}]$c$::jsonb, 'rascunho', 8),
  ($c$injuncao$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Injunção$c$, $c$Injunção: como cobrar uma dívida de forma rápida e barata$c$, $c$Como funciona a injunção em Portugal: Balcão Nacional de Injunções, dívidas até 15 000 € ou transações comerciais, prazo do devedor, oposição e título executivo.$c$, $c$Guia · Comercial e Societário$c$, $c$Injunção: cobrar uma dívida sem um processo longo$c$, $c$A injunção é um procedimento que permite ao credor obter rapidamente um título executivo para cobrar uma dívida em dinheiro. Pede-se online, no Balcão Nacional de Injunções, para dívidas de contratos até 15 000 € e, nas transações comerciais entre empresas, de qualquer valor. O devedor é notificado para pagar ou deduzir oposição; se não fizer nenhuma das duas, o requerimento ganha força executiva e o credor pode pedir a penhora.$c$, $c$## Quando se usa
- Dívidas em dinheiro resultantes de contratos de valor até 15 000 €.
- Atrasos de pagamento em transações comerciais, sem limite de valor.
- Não serve para pedir indemnizações por danos ou outras obrigações que não sejam de pagar uma quantia.

## Como funciona
- O credor apresenta o requerimento, normalmente através de advogado ou solicitador, e paga a taxa de justiça, que depende do valor.
- O devedor é notificado para, no prazo de 15 dias, pagar ou deduzir oposição.
- **Sem oposição:** o requerimento recebe força executiva e o credor pode avançar para a execução e penhora.
- **Com oposição:** o processo passa para tribunal, onde se discute a dívida.

## Vantagens
- Rapidez e custos reduzidos, quando o devedor não contesta.
- Permite pedir o capital, os juros e, nas transações comerciais, a indemnização mínima de 40 € por fatura.

## Cuidados
- A morada do devedor tem de estar certa: se a notificação falhar, o processo atrasa.
- Pedir valores que não são devidos pode levar a condenação em multa.

## Credores ou devedores no estrangeiro
Entre países da União Europeia, existe a injunção de pagamento europeia, com regras próprias.

## Veja também
[Cobrar dívidas a clientes](/guias/cobrar-dividas-a-clientes) e a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "Recebi uma injunção. O que devo fazer?", "a": "Leia com atenção e conte o prazo de 15 dias. Se a dívida for devida, pague; se não for, ou se o valor estiver errado, deduza oposição dentro do prazo. Sem resposta, o credor pode avançar para a penhora."}, {"q": "Quanto custa uma injunção?", "a": "A taxa de justiça é reduzida e depende do valor da dívida. A estes custos juntam-se os honorários de quem apresenta o requerimento, se o credor não o fizer diretamente."}]$c$::jsonb, 'rascunho', 9),
  ($c$responsabilidade-dos-gerentes$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Responsabilidade dos gerentes$c$, $c$Responsabilidade do gerente: dívidas fiscais, reversão e riscos$c$, $c$Quando o gerente de uma Lda responde pessoalmente: reversão fiscal, dívidas à Segurança Social, danos à sociedade e a credores, insolvência culposa e como se proteger.$c$, $c$Guia · Comercial e Societário$c$, $c$Responsabilidade dos gerentes: quando a dívida da empresa passa para si$c$, $c$A responsabilidade limitada protege os sócios, mas não protege sempre os gerentes. As Finanças podem exigir ao gerente as dívidas fiscais da sociedade através da reversão, quando o património da empresa não chega. O mesmo pode acontecer com as dívidas à Segurança Social. O gerente responde também perante a sociedade e os credores pelos danos causados por má gestão, e pode ser afetado por uma insolvência qualificada como culposa.$c$, $c$## Reversão fiscal
- Só acontece se os bens da sociedade forem insuficientes para pagar a dívida.
- Visa quem exerceu efetivamente a gerência, mesmo que não estivesse registado como gerente.
- Para impostos que deviam ser pagos durante a sua gerência, o gerente tem de provar que a falta de pagamento não lhe é imputável.
- O gerente é notificado e pode contestar a reversão, através de audição prévia e oposição.

## Segurança Social
As contribuições em dívida podem também reverter para os gerentes. Reter as contribuições dos trabalhadores e não as entregar pode ainda ser crime.

## Perante a sociedade e os credores
- O gerente deve gerir com diligência e lealdade.
- Responde pelos danos que causar à sociedade por violação desses deveres.
- Responde perante os credores quando, por culpa sua, o património da sociedade se torna insuficiente para os pagar.

## Insolvência culposa
Se a insolvência for qualificada como culposa, por exemplo por dissipação de bens ou por não ter sido pedida a tempo, os gerentes podem ficar inibidos de gerir empresas e ser condenados a indemnizar os credores. Veja [insolvência de empresa](/guias/insolvencia-de-empresa).

## Como se proteger
- Separar sempre as contas pessoais das da empresa.
- Pagar primeiro impostos e contribuições, ou pedir planos de pagamento.
- Renunciar formalmente à gerência e registar a renúncia quando deixar o cargo.
- Pedir a insolvência a tempo quando a empresa não consegue pagar.

## Quando falar com uma advogada
Logo que receba uma notificação de reversão: os prazos para reagir são curtos. Veja [preciso de advogado para a minha empresa?](/guias/advogado-de-empresas) e a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "Sou gerente só no papel. Posso ser responsabilizado?", "a": "A reversão fiscal exige o exercício efetivo da gerência. Se nunca geriu de facto, pode defender-se com esse argumento, mas terá de o provar."}, {"q": "Deixei de ser gerente. Ainda respondo pelas dívidas?", "a": "Pode responder pelas dívidas relativas ao período em que foi gerente. Para as posteriores, é importante que a renúncia esteja formalizada e registada."}]$c$::jsonb, 'rascunho', 10),
  ($c$conflito-entre-socios$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Conflito entre sócios$c$, $c$Conflito entre sócios: direitos, impasses e saída da sociedade$c$, $c$Conflito entre sócios de uma Lda: direito à informação, impugnação de deliberações em 30 dias, destituição do gerente, exclusão, exoneração e venda da quota.$c$, $c$Guia · Comercial e Societário$c$, $c$Conflito entre sócios: o que pode fazer$c$, $c$Os conflitos entre sócios são comuns e podem paralisar uma empresa. A lei dá a cada sócio ferramentas: o direito à informação sobre a gestão, a impugnação de deliberações ilegais, normalmente no prazo de 30 dias, a destituição do gerente com justa causa e, em certos casos, a exclusão de um sócio ou a saída da sociedade. Muitas vezes, a melhor solução é negociar a compra ou venda de quotas.$c$, $c$## Direito à informação
Cada sócio pode pedir informação verdadeira, completa e elucidativa sobre a gestão e consultar a escrituração e os documentos da sociedade. Se a informação for recusada, pode pedir um inquérito judicial.

## Impugnar deliberações
- As deliberações contrárias à lei ou ao pacto podem ser anuladas em tribunal.
- O prazo para a ação de anulação é, em regra, de 30 dias.
- Algumas deliberações são nulas, e a nulidade pode ser invocada a todo o tempo.

## Destituir o gerente
Os sócios podem destituir o gerente a qualquer momento. Sem justa causa, a sociedade pode ter de o indemnizar. Com justa causa, como a violação grave dos seus deveres, um sócio pode pedir a destituição em tribunal.

## Exclusão e saída
- **Exclusão de sócio:** nos casos previstos no pacto ou quando o comportamento desleal ou perturbador de um sócio cause prejuízos relevantes à sociedade.
- **Exoneração:** nos casos previstos na lei ou no pacto, o sócio pode sair e receber o valor da sua quota.
- **Venda da quota** a outro sócio ou a terceiro (veja [cessão de quotas](/guias/cessao-de-quotas)).

## Impasse total
Quando dois sócios a 50% não se entendem, pode ser necessário negociar a saída de um deles ou, em último caso, a dissolução. Veja [encerrar uma empresa](/guias/encerrar-empresa).

## Prevenir
Um [acordo parassocial](/guias/acordo-parassocial) com regras de saída e de resolução de impasses evita a maioria destes conflitos.

## Quando falar com uma advogada
Antes da assembleia geral e logo após uma deliberação que o prejudique, por causa do prazo de 30 dias. Veja a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "O gerente não me dá acesso às contas. O que posso fazer?", "a": "Pode pedir a informação por escrito e, se for recusada, requerer um inquérito judicial à sociedade. A recusa injustificada pode também ser justa causa para destituir o gerente."}, {"q": "Quanto tempo tenho para impugnar uma deliberação?", "a": "Em regra, 30 dias para a ação de anulação, contados da data da assembleia ou de quando teve conhecimento da deliberação, conforme os casos."}]$c$::jsonb, 'rascunho', 11),
  ($c$registo-de-marca$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Registo de marca$c$, $c$Registo de marca em Portugal: como proteger o nome do negócio$c$, $c$Como registar uma marca no INPI: diferença entre firma e marca, pesquisa prévia, classes, oposição, duração de 10 anos e marca da União Europeia.$c$, $c$Guia · Comercial e Societário$c$, $c$Registo de marca: proteger o nome e o logótipo do negócio$c$, $c$Registar a firma de uma sociedade não protege o nome como marca. A marca regista-se no Instituto Nacional da Propriedade Industrial (INPI), para as classes de produtos ou serviços em que vai ser usada, e dá um direito exclusivo durante 10 anos, renovável. Antes de investir num nome, convém confirmar que não há marcas anteriores iguais ou parecidas, para não ter de mudar de nome mais tarde.$c$, $c$## Firma, marca e logótipo
- **Firma:** o nome da sociedade no registo comercial.
- **Marca:** o sinal que distingue produtos ou serviços no mercado.
- **Logótipo:** o sinal que identifica o estabelecimento ou a empresa.
São registos diferentes, com proteções diferentes.

## Passos
- **Pesquisa prévia** de marcas iguais ou semelhantes, em Portugal e na União Europeia.
- **Pedido online no INPI**, indicando o sinal (nominativo, figurativo ou misto) e as classes de produtos e serviços.
- **Publicação e oposição:** depois de publicado, terceiros podem opor-se ao pedido, em regra no prazo de dois meses.
- **Decisão**, e o registo vale 10 anos, renovável indefinidamente.

## Marca nacional ou europeia
- A marca nacional protege apenas em Portugal.
- A marca da União Europeia, registada no EUIPO, protege em todos os Estados-Membros com um único pedido.
- Para outros países, existe o registo internacional.

## Se alguém copiar a sua marca
Com a marca registada, pode exigir que o uso pare, pedir indemnização e, nos casos mais graves, apresentar queixa por crime. Sem registo, a defesa é muito mais difícil.

## Quando falar com uma advogada
Antes de lançar o nome, fazer o logótipo ou abrir o negócio. Veja [abrir empresa em Portugal](/guias/abrir-empresa-em-portugal) e a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "Registar a empresa protege o nome como marca?", "a": "Não. A firma da sociedade e a marca são registos diferentes. Para ter direito exclusivo ao nome nos seus produtos ou serviços, tem de registar a marca no INPI."}, {"q": "Quanto tempo dura o registo de uma marca?", "a": "10 anos, renováveis indefinidamente por períodos iguais, desde que a marca continue a ser usada."}]$c$::jsonb, 'rascunho', 12),
  ($c$insolvencia-de-empresa$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Insolvência de empresa$c$, $c$Insolvência de empresa: dever de apresentação, PER e alternativas$c$, $c$O que fazer quando a empresa não consegue pagar: prazo de 30 dias para pedir a insolvência, PER, RERE, insolvência culposa, efeitos para gerentes e credores.$c$, $c$Guia · Comercial e Societário$c$, $c$Insolvência de empresa: quando e como agir$c$, $c$Uma empresa está insolvente quando não consegue cumprir as suas obrigações vencidas. Nesse caso, a lei obriga a sociedade a pedir a insolvência no prazo de 30 dias a contar do conhecimento dessa situação. Antes de lá chegar, há instrumentos de recuperação, como o Processo Especial de Revitalização (PER) e o regime extrajudicial (RERE), que permitem negociar com os credores. Agir tarde pode tornar a insolvência culposa, com consequências pessoais para os gerentes.$c$, $c$## Sinais de alerta
- Atrasos sistemáticos a fornecedores, ao Estado ou aos trabalhadores.
- Penhoras e execuções a acumular.
- Capital próprio negativo e prejuízos sucessivos.

## Recuperar antes da insolvência
- **PER:** para empresas em situação económica difícil ou em insolvência iminente. O tribunal nomeia um administrador e as ações de cobrança ficam suspensas enquanto se negoceia um plano com os credores.
- **RERE:** negociação extrajudicial e confidencial com os credores, com um acordo depositado no registo.
- **Planos de pagamento** com as Finanças e a Segurança Social.

## Pedir a insolvência
- A sociedade tem 30 dias para se apresentar à insolvência depois de saber que está insolvente.
- O processo pode levar à recuperação, através de um plano de insolvência, ou à liquidação dos bens para pagar aos credores.

## Insolvência culposa
A insolvência é culposa quando foi criada ou agravada por atuação dolosa ou com culpa grave dos gerentes, por exemplo por dissipação de bens ou por não ter sido pedida a tempo. Os gerentes podem ficar inibidos de gerir empresas e ser obrigados a indemnizar os credores. Veja [responsabilidade dos gerentes](/guias/responsabilidade-dos-gerentes).

## Para credores
Se um cliente ou fornecedor for declarado insolvente, reclame o seu crédito dentro do prazo fixado na sentença. Veja [cobrar dívidas a clientes](/guias/cobrar-dividas-a-clientes).

## Se a empresa não tiver dívidas
Para fechar uma sociedade sem dívidas por pagar, o caminho é a dissolução. Veja [encerrar uma empresa](/guias/encerrar-empresa).

## Quando falar com uma advogada
Aos primeiros sinais de dificuldade, quando ainda há margem para negociar. Veja a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "Os gerentes ficam com as dívidas da empresa insolvente?", "a": "Não automaticamente. Mas podem responder por dívidas fiscais e à Segurança Social através de reversão e, se a insolvência for culposa, podem ter de indemnizar os credores."}, {"q": "O PER impede os credores de cobrar?", "a": "Durante as negociações, as ações de cobrança contra a empresa ficam suspensas. Se o plano for aprovado e homologado, vincula os credores, mesmo os que votaram contra."}]$c$::jsonb, 'rascunho', 13),
  ($c$encerrar-empresa$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Encerrar uma empresa$c$, $c$Encerrar uma empresa: dissolução, liquidação e cessação de atividade$c$, $c$Como fechar uma sociedade em Portugal: dissolução e liquidação, procedimento na hora, cessação de atividade, dívidas, trabalhadores e empresa parada.$c$, $c$Guia · Comercial e Societário$c$, $c$Encerrar uma empresa: como fechar corretamente$c$, $c$Uma sociedade não deixa de existir só porque parou de trabalhar. Para a encerrar, é preciso dissolvê-la, liquidar o património, pagando as dívidas e repartindo o que sobrar pelos sócios, e registar o encerramento. Quando não há bens nem dívidas, é possível fazer tudo de uma vez num procedimento de dissolução e liquidação na hora. Deixar uma empresa parada, sem a encerrar, mantém as obrigações declarativas e pode gerar coimas.$c$, $c$## Caminhos
- **Dissolução e liquidação na hora:** quando a sociedade não tem ativo nem passivo, faz-se num só ato, num balcão do registo.
- **Dissolução e liquidação por deliberação dos sócios:** com nomeação de liquidatário, pagamento das dívidas e partilha do saldo.
- **Insolvência:** quando a empresa não consegue pagar as dívidas. Veja [insolvência de empresa](/guias/insolvencia-de-empresa).

## Antes de encerrar
- Pagar ou acordar as dívidas a fornecedores, Finanças e Segurança Social.
- Terminar os contratos de trabalho com o procedimento legal, que dá aos trabalhadores direito a compensação.
- Terminar contratos de arrendamento, leasing e fornecimentos.
- Fazer as últimas contas com o contabilista certificado.

## Finanças e Segurança Social
- Entregar a declaração de cessação de atividade.
- Cumprir as últimas obrigações declarativas, incluindo a declaração de IRC do período de liquidação.

## Uma empresa parada
Deixar a sociedade sem atividade, mas sem a encerrar, mantém obrigações como a contabilidade e as declarações fiscais. Se não forem cumpridas, há coimas, e o registo pode abrir um procedimento oficioso de dissolução.

## Se houver conflito entre sócios
Veja [conflito entre sócios](/guias/conflito-entre-socios).

## Quando falar com uma advogada
Antes de decidir encerrar, sobretudo se houver dívidas, trabalhadores ou bens a repartir. Veja a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "Posso simplesmente deixar a empresa parada?", "a": "Pode suspender a atividade, mas a sociedade continua a ter obrigações contabilísticas e fiscais. Se não forem cumpridas, há coimas, e o registo pode iniciar a dissolução oficiosa."}, {"q": "E se a empresa tiver dívidas que não consegue pagar?", "a": "Nesse caso, a dissolução simples não é o caminho: a sociedade deve apresentar-se à insolvência, no prazo de 30 dias a contar do conhecimento dessa situação."}]$c$::jsonb, 'rascunho', 14),
  ($c$advogado-de-empresas$c$, 'pt', 'guia', 'comercial', 'Albufeira', $c$Preciso de advogado para a empresa?$c$, $c$Preciso de advogado para a minha empresa? Quando compensa$c$, $c$Quando compensa ter advogado numa empresa: constituição, acordo entre sócios, contratos, trespasse, cobranças, gerência, conflitos e insolvência. Honorários e avença.$c$, $c$Guia · Comercial e Societário$c$, $c$Preciso de advogado para a minha empresa?$c$, $c$Nem sempre. Uma sociedade simples, com um só sócio, pode ser constituída diretamente na Empresa na Hora ou online. O advogado compensa quando as decisões são difíceis de desfazer ou envolvem muito dinheiro: sociedades com vários sócios, compra de um negócio, contratos importantes, cobranças, conflitos entre sócios e dificuldades financeiras. Muitas pequenas empresas preferem uma avença mensal, para terem apoio jurídico quando precisam.$c$, $c$## O que faz um advogado pela empresa
- Escolhe a forma jurídica e redige o pacto social e o [acordo parassocial](/guias/acordo-parassocial).
- Analisa e negoceia a compra de um negócio, por [trespasse](/guias/trespasse-de-estabelecimento) ou [cessão de quotas](/guias/cessao-de-quotas).
- Redige e revê [contratos comerciais](/guias/contratos-comerciais) e arrendamentos, e protege o nome com o [registo de marca](/guias/registo-de-marca).
- Cobra dívidas, da interpelação à [injunção](/guias/injuncao) e à penhora.
- Defende os gerentes em reversões fiscais (veja [responsabilidade dos gerentes](/guias/responsabilidade-dos-gerentes)).
- Representa a empresa em conflitos entre sócios, processos de recuperação e insolvência.

## Avença mensal
Uma avença dá à empresa um valor fixo por mês para consultas e trabalho corrente, com previsibilidade de custos e resposta rápida.

## Honorários
Dependem do trabalho envolvido e de haver ou não litígio. Após a primeira consulta, enviamos uma proposta de honorários clara, antes de começar.

## Quando falar connosco
Antes de assinar: o pacto social, a compra de um negócio, um contrato importante ou um acordo com um sócio. Atendemos presencialmente em Albufeira ou por videochamada, em português, inglês e francês. Veja [abrir empresa em Portugal](/guias/abrir-empresa-em-portugal) e a área de [Comercial e Societário](/servicos/comercial-e-societario).$c$, $c$[{"q": "Preciso de advogado para abrir uma empresa?", "a": "Não é obrigatório. Mas compensa quando há vários sócios, investimento estrangeiro, imóveis ou um pacto social à medida, porque os erros da constituição custam caro mais tarde."}, {"q": "Trabalham com empresas de outros países?", "a": "Sim. Acompanhamos investidores e empresas estrangeiras que querem abrir ou comprar um negócio no Algarve, em português, inglês e francês."}]$c$::jsonb, 'rascunho', 15)
on conflict (lang, slug) do nothing;
