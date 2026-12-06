-- Traduções EN e FR (rascunho) da página Família e Sucessões e dos 2 guias de sucessões para estrangeiros.
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$familia-e-sucessoes$t$, 'en', $t$family-and-inheritance-law$t$, $t$Family and Inheritance Law$t$, $t$Family and Inheritance Lawyer in Albufeira | Margarida A. Oliveira$t$, $t$Divorce, parental responsibilities, child maintenance, inheritance and estate division in Albufeira and the Algarve, including for clients living abroad.$t$, $t$Practice areas · Albufeira, Algarve$t$, $t$Family and Inheritance Law in Albufeira$t$, $t$Divorce, parental responsibilities, inheritance and the division of estates are matters that call for legal rigour and sensitivity. We handle each situation with discretion and, wherever possible, look for solutions by agreement.$t$, $t$## Family
- **Divorce**, by mutual consent or without the consent of one spouse.
- **Parental responsibilities**: arrangements, changes and non-compliance.
- **Maintenance** for children and between former spouses.
- **De facto unions**: rights, proof and dissolution.
- **Prenuptial agreements** and matrimonial property regimes.

## Inheritance
- **Declaration of heirs** (habilitação de herdeiros) and the list of assets for the Tax Authority.
- **Division of estates** by agreement or through inventory proceedings.
- **Wills** and succession planning.
- **Estates with assets in Portugal** and heirs living abroad. See [inheritance for foreigners with assets in Portugal](/en/guides/inheritance-for-foreigners-in-portugal).

## How we work
Whenever possible, we favour negotiation and agreement, which are usually quicker and less draining for everyone. When there is no agreement, we represent the client in court.

Everything you tell us is protected by professional confidentiality.$t$, $t$[{"q": "Does a divorce have to go through the courts?", "a": "Not necessarily. When both spouses agree, a divorce by mutual consent can be handled at the Civil Registry Office. Without agreement, the divorce is requested in court."}, {"q": "What is the declaration of heirs (habilitação de herdeiros)?", "a": "It is the document that identifies the heirs of a deceased person. It is usually the first step in dealing with bank accounts, registrations and the division of the estate, and can be done at a notary or a registry office."}, {"q": "Can an estate be divided by agreement?", "a": "Yes. When all the heirs agree, the estate can be divided by deed or by an authenticated private document. Without agreement, inventory proceedings are used."}, {"q": "Can you help heirs who live outside Portugal?", "a": "Yes. Consultations can take place by video call and, with a power of attorney, the lawyer can deal with every step in Portugal on your behalf."}]$t$::jsonb),
  ($t$heranca-de-estrangeiros-em-portugal$t$, 'en', $t$inheritance-for-foreigners-in-portugal$t$, $t$Inheritance for foreigners$t$, $t$Inheritance in Portugal for Foreigners: Applicable Law and Steps$t$, $t$When a foreigner dies with a home or bank accounts in Portugal: which law applies (EU Succession Regulation), declaration of heirs, tax and heirs abroad.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Inheritance for foreigners with assets in Portugal$t$, $t$When a foreigner dies with assets in Portugal, the law that decides who inherits is, as a rule, the law of the country where they were habitually resident at the time of death, unless they chose the law of their nationality in a will. The practical steps, however, take place in Portugal: notifying the Tax Authority, the declaration of heirs, stamp duty on assets located in Portugal and registering the property.$t$, $t$## Which law applies
- For deaths since 17 August 2015, the EU Succession Regulation applies, and Portugal applies it whatever the nationality of the deceased.
- **General rule**: the law of the country of habitual residence at the time of death. A British or French national who lived in the Algarve will, as a rule, have their estate governed by Portuguese law, including the forced share reserved for children and spouse.
- **Exception**: if they chose the law of their nationality in a will, that law governs the whole estate (see [wills for foreigners with a home in Portugal](/en/guides/will-for-foreigners-in-portugal)).

## Steps in Portugal
- Notification of the death to the Tax Authority (stamp duty form, Modelo 1), listing the assets located in Portugal, by the end of the third month after the month of death.
- Declaration of heirs (habilitação de herdeiros) in Portugal or, if the estate is handled in another EU country, a European Certificate of Succession.
- Releasing the bank accounts and registering the property in the heirs' names.
- Stamp duty of 10% for heirs who are not exempt, on the assets in Portugal. The spouse or partner, children and parents are exempt.

## Foreign documents
Death, marriage and birth certificates and foreign wills usually need an apostille and a certified translation. Each heir needs a Portuguese tax number (NIF).

## Heirs living abroad
With a power of attorney, the lawyer can represent the heirs at every stage without them having to travel: NIF, Tax Authority, declaration of heirs, banks, division of the estate and sale.

## When to talk to a lawyer
Whenever there is a foreign element: a foreign deceased or foreign heirs, assets in several countries, wills made outside Portugal. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).$t$, $t$[{"q": "Is a will made in my home country valid in Portugal?", "a": "As a rule, yes, if it complies with the formal rules of the country where it was made or of another country allowed by law. It must be presented with an apostille and a translation."}, {"q": "Do foreign heirs pay tax in Portugal?", "a": "Portuguese stamp duty applies to assets located in Portugal, with the same exemptions for spouse, children and parents. The heirs' country of residence may have its own taxes."}]$t$::jsonb),
  ($t$testamento-para-estrangeiros-em-portugal$t$, 'en', $t$will-for-foreigners-in-portugal$t$, $t$Wills for foreigners$t$, $t$Making a Will in Portugal as a Foreigner: Choosing the Law$t$, $t$Foreigners with a home in the Algarve: why make a Portuguese will, how to choose the law of your nationality and coordinate it with your will back home.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Wills for foreigners with a home in Portugal$t$, $t$A foreigner living in Portugal will, as a rule, have their estate governed by Portuguese law, including the forced share reserved for children and spouse. If you prefer the law of your own country, you can choose it expressly in a will. A Portuguese will for your assets in Portugal, coordinated with the one in your home country, makes things much simpler for your heirs.$t$, $t$## Why it matters
- Anyone habitually resident in Portugal is, as a rule, subject to Portuguese succession law, even as a foreign national (see [inheritance for foreigners](/en/guides/inheritance-for-foreigners-in-portugal)).
- Portuguese law reserves part of the estate for the spouse, children and parents. For people from countries with freedom of testation, such as the United Kingdom, this can come as a surprise.

## Choosing the law of your nationality
- In your will, you can choose for your whole estate to be governed by the law of the country of which you are a national.
- The choice must be express and clear. If you have more than one nationality, you can choose any of them.
- The choice does not depend on where the assets are: it also covers your home in Portugal.

## A Portuguese will or one from your home country?
- A will made abroad can be valid in Portugal, but it needs an apostille, a translation and sometimes proof of the foreign law.
- A public will made before a Portuguese notary, for your assets in Portugal, is quicker for your heirs to use.
- The two wills must be coordinated: a new will may revoke the earlier one unless it expressly preserves it.
- A joint will made by a couple, common in other countries, is not accepted under Portuguese law and can raise doubts.

## Other things to consider
- Your matrimonial property regime and whose name the house is in.
- Protecting the spouse or partner who will stay in Portugal.
- Inheritance taxes in Portugal and in your heirs' country.

## When to talk to a lawyer
When you buy a home in Portugal or move your residence here. We work in Portuguese, English and French, in person in Albufeira or by video call. See [buying property in Portugal as a foreigner](/en/guides/buying-property-in-portugal-as-a-foreigner) and [Family and Inheritance Law](/en/services/family-and-inheritance-law).$t$, $t$[{"q": "I am British and live in the Algarve. Which law applies to my estate?", "a": "As a rule, Portuguese law, because Portugal is your country of habitual residence. If you prefer English law, you should choose it expressly in a will."}, {"q": "Do I need a will in Portugal if I already have one at home?", "a": "It is not compulsory, but it is advisable for your assets in Portugal. It must be drafted in coordination with your will at home, so that one does not revoke the other."}]$t$::jsonb),
  ($t$familia-e-sucessoes$t$, 'fr', $t$droit-de-la-famille-et-des-successions$t$, $t$Famille et successions$t$, $t$Avocate en droit de la famille et des successions à Albufeira$t$, $t$Divorce, autorité parentale, pension alimentaire, successions et partages à Albufeira et en Algarve, y compris pour les clients vivant à l’étranger.$t$, $t$Domaines d’intervention · Albufeira, Algarve$t$, $t$Droit de la famille et des successions à Albufeira$t$, $t$Divorce, autorité parentale, successions et partages sont des questions qui demandent rigueur juridique et sensibilité. Nous accompagnons chaque situation avec discrétion et recherchons, chaque fois que possible, des solutions amiables.$t$, $t$## Famille
- **Divorce** par consentement mutuel ou sans le consentement de l’un des époux.
- **Autorité parentale** : organisation, modification et non-respect.
- **Pension alimentaire** pour les enfants et entre ex-époux.
- **Union de fait** : droits, preuve et dissolution.
- **Contrats de mariage** et régimes matrimoniaux.

## Successions
- **Acte de notoriété** (habilitação de herdeiros) et déclaration des biens à l’administration fiscale.
- **Partage de succession** à l’amiable ou par procédure d’inventaire.
- **Testaments** et planification successorale.
- **Successions avec des biens au Portugal** et héritiers vivant à l’étranger. Voir [succession des étrangers ayant des biens au Portugal](/fr/guides/succession-des-etrangers-au-portugal).

## Notre façon de travailler
Chaque fois que c’est possible, nous privilégions la négociation et l’accord, en général plus rapides et moins éprouvants pour tous. À défaut d’accord, nous représentons le client devant le tribunal.

Tout ce que vous nous confiez est protégé par le secret professionnel.$t$, $t$[{"q": "Le divorce doit-il passer par le tribunal ?", "a": "Pas nécessairement. Lorsque les époux sont d’accord, le divorce par consentement mutuel peut être traité à l’état civil (Conservatória do Registo Civil). À défaut d’accord, le divorce est demandé au tribunal."}, {"q": "Qu’est-ce que la habilitação de herdeiros ?", "a": "C’est l’acte, équivalent de l’acte de notoriété, qui établit qui sont les héritiers d’une personne décédée. C’est en général la première étape pour les comptes bancaires, les inscriptions au registre et le partage, et il peut être établi chez un notaire ou dans un bureau du registre."}, {"q": "Peut-on partager une succession à l’amiable ?", "a": "Oui. Lorsque tous les héritiers sont d’accord, le partage peut se faire par acte notarié ou par acte sous seing privé authentifié. À défaut d’accord, on recourt à la procédure d’inventaire."}, {"q": "Accompagnez-vous les héritiers qui vivent hors du Portugal ?", "a": "Oui. Les consultations peuvent avoir lieu par visioconférence et, avec une procuration, l’avocate s’occupe de toutes les démarches au Portugal en votre nom."}]$t$::jsonb),
  ($t$heranca-de-estrangeiros-em-portugal$t$, 'fr', $t$succession-des-etrangers-au-portugal$t$, $t$Succession des étrangers$t$, $t$Succession d’un étranger au Portugal : loi applicable et démarches$t$, $t$Décès d’un étranger ayant une maison ou des comptes au Portugal : loi applicable (règlement européen), acte de notoriété, impôts et héritiers à l’étranger.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Succession des étrangers ayant des biens au Portugal$t$, $t$Lorsqu’un étranger décède en laissant des biens au Portugal, la loi qui détermine les héritiers est, en règle générale, celle du pays de sa résidence habituelle au moment du décès, sauf s’il a choisi par testament la loi de sa nationalité. Mais les démarches pratiques se font au Portugal : déclaration à l’administration fiscale, acte de notoriété, droit de timbre sur les biens situés au Portugal et inscription des biens au registre.$t$, $t$## Quelle loi s’applique
- Pour les décès survenus depuis le 17 août 2015, le règlement européen sur les successions s’applique, et le Portugal l’applique quelle que soit la nationalité du défunt.
- **Règle générale** : la loi du pays de résidence habituelle au moment du décès. Un Français ou un Britannique qui vivait en Algarve verra en principe sa succession régie par la loi portugaise, y compris la réserve des enfants et du conjoint.
- **Exception** : s’il a choisi par testament la loi de sa nationalité, cette loi régit toute la succession (voir [testament pour les étrangers ayant une maison au Portugal](/fr/guides/testament-pour-etrangers-au-portugal)).

## Démarches au Portugal
- Déclaration du décès à l’administration fiscale (formulaire Modelo 1 du droit de timbre), avec la liste des biens situés au Portugal, avant la fin du troisième mois suivant celui du décès.
- Acte de notoriété (habilitação de herdeiros) au Portugal ou, si la succession est traitée dans un autre pays de l’Union européenne, certificat successoral européen.
- Déblocage des comptes bancaires et inscription des biens immobiliers au nom des héritiers.
- Droit de timbre de 10 % pour les héritiers non exonérés, sur les biens situés au Portugal. Le conjoint ou partenaire de fait, les enfants et les parents sont exonérés.

## Documents étrangers
Les actes de décès, de mariage et de naissance et les testaments étrangers nécessitent en général une apostille et une traduction certifiée. Chaque héritier a besoin d’un numéro fiscal portugais (NIF).

## Héritiers vivant à l’étranger
Avec une procuration, l’avocate peut représenter les héritiers à chaque étape, sans qu’ils aient à se déplacer : NIF, administration fiscale, acte de notoriété, banques, partage et vente.

## Quand consulter une avocate
Dès qu’il y a un élément étranger : défunt ou héritiers étrangers, biens dans plusieurs pays, testaments établis hors du Portugal. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Le testament fait dans mon pays est-il valable au Portugal ?", "a": "En règle générale, oui, s’il respecte les règles de forme du pays où il a été établi ou d’un autre pays prévu par la loi. Il doit être présenté avec une apostille et une traduction."}, {"q": "Les héritiers étrangers paient-ils des impôts au Portugal ?", "a": "Le droit de timbre portugais s’applique aux biens situés au Portugal, avec les mêmes exonérations pour le conjoint, les enfants et les parents. Le pays de résidence des héritiers peut prévoir ses propres impôts."}]$t$::jsonb),
  ($t$testamento-para-estrangeiros-em-portugal$t$, 'fr', $t$testament-pour-etrangers-au-portugal$t$, $t$Testament pour étrangers$t$, $t$Testament au Portugal pour les étrangers : choisir la loi applicable$t$, $t$Étrangers propriétaires en Algarve : pourquoi faire un testament au Portugal, comment choisir la loi de sa nationalité et l’articuler avec son testament.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Testament pour les étrangers ayant une maison au Portugal$t$, $t$Un étranger qui vit au Portugal voit en principe sa succession régie par la loi portugaise, y compris la réserve des enfants et du conjoint. S’il préfère la loi de son pays, il peut la choisir expressément par testament. Un testament portugais pour les biens au Portugal, articulé avec celui du pays d’origine, simplifie beaucoup la tâche des héritiers.$t$, $t$## Pourquoi c’est important
- Toute personne qui réside habituellement au Portugal relève en principe de la loi portugaise des successions, même si elle est étrangère (voir [succession des étrangers](/fr/guides/succession-des-etrangers-au-portugal)).
- La loi portugaise réserve une part de la succession au conjoint, aux enfants et aux parents. Les règles diffèrent de celles du droit français, notamment sur la part du conjoint survivant.

## Choisir la loi de sa nationalité
- Dans votre testament, vous pouvez choisir que toute votre succession soit régie par la loi du pays dont vous avez la nationalité.
- Ce choix doit être exprès et clair. Si vous avez plusieurs nationalités, vous pouvez choisir l’une d’elles.
- Le choix ne dépend pas de l’endroit où se trouvent les biens : il couvre aussi votre maison au Portugal.

## Testament portugais ou testament de votre pays ?
- Un testament établi à l’étranger peut être valable au Portugal, mais il nécessite une apostille, une traduction et parfois la preuve de la loi étrangère.
- Un testament authentique établi devant un notaire portugais, pour les biens au Portugal, est plus rapide à utiliser pour les héritiers.
- Les deux testaments doivent être articulés : un nouveau testament peut révoquer le précédent s’il ne le préserve pas expressément.
- Le testament conjoint d’un couple n’est pas admis par la loi portugaise et peut soulever des difficultés.

## Autres points à prévoir
- Votre régime matrimonial et le nom sous lequel la maison est détenue.
- La protection du conjoint ou du partenaire qui restera au Portugal.
- Les impôts de succession au Portugal et dans le pays des héritiers.

## Quand consulter une avocate
Lors de l’achat d’une maison au Portugal ou de votre installation ici. Nous recevons en portugais, en anglais et en français, au cabinet à Albufeira ou par visioconférence. Voir [acheter au Portugal en tant qu’étranger](/fr/guides/acheter-au-portugal-en-tant-qu-etranger) et [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Je suis Français et je vis en Algarve. Quelle loi s’applique à ma succession ?", "a": "En principe, la loi portugaise, puisque le Portugal est le pays de votre résidence habituelle. Si vous préférez la loi française, vous devez la choisir expressément par testament."}, {"q": "Ai-je besoin d’un testament au Portugal si j’en ai déjà un en France ?", "a": "Ce n’est pas obligatoire, mais c’est conseillé pour vos biens au Portugal. Il doit être rédigé en cohérence avec votre testament français, pour que l’un ne révoque pas l’autre."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
