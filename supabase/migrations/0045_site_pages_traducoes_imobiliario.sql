-- Traduções EN e FR (rascunho) da página Direito Imobiliário e dos 9 guias mais úteis a compradores estrangeiros.
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$direito-imobiliario$t$, 'en', $t$real-estate-law$t$, $t$Real Estate Law$t$, $t$Real Estate Lawyer in Albufeira, Algarve | Margarida A. Oliveira$t$, $t$Buying, selling and renting property in Albufeira and the Algarve. Legal support from the promissory contract to the deed, including for buyers abroad.$t$, $t$Practice areas · Albufeira, Algarve$t$, $t$Real Estate Law in Albufeira$t$, $t$Buying, selling or renting out a property is one of the decisions with the greatest impact on your assets. We advise individuals, investors and companies at every stage, so that each step is taken with legal certainty.$t$, $t$## How we can help
- **Buying and selling property**: prior checks on the property, drafting or reviewing the promissory contract (CPCV) and support through to the deed or the authenticated private document.
- **Leases**, residential and commercial: drafting and reviewing contracts, rent reviews, non-payment and termination.
- **Licensing and regularisation**: habitation licence, building works and planning matters with the Town Council.
- **Short-term rentals (alojamento local)**: the legal framework for the activity, contracts and condominium issues.
- **Condominiums**: owners' meetings, rules and disputes between owners.
- **International clients**: support for buyers who live abroad, including obtaining the Portuguese tax number (NIF) and liaising with banks and notaries. See [buying property in Portugal as a foreigner](/en/guides/buying-property-in-portugal-as-a-foreigner).

## What we check before a purchase
- Permanent land registry certificate: who the owner is and whether there are mortgages, attachments or other charges.
- Property tax record (caderneta predial) and the tax status of the property.
- Habitation licence and compliance with the approved plans.
- Housing technical file and energy certificate, where applicable.
- Condominium debts and the condominium rules.

## How we work
We start with a consultation to understand the deal, the deadlines and your priorities. We then send a clear fee proposal and see the matter through to the end, with direct contact with the lawyer in charge.

If a dispute arises, for example with the seller, the builder or the landlord, we handle it under [Litigation and Arbitration](/en/services/litigation-and-arbitration).$t$, $t$[{"q": "At what stage should I contact the lawyer?", "a": "Ideally before signing the promissory contract or paying any deposit. That is when the land registry, licences and terms of the deal are checked, and when the clauses that protect the buyer or the seller are agreed."}, {"q": "Can I buy without travelling to Portugal?", "a": "Yes, with a power of attorney. The lawyer can handle every stage on your behalf, including the deed, and keep you informed remotely. Consultations can also take place by video call."}, {"q": "Do you attend the deed?", "a": "Yes. We prepare the documents, liaise with the notary or handle the authenticated private document ourselves, and accompany the client at signing."}, {"q": "Do you draft lease agreements?", "a": "Yes. We draft and review residential and commercial leases and handle non-payment, rent reviews and termination."}]$t$::jsonb),
  ($t$comprar-casa-em-portugal-estrangeiro$t$, 'en', $t$buying-property-in-portugal-as-a-foreigner$t$, $t$Buying as a foreigner$t$, $t$Buying Property in Portugal as a Foreigner: What You Need$t$, $t$What foreigners need to buy property in Portugal: tax number (NIF), bank account, power of attorney, non-resident taxes and the end of the property Golden Visa.$t$, $t$Guide · Real Estate Law$t$, $t$Buying property in Portugal as a foreigner$t$, $t$There are no restrictions on foreigners buying property in Portugal. You need a Portuguese tax number (NIF), usually a Portuguese bank account and, if you cannot be present, a power of attorney. Since 2026, buyers who are not tax resident in Portugal may pay property transfer tax (IMT) at a flat rate of 7.5% on homes, and since 2023 buying property no longer gives access to the Golden Visa.$t$, $t$## Tax number (NIF) and tax representative
A NIF is required to buy property. It can be requested at a tax office or through a lawyer acting under a power of attorney. Depending on your country of residence, you may need to appoint a tax representative in Portugal or sign up for electronic notifications from the Tax Authority.

## Bank account and source of funds
Banks and the professionals involved must confirm where the money comes from (anti-money laundering rules). Keep proof of the source of your funds at hand.

## Power of attorney
A power of attorney lets the lawyer handle everything without you having to travel: NIF, bank account, checks, promissory contract, deed and registration. If it is signed abroad, it may need an apostille and a translation.

## Taxes
- [7.5% IMT for non-residents](/en/guides/imt-for-non-residents), which may be partly refunded if you later become resident in Portugal.
- Stamp duty of 0.8%, annual municipal property tax (IMI) and, if you let the property, income tax on the rent.

## Golden Visa
Since October 2023, buying property no longer qualifies for a residence permit for investment. Other routes to residence exist, but they do not depend on buying a home.

## Inheritance and matrimonial property
Your home country may have its own rules on inheritance and on matrimonial property. It is worth thinking about this before deciding whose name the property will be in.

See the whole process in [buying a house in Portugal: step by step](/en/guides/buying-a-house-in-portugal).$t$, $t$[{"q": "Can I buy a house in Portugal without going there?", "a": "Yes, with a power of attorney. The lawyer can handle every stage on your behalf and keep you informed remotely."}, {"q": "Do you offer video call consultations?", "a": "Yes. Consultations can take place in person in Albufeira or online, by video call."}]$t$::jsonb),
  ($t$imt-nao-residentes$t$, 'en', $t$imt-for-non-residents$t$, $t$7.5% IMT for non-residents$t$, $t$7.5% IMT for Non-Residents in Portugal: Who Pays and Refunds$t$, $t$The flat 7.5% property transfer tax (IMT) for non-resident buyers of homes in Portugal: who it applies to, exceptions, couples and refunds.$t$, $t$Guide · Real Estate Law$t$, $t$7.5% IMT for non-residents$t$, $t$Since 2026, homes bought by people who are not tax resident in Portugal pay property transfer tax (IMT) at a flat rate of 7.5%, with no exemptions or reductions. Among other cases, anyone who has previously been tax resident in Portugal is excluded. Buyers who become resident in Portugal within the period set by law can ask for the difference to be refunded.$t$, $t$## Who it applies to
- Purchases of urban buildings or units intended exclusively for housing.
- By buyers who are not tax resident in Portugal and never have been.
- It does not cover land, rural property or commercial property.

## Couples
According to the Tax Authority's guidance, the 7.5% rate applies when both spouses are non-resident and have never been tax resident in Portugal.

## Refunds
If the buyer becomes tax resident in Portugal within the period set by law, they can ask for a refund of the difference between the 7.5% and the IMT they would have paid under the general rules. The request has its own deadline, counted from the change of residence.

## What to do before buying
- Confirm your tax residence status and your spouse's.
- If you plan to move to Portugal, consider the timing of the purchase and of the move.
- Include the 7.5% in your budget ([costs of buying property in Portugal](/en/guides/costs-of-buying-property-in-portugal)).

These rules are recent and administrative guidance is still being published. Always confirm the rules in force on the date of the deed. See also [buying property in Portugal as a foreigner](/en/guides/buying-property-in-portugal-as-a-foreigner).$t$, $t$[{"q": "I am Portuguese and live abroad. Do I pay 7.5%?", "a": "Anyone who has previously been tax resident in Portugal is outside the 7.5% rate, according to the published rules. It is worth confirming your specific situation before the deed."}]$t$::jsonb),
  ($t$comprar-casa-no-algarve$t$, 'en', $t$buying-property-in-the-algarve$t$, $t$Buying in the Algarve$t$, $t$Buying a Holiday Home or Investment Property in the Algarve$t$, $t$Buying a holiday home or investment property in the Algarve: taxes, short-term rentals, letting, villas with pools, building works and licences.$t$, $t$Guide · Real Estate Law$t$, $t$Buying a holiday home or investment property in the Algarve$t$, $t$A holiday home or investment property pays property transfer tax (IMT) at the rates for second homes, which are higher than those for a main home. In the Algarve there are also some typical issues: villas with pools and outbuildings that are not always licensed, short-term rental rules that vary from one municipality to another, and buyers who live abroad.$t$, $t$## Taxes
- IMT at second-home rates and stamp duty of 0.8% ([costs of buying property in Portugal](/en/guides/costs-of-buying-property-in-portugal)).
- If the buyer is not tax resident in Portugal, the [7.5% IMT rate](/en/guides/imt-for-non-residents) may apply.
- Annual municipal property tax (IMI) and, for high-value portfolios, the additional IMI.

## Villas, pools and outbuildings
In the Algarve it is common to find extensions, pools or outbuildings that are not shown in the licence or the land registry. This can block a mortgage, require regularisation or lead to fines. Compare what is actually there with the licence and the property tax record before going ahead ([what to check](/en/guides/property-checks-before-buying)).

## Earning an income from the property
- **Short-term rentals (alojamento local)**: depend on registration and municipal rules ([short-term rentals in Albufeira](/en/guides/short-term-rental-albufeira)).
- **Long-term lets**: require a written contract and notification to the Tax Authority.

## Buyers who live abroad
With a power of attorney, the lawyer can obtain your NIF, carry out the checks and sign the promissory contract and the deed on your behalf. See [buying property in Portugal as a foreigner](/en/guides/buying-property-in-portugal-as-a-foreigner).$t$, $t$[{"q": "Does buying property in the Algarve give the right to a residence permit?", "a": "No. Since October 2023, buying property no longer gives access to the residence permit for investment (Golden Visa)."}]$t$::jsonb),
  ($t$comprar-casa-em-portugal$t$, 'en', $t$buying-a-house-in-portugal$t$, $t$Buying a house: step by step$t$, $t$Buying a House in Portugal: the Complete Step-by-Step Guide (2026)$t$, $t$From budget to deed: the stages of buying a house in Portugal, the documents to check, the taxes to pay and what to watch out for at each step.$t$, $t$Guide · Real Estate Law$t$, $t$Buying a house in Portugal: the complete step-by-step guide$t$, $t$Buying a house in Portugal involves six stages: setting the budget and financing, choosing and checking the property, negotiating and signing the promissory contract (CPCV), obtaining the mortgage, paying the taxes and signing the deed, and registering the property in your name. This guide explains each stage and links to detailed answers.$t$, $t$## 1. Budget and financing
Before you start looking, add the taxes and purchase costs to the price; they usually amount to a significant share of the total (see [costs of buying property in Portugal](/en/guides/costs-of-buying-property-in-portugal)). If you need a mortgage, ask the bank for a simulation. Non-residents usually face different lending conditions, so check them early.

## 2. Choosing and checking the property
Before paying anything, confirm who the owner is, whether there are mortgages, attachments or other charges, whether there is a habitation licence and whether any condominium fees are owed. We explain what to ask for in [what to check before buying](/en/guides/property-checks-before-buying).

## 3. Offer and promissory contract
Once the price is agreed, buyer and seller usually sign a promissory contract of sale (CPCV) and a deposit is paid. This is when deadlines, conditions and the consequences of withdrawal are set. See [the CPCV: what it is and what to watch out for](/en/guides/cpcv-promissory-contract).

## 4. Mortgage
With the CPCV signed, the bank values the property and approves the loan. The promissory contract should say what happens if the mortgage is not approved.

## 5. Taxes and deed
Property transfer tax (IMT) and stamp duty are paid before the deed. The transfer is made by public deed or by an authenticated private document. At that point the seller hands over the property and the buyer pays the price.

## 6. Registration and after the purchase
The purchase is registered at the Land Registry, which protects the buyer against third parties. After that, the water, electricity and gas contracts are transferred and the annual municipal property tax (IMI) becomes payable.

## When to talk to a lawyer
The most useful moment is before signing the promissory contract or paying any deposit. At that stage a problem with the registry, the licence or the clauses can still be solved at no cost. See also [do I need a lawyer to buy property in Portugal?](/en/guides/do-i-need-a-lawyer-to-buy-property-in-portugal).$t$, $t$[{"q": "How long does it take to buy a house in Portugal?", "a": "It mainly depends on the mortgage and the paperwork. Between signing the promissory contract and the deed it is common for a few weeks to a few months to pass. A cash purchase with the documents in order can be quicker."}, {"q": "Who pays the purchase taxes?", "a": "As a rule, the buyer pays IMT and stamp duty on the purchase. The seller may have to pay income tax on any capital gain."}]$t$::jsonb),
  ($t$custos-de-comprar-casa$t$, 'en', $t$costs-of-buying-property-in-portugal$t$, $t$Costs of buying property$t$, $t$Costs of Buying Property in Portugal in 2026: IMT, Stamp Duty, Deed$t$, $t$The costs of buying property in Portugal in 2026: property transfer tax (IMT), stamp duty, deed or Casa Pronta, land registration and mortgage costs.$t$, $t$Guide · Real Estate Law$t$, $t$Costs of buying property in Portugal in 2026$t$, $t$On top of the price, the buyer pays property transfer tax (IMT, in bands depending on the value and type of home), stamp duty of 0.8% on the price, the deed and the land registration. At a Casa Pronta desk, the deed and registration cost around €375 for a purchase without a mortgage and around €700 with one. With a mortgage there is also stamp duty on the loan and the bank's costs.$t$, $t$## IMT (property transfer tax)
IMT is calculated on the higher of two values: the price or the tax value of the property. For a main home the rates are progressive, by bands; for holiday homes and investment property the rates are higher. In 2026, on the mainland, a main home is exempt up to €106,346 and a single rate of 7.5% applies above €1,150,853. The amounts for each band are in the table published by the Tax Authority, and the simulator on the Portal das Finanças gives the exact figure.

There are special regimes, including the [7.5% rate for non-resident buyers](/en/guides/imt-for-non-residents) and an exemption for buyers aged 35 or under buying their first main home in Portugal.

## Stamp duty
- 0.8% on the price (or on the tax value, if higher), paid together with IMT before the deed.
- With a mortgage, there is also stamp duty on the loan amount (0.6% for loans over five years) and on the interest.

## Deed and registration
- At a **Casa Pronta** desk, the package with the purchase and registration costs around €375; with a mortgage, around €700.
- At a notary, the price of the deed is set freely and the land registration is paid separately.
- If the purchase is made by authenticated private document, you pay for the authentication and the registration.

## Other costs to plan for
- Permanent land registry certificate (around €15 online) and other documents.
- Bank fees, property valuation and compulsory mortgage insurance.
- Lawyer's fees, if you use legal support.
- After the purchase, the annual municipal property tax (IMI).

## When to talk to a lawyer
Whether the property will be your main home, and whether you are young or non-resident, makes a big difference to the final amount. Confirming the tax treatment before the promissory contract avoids surprises at the deed.$t$, $t$[{"q": "Is IMT paid before or after the deed?", "a": "Before. IMT and stamp duty are paid before the deed or the authenticated private document, and the proof of payment is presented at signing. At Casa Pronta they can be paid at the desk."}, {"q": "Do the IMT amounts change every year?", "a": "The bands are usually updated in the State Budget. In 2026 they rose by around 2%. Always check the table in force on the date of the deed."}]$t$::jsonb),
  ($t$cpcv-contrato-promessa-compra-e-venda$t$, 'en', $t$cpcv-promissory-contract$t$, $t$CPCV and deposit$t$, $t$The CPCV in Portugal: Promissory Contract, Deposit and Risks$t$, $t$The Portuguese promissory contract of sale (CPCV) explained: what it should contain, how much the deposit usually is and what happens if someone pulls out.$t$, $t$Guide · Real Estate Law$t$, $t$The CPCV: what it is, how much deposit to pay and what to watch out for$t$, $t$The promissory contract of sale (CPCV) is the agreement in which buyer and seller commit to completing the sale later, at the deed. It does not transfer ownership, but it sets the price, the deposit, the deadlines and the consequences if either party pulls out. That is why it is the stage where a mistake costs the most.$t$, $t$## What the CPCV should contain
- Full identification of the buyer, the seller and the property (land registry description and tax article).
- Total price, deposit and any further payments, with payment dates.
- Deadline or date for the deed and who schedules it.
- Habitation licence and the status of the property (free of charges, occupants and belongings, or not).
- What happens if the mortgage is not approved.
- If the property is under construction, a description of the works and finishes.

## How much deposit to pay
The law does not set an amount. In practice it is negotiated between the parties and is usually between 10% and 20% of the price. The deposit is deducted from the final price at the deed.

## Form of the contract
The CPCV must be in writing. When it concerns a building that is completed or under construction, the law requires the signatures to be certified in person and the existence of a habitation or building licence to be confirmed.

## What if someone pulls out?
If the buyer fails to complete, they lose the deposit. If the seller fails to complete, they must pay back twice the deposit. In some cases it is possible to ask the court for specific performance, meaning the sale goes ahead even against the other party's will.

## When to talk to a lawyer
Before signing and before paying the deposit. Reviewing the contract and checking the property beforehand is the service with the greatest impact on the whole purchase. See how we work in [Real Estate Law](/en/services/real-estate-law).$t$, $t$[{"q": "Is the CPCV compulsory?", "a": "No. The purchase can be made directly at the deed. The CPCV is used when time is needed, for example to obtain a mortgage or gather documents, and it protects both parties during that period."}, {"q": "Can I use a CPCV template from the internet?", "a": "You can, but templates do not cover the specifics of each deal, such as the mortgage, building works or deadlines. A contract reviewed by a lawyer reduces the risk of disputes."}]$t$::jsonb),
  ($t$verificar-antes-de-comprar-casa$t$, 'en', $t$property-checks-before-buying$t$, $t$What to check before buying$t$, $t$What to Check Before Buying Property in Portugal: Registry, Licence$t$, $t$What to confirm before buying property in Portugal: land registry certificate, tax record, habitation licence, charges, condominium and energy certificate.$t$, $t$Guide · Real Estate Law$t$, $t$What to check before buying property in Portugal$t$, $t$Before paying any deposit, confirm who the owner is, whether the property has mortgages, attachments or other charges, whether there is a habitation licence that matches the use you intend, whether the area and description match reality, and whether any condominium fees are owed. These checks are made with public documents and prevent most problems.$t$, $t$## Documents to ask for
- **Permanent land registry certificate**: shows the owner, the description of the property and the registered charges (mortgages, attachments, usufructs, easements).
- **Property tax record (caderneta predial)**: shows the tax article, the tax value and the area held by the Tax Authority.
- **Habitation licence** (or a document exempting it, for older buildings).
- **Housing technical file**, for homes built from 2004 onwards.
- **Energy certificate**, compulsory for a sale.
- **Statement of condominium debts**, which the seller must present at the deed.

## What to compare
- Does the seller's name on the registry match the person selling? If it is an inheritance or a couple, everyone must take part.
- Do the area and layout (bedrooms, outbuildings, pool) match the registry, the tax record and the licence? Unlicensed works can block a mortgage or require regularisation.
- Is there a mortgage? It does not prevent the sale, but it must be cancelled at the deed.

## Cases that need more care
- Villas with outbuildings, pools or extensions.
- Rural properties or properties with land.
- Units intended for [short-term rental](/en/guides/short-term-rental-albufeira).
- Sales by heirs, companies or under a power of attorney.

## When to talk to a lawyer
When a document does not match, when the sale involves an inheritance or a power of attorney, or when the property has had building works. These are exactly the checks we carry out before the promissory contract, under [Real Estate Law](/en/services/real-estate-law).$t$, $t$[{"q": "Where can I get the permanent land registry certificate?", "a": "Online, on the Land Registry portal, or at any registry office. The online version costs around €15 and is valid for six months, with an access code you can share."}, {"q": "Can I buy a property without a habitation licence?", "a": "As a rule, the deed requires the habitation licence or a document exempting it, for example for buildings built before it became compulsory. If the licence does not exist or does not match the property, the problem must be solved before the purchase."}]$t$::jsonb),
  ($t$preciso-de-advogado-para-comprar-casa$t$, 'en', $t$do-i-need-a-lawyer-to-buy-property-in-portugal$t$, $t$Do I need a lawyer?$t$, $t$Do I Need a Lawyer to Buy Property in Portugal? When It Pays Off$t$, $t$Portuguese law does not require a lawyer to buy property, but at some stages legal support prevents losses. What a lawyer does and when it pays off.$t$, $t$Guide · Real Estate Law$t$, $t$Do I need a lawyer to buy property in Portugal?$t$, $t$It is not compulsory. The law allows you to buy property without a lawyer. But the lawyer is the only professional in the purchase who works solely for you: they check the property, draft or review the promissory contract, protect the deposit and handle the deed and registration. It pays off above all when there is a mortgage, building works, an inheritance, a short-term rental, or when the buyer does not live in Portugal.$t$, $t$## What a lawyer does when you buy property
- Checks the land registry, charges, habitation licence and tax status of the property ([what to check](/en/guides/property-checks-before-buying)).
- Negotiates and drafts or reviews the promissory contract, including the clauses on the mortgage and withdrawal.
- Confirms which taxes apply and any exemptions.
- Prepares the deed or draws up the authenticated private document, and applies for registration.
- Represents the buyer under a power of attorney if they cannot be present.

## Estate agent, bank and notary: what they do not do
The estate agent is paid on the sale and works to make the deal happen. The bank protects its own loan. The notary ensures the formal legality of the deed, but does not negotiate or defend the interests of either party.

## When it pays off most
- Before signing the promissory contract or paying the deposit.
- Properties with building works, outbuildings, land or inheritance issues.
- Purchases for [short-term rental](/en/guides/short-term-rental-albufeira) or investment.
- [Foreign buyers](/en/guides/buying-property-in-portugal-as-a-foreigner) or buyers who cannot be present.

## How much it costs
It depends on the work involved. We send a clear fee proposal after the first consultation, before any work starts.$t$, $t$[{"q": "Can the lawyer represent me at the deed?", "a": "Yes, with a power of attorney. This is a common solution for people who live outside Portugal or cannot be present on the scheduled date."}, {"q": "When should I contact the lawyer?", "a": "Ideally before signing the promissory contract. Once it is signed and the deposit paid, there is much less room to fix problems."}]$t$::jsonb),
  ($t$alojamento-local-albufeira$t$, 'en', $t$short-term-rental-albufeira$t$, $t$Short-term rentals in Albufeira$t$, $t$Short-Term Rentals (Alojamento Local) in Albufeira: 2026 Rules$t$, $t$What you need to know to buy or run a short-term rental (alojamento local) in Albufeira in 2026: registration, municipal rules, condominium and checks.$t$, $t$Guide · Real Estate Law$t$, $t$Short-term rentals (alojamento local) in Albufeira: 2026 rules$t$, $t$To run a short-term rental (alojamento local) you need a valid registration, notified to the Town Council, and you must comply with the rules on safety, insurance and the condominium. Since 2024, municipalities can adopt their own regulations, set containment areas and temporarily suspend new registrations, and in 2026 several municipalities are reviewing their rules. Before buying a property for short-term rental in Albufeira, confirm what the Council allows in that area.$t$, $t$## How registration works
- Registration is made by prior notification on the government's online one-stop desk (Balcão Único Eletrónico), addressed to the Town Council.
- The Council can object to the registration within the legal deadline.
- The registration number must appear in listings on booking platforms.

## The role of the Town Council
Municipalities can adopt short-term rental regulations, create containment areas with limits on new registrations and, until the regulation comes into force, suspend new registrations for a limited time. Municipalities with more than a thousand registrations (such as Albufeira) have had their deadline to decide extended to 31 December 2026. The rules for a given street or parish can therefore change quickly: always check the current position with Albufeira Town Council.

## Buying a property with a short-term rental registration
- The registration can be transferred with the sale, but you need to confirm that it is valid and that the municipal rules allow it.
- Check whether the unit is in a building divided into separate units and what the condominium says: the owners' meeting can, under certain conditions, object to the activity.
- Confirm the habitation licence and that the property meets the requirements (insurance, complaints book, safety).

## Tax obligations
Income from short-term rentals is taxed under personal income tax (IRS), or corporate tax (IRC) if run through a company. It is worth planning how the property will be run before buying.

## When to talk to a lawyer
Before signing the promissory contract for a property bought for short-term rental: this is the stage to confirm the registration, the municipal rules and the condominium position, and to make the deal conditional on them. See [what to check before buying](/en/guides/property-checks-before-buying) and [buying property in the Algarve](/en/guides/buying-property-in-the-algarve).$t$, $t$[{"q": "If I buy a property with a short-term rental registration, can I keep renting it out?", "a": "It depends on whether the registration is valid and on the municipal rules for that area. This should be checked before signing the promissory contract."}, {"q": "Can the condominium stop a short-term rental?", "a": "In buildings with several units, the law provides for situations in which the owners' meeting can object to the activity, for example in the case of repeated disturbance. It is worth reading the condominium rules before buying."}]$t$::jsonb),
  ($t$direito-imobiliario$t$, 'fr', $t$droit-immobilier$t$, $t$Droit immobilier$t$, $t$Avocate en droit immobilier à Albufeira | Margarida A. Oliveira$t$, $t$Achat, vente et location immobilière à Albufeira et en Algarve. Accompagnement juridique du compromis à l’acte de vente, y compris à distance.$t$, $t$Domaines d’intervention · Albufeira, Algarve$t$, $t$Droit immobilier à Albufeira$t$, $t$Acheter, vendre ou louer un bien immobilier est l’une des décisions qui pèsent le plus sur votre patrimoine. Nous accompagnons particuliers, investisseurs et entreprises à chaque étape, pour que chaque décision soit prise en toute sécurité juridique.$t$, $t$## Comment nous pouvons vous aider
- **Achat et vente immobilière** : vérification préalable du bien, rédaction ou relecture du compromis de vente (CPCV) et accompagnement jusqu’à l’acte de vente ou l’acte sous seing privé authentifié.
- **Baux** d’habitation et commerciaux : rédaction et relecture des contrats, révision des loyers, impayés et résiliation.
- **Permis et régularisation** : permis d’habiter, travaux et questions d’urbanisme auprès de la mairie.
- **Location de courte durée (alojamento local)** : cadre juridique de l’activité, contrats et questions de copropriété.
- **Copropriété** : assemblées générales, règlements et litiges entre copropriétaires.
- **Clients internationaux** : accompagnement des acheteurs qui vivent à l’étranger, y compris l’obtention du numéro fiscal portugais (NIF) et le lien avec les banques et les notaires. Voir [acheter au Portugal en tant qu’étranger](/fr/guides/acheter-au-portugal-en-tant-qu-etranger).

## Ce que nous vérifions avant un achat
- Certificat permanent du registre foncier : qui est le propriétaire et s’il existe des hypothèques, des saisies ou d’autres charges.
- Fiche fiscale du bien (caderneta predial) et situation fiscale.
- Permis d’habiter et conformité avec le projet approuvé.
- Fiche technique du logement et certificat énergétique, le cas échéant.
- Dettes de copropriété et règlement de copropriété.

## Notre façon de travailler
Nous commençons par une consultation pour comprendre l’opération, les délais et vos priorités. Nous vous adressons ensuite une proposition d’honoraires claire et suivons le dossier jusqu’au bout, en contact direct avec l’avocate responsable.

En cas de litige, par exemple avec le vendeur, le constructeur ou le bailleur, nous prenons le relais dans le domaine [Contentieux et arbitrage](/fr/services/contentieux-et-arbitrage).$t$, $t$[{"q": "À quel moment contacter l’avocate ?", "a": "Idéalement avant de signer le compromis de vente ou de verser un acompte. C’est à ce stade que l’on vérifie le registre foncier, les permis et les conditions de l’opération, et que l’on rédige les clauses qui protègent l’acheteur ou le vendeur."}, {"q": "Puis-je acheter sans me déplacer au Portugal ?", "a": "Oui, grâce à une procuration. L’avocate peut s’occuper de toutes les étapes en votre nom, y compris l’acte de vente, et vous tenir informé à distance. Les consultations peuvent aussi avoir lieu par visioconférence."}, {"q": "Assistez-vous à la signature de l’acte ?", "a": "Oui. Nous préparons les documents, faisons le lien avec le notaire ou établissons nous-mêmes l’acte sous seing privé authentifié, et accompagnons le client lors de la signature."}, {"q": "Rédigez-vous des baux ?", "a": "Oui. Nous rédigeons et relisons les baux d’habitation et commerciaux, et intervenons en cas d’impayés, de révision du loyer ou de résiliation."}]$t$::jsonb),
  ($t$comprar-casa-em-portugal-estrangeiro$t$, 'fr', $t$acheter-au-portugal-en-tant-qu-etranger$t$, $t$Acheter en tant qu’étranger$t$, $t$Acheter un bien au Portugal en tant qu’étranger : ce qu’il faut$t$, $t$Ce qu’il faut à un étranger pour acheter au Portugal : numéro fiscal (NIF), compte bancaire, procuration, impôts des non-résidents, fin du Golden Visa.$t$, $t$Guide · Droit immobilier$t$, $t$Acheter un bien au Portugal en tant qu’étranger$t$, $t$Aucune restriction n’empêche un étranger d’acheter un logement au Portugal. Il faut un numéro d’identification fiscale portugais (NIF), en général un compte bancaire portugais et, si vous ne pouvez pas être présent, une procuration. Depuis 2026, les acheteurs qui ne sont pas résidents fiscaux au Portugal peuvent payer les droits de mutation (IMT) à un taux fixe de 7,5 % sur un logement, et depuis 2023 l’achat ne donne plus accès au Golden Visa.$t$, $t$## NIF et représentant fiscal
Le NIF est obligatoire pour acheter. Il peut être demandé au centre des impôts ou par l’intermédiaire d’un avocat muni d’une procuration. Selon votre pays de résidence, il peut être nécessaire de désigner un représentant fiscal au Portugal ou d’adhérer aux notifications électroniques de l’administration fiscale.

## Compte bancaire et origine des fonds
Les banques et les professionnels concernés doivent vérifier l’origine des fonds (règles de lutte contre le blanchiment). Gardez à portée de main les justificatifs de la provenance de l’argent.

## Procuration
Une procuration permet à l’avocate de tout gérer sans que vous ayez à vous déplacer : NIF, compte bancaire, vérifications, compromis de vente, acte de vente et inscription au registre. Si elle est signée à l’étranger, elle peut nécessiter une apostille et une traduction.

## Impôts
- [IMT de 7,5 % pour les non-résidents](/fr/guides/imt-non-residents), avec possibilité de remboursement partiel si vous devenez résident au Portugal.
- Droit de timbre de 0,8 %, taxe foncière annuelle (IMI) et, si vous louez le bien, impôt sur les revenus locatifs.

## Golden Visa
Depuis octobre 2023, l’achat d’un bien immobilier ne permet plus d’obtenir un titre de séjour pour investissement. D’autres voies existent, mais elles ne dépendent pas de l’achat d’un logement.

## Succession et régime matrimonial
Votre pays d’origine peut avoir ses propres règles en matière de succession et de régime matrimonial. Mieux vaut y réfléchir avant de décider au nom de qui le bien sera acheté.

Voir toutes les étapes dans [acheter une maison au Portugal : étape par étape](/fr/guides/acheter-une-maison-au-portugal).$t$, $t$[{"q": "Puis-je acheter une maison au Portugal sans m’y rendre ?", "a": "Oui, grâce à une procuration. L’avocate peut s’occuper de toutes les étapes en votre nom et vous tenir informé à distance."}, {"q": "Proposez-vous des consultations par visioconférence ?", "a": "Oui. Les consultations peuvent avoir lieu au cabinet à Albufeira ou en ligne, par visioconférence."}]$t$::jsonb),
  ($t$imt-nao-residentes$t$, 'fr', $t$imt-non-residents$t$, $t$IMT de 7,5 % pour non-résidents$t$, $t$IMT de 7,5 % pour les non-résidents : qui paie, remboursement$t$, $t$Le taux fixe d’IMT de 7,5 % pour les acheteurs non résidents d’un logement au Portugal : champ d’application, exceptions, couples et remboursement.$t$, $t$Guide · Droit immobilier$t$, $t$IMT de 7,5 % pour les non-résidents$t$, $t$Depuis 2026, l’achat d’un logement par une personne qui n’est pas résidente fiscale au Portugal est soumis aux droits de mutation (IMT) à un taux fixe de 7,5 %, sans exonération ni réduction. En sont notamment exclues les personnes qui ont déjà été résidentes fiscales au Portugal. Celles qui deviennent résidentes au Portugal dans le délai prévu par la loi peuvent demander le remboursement de la différence.$t$, $t$## À qui s’applique ce taux
- Achat d’immeubles urbains ou de lots destinés exclusivement à l’habitation.
- Par des acheteurs qui ne sont pas résidents fiscaux au Portugal et ne l’ont jamais été.
- Ne concerne ni les terrains, ni les biens ruraux, ni les locaux commerciaux.

## Couples
Selon les instructions de l’administration fiscale, le taux de 7,5 % s’applique lorsque les deux époux sont non résidents et n’ont jamais été résidents fiscaux au Portugal.

## Remboursement
Si l’acheteur devient résident fiscal au Portugal dans le délai prévu par la loi, il peut demander le remboursement de la différence entre les 7,5 % et l’IMT qu’il aurait payé selon les règles générales. La demande doit être faite dans un délai propre, qui court à partir du changement de résidence.

## Avant d’acheter
- Vérifiez votre situation de résidence fiscale et celle de votre conjoint.
- Si vous prévoyez de vous installer au Portugal, réfléchissez au calendrier de l’achat et du déménagement.
- Intégrez les 7,5 % dans votre budget ([frais d’achat immobilier au Portugal](/fr/guides/frais-d-achat-immobilier-portugal)).

Ces règles sont récentes et les instructions administratives continuent d’être publiées. Vérifiez toujours le régime en vigueur à la date de l’acte. Voir aussi [acheter au Portugal en tant qu’étranger](/fr/guides/acheter-au-portugal-en-tant-qu-etranger).$t$, $t$[{"q": "Je suis Portugais et je vis à l’étranger. Dois-je payer 7,5 % ?", "a": "Les personnes qui ont déjà été résidentes fiscales au Portugal ne relèvent pas du taux de 7,5 %, selon les règles publiées. Il est utile de vérifier votre situation précise avant l’acte."}]$t$::jsonb),
  ($t$comprar-casa-no-algarve$t$, 'fr', $t$acheter-une-maison-en-algarve$t$, $t$Acheter en Algarve$t$, $t$Acheter une résidence secondaire ou un investissement en Algarve$t$, $t$Acheter une résidence secondaire ou un investissement en Algarve : impôts, location courte durée, villas avec piscine, travaux et permis.$t$, $t$Guide · Droit immobilier$t$, $t$Acheter une résidence secondaire ou un investissement en Algarve$t$, $t$Une résidence secondaire ou un bien d’investissement est soumis aux droits de mutation (IMT) aux taux applicables aux résidences secondaires, plus élevés que ceux de la résidence principale. En Algarve, certaines questions reviennent souvent : villas avec piscines et annexes pas toujours autorisées, règles de location de courte durée qui varient d’une commune à l’autre et acheteurs qui vivent à l’étranger.$t$, $t$## Impôts
- IMT aux taux des résidences secondaires et droit de timbre de 0,8 % ([frais d’achat immobilier au Portugal](/fr/guides/frais-d-achat-immobilier-portugal)).
- Si l’acheteur n’est pas résident fiscal au Portugal, le [taux d’IMT de 7,5 %](/fr/guides/imt-non-residents) peut s’appliquer.
- Taxe foncière annuelle (IMI) et, pour les patrimoines importants, l’IMI additionnel.

## Villas, piscines et annexes
En Algarve, il est fréquent de trouver des extensions, des piscines ou des annexes qui ne figurent ni dans le permis ni au registre foncier. Cela peut empêcher un crédit, imposer une régularisation ou entraîner des amendes. Comparez la réalité avec le permis et la fiche fiscale avant d’aller plus loin ([vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier)).

## Rentabiliser le bien
- **Location de courte durée (alojamento local)** : dépend de l’enregistrement et des règles municipales ([location de courte durée à Albufeira](/fr/guides/location-courte-duree-albufeira)).
- **Location de longue durée** : exige un bail écrit et une déclaration à l’administration fiscale.

## Acheteurs vivant à l’étranger
Avec une procuration, l’avocate peut obtenir votre NIF, mener les vérifications et signer le compromis et l’acte de vente en votre nom. Voir [acheter au Portugal en tant qu’étranger](/fr/guides/acheter-au-portugal-en-tant-qu-etranger).$t$, $t$[{"q": "Acheter en Algarve donne-t-il droit à un titre de séjour ?", "a": "Non. Depuis octobre 2023, l’achat d’un bien immobilier ne donne plus accès au titre de séjour pour investissement (Golden Visa)."}]$t$::jsonb),
  ($t$comprar-casa-em-portugal$t$, 'fr', $t$acheter-une-maison-au-portugal$t$, $t$Acheter : étape par étape$t$, $t$Acheter une maison au Portugal : toutes les étapes (2026)$t$, $t$Du budget à l’acte de vente : les étapes de l’achat d’un logement au Portugal, les documents à vérifier, les impôts à payer et les précautions à chaque étape.$t$, $t$Guide · Droit immobilier$t$, $t$Acheter une maison au Portugal : toutes les étapes$t$, $t$Acheter un logement au Portugal passe par six étapes : établir le budget et le financement, choisir et vérifier le bien, négocier et signer le compromis de vente (CPCV), obtenir le crédit, payer les impôts et signer l’acte, puis inscrire le bien à votre nom. Ce guide explique chaque étape et renvoie vers des réponses détaillées.$t$, $t$## 1. Budget et financement
Avant de chercher, ajoutez au prix les impôts et les frais d’achat, qui représentent en général une part importante du total (voir [frais d’achat immobilier au Portugal](/fr/guides/frais-d-achat-immobilier-portugal)). Si vous avez besoin d’un crédit, demandez une simulation à la banque. Les conditions sont souvent différentes pour les non-résidents : renseignez-vous tôt.

## 2. Choisir et vérifier le bien
Avant tout paiement, vérifiez qui est le propriétaire, s’il existe des hypothèques, des saisies ou d’autres charges, s’il y a un permis d’habiter et si des charges de copropriété restent impayées. Nous expliquons quoi demander dans [vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier).

## 3. Offre et compromis de vente
Une fois le prix convenu, l’acheteur et le vendeur signent en général un compromis de vente (CPCV) et un acompte est versé. C’est à ce moment que l’on fixe les délais, les conditions et les conséquences d’un désistement. Voir [le CPCV : ce qu’il faut savoir](/fr/guides/cpcv-compromis-de-vente).

## 4. Crédit immobilier
Une fois le CPCV signé, la banque évalue le bien et accorde le crédit. Le compromis doit prévoir ce qui se passe si le crédit est refusé.

## 5. Impôts et acte de vente
Les droits de mutation (IMT) et le droit de timbre sont payés avant l’acte. La vente est conclue par acte notarié ou par acte sous seing privé authentifié. À ce moment, le vendeur remet le bien et l’acheteur paie le prix.

## 6. Inscription et après l’achat
L’achat est inscrit au registre foncier, ce qui protège l’acheteur à l’égard des tiers. Ensuite, on transfère les contrats d’eau, d’électricité et de gaz, et la taxe foncière annuelle (IMI) devient due.

## Quand consulter une avocate
Le moment le plus utile est avant de signer le compromis ou de verser un acompte. À ce stade, un problème de registre, de permis ou de clauses peut encore être réglé sans frais. Voir aussi [faut-il un avocat pour acheter au Portugal ?](/fr/guides/faut-il-un-avocat-pour-acheter-au-portugal).$t$, $t$[{"q": "Combien de temps faut-il pour acheter au Portugal ?", "a": "Cela dépend surtout du crédit et des documents. Entre la signature du compromis et l’acte, il s’écoule souvent de quelques semaines à quelques mois. Un achat comptant, avec un dossier complet, peut être plus rapide."}, {"q": "Qui paie les impôts liés à l’achat ?", "a": "En règle générale, l’acheteur paie l’IMT et le droit de timbre sur l’achat. Le vendeur peut devoir payer l’impôt sur la plus-value, le cas échéant."}]$t$::jsonb),
  ($t$custos-de-comprar-casa$t$, 'fr', $t$frais-d-achat-immobilier-portugal$t$, $t$Frais d’achat immobilier$t$, $t$Frais d’achat immobilier au Portugal en 2026 : IMT, timbre, acte$t$, $t$Les frais d’achat d’un logement au Portugal en 2026 : droits de mutation (IMT), droit de timbre, acte ou Casa Pronta, registre et frais de crédit.$t$, $t$Guide · Droit immobilier$t$, $t$Frais d’achat immobilier au Portugal en 2026$t$, $t$En plus du prix, l’acheteur paie les droits de mutation (IMT, par tranches selon la valeur et le type de logement), un droit de timbre de 0,8 % sur le prix, l’acte et l’inscription au registre foncier. Au guichet Casa Pronta, l’acte et l’inscription coûtent environ 375 € pour un achat sans crédit et environ 700 € avec crédit. Avec un crédit immobilier s’ajoutent le droit de timbre sur le prêt et les frais bancaires.$t$, $t$## IMT (droits de mutation)
L’IMT est calculé sur la plus élevée de deux valeurs : le prix ou la valeur fiscale du bien. Pour une résidence principale, les taux sont progressifs, par tranches ; pour une résidence secondaire ou un investissement, les taux sont plus élevés. En 2026, sur le continent, la résidence principale est exonérée jusqu’à 106 346 € et un taux unique de 7,5 % s’applique au-delà de 1 150 853 €. Les montants de chaque tranche figurent dans le barème publié par l’administration fiscale, et le simulateur du Portal das Finanças donne le calcul exact.

Il existe des régimes particuliers, dont le [taux de 7,5 % pour les acheteurs non résidents](/fr/guides/imt-non-residents) et une exonération pour les acheteurs de 35 ans ou moins qui achètent leur première résidence principale au Portugal.

## Droit de timbre
- 0,8 % sur le prix (ou sur la valeur fiscale, si elle est supérieure), payé avec l’IMT avant l’acte.
- Avec un crédit immobilier s’ajoute un droit de timbre sur le montant du prêt (0,6 % pour les prêts de plus de cinq ans) et sur les intérêts.

## Acte et inscription
- Au guichet **Casa Pronta**, la formule comprenant l’achat et l’inscription coûte environ 375 € ; avec crédit et hypothèque, environ 700 €.
- Chez un notaire, le prix de l’acte est libre et l’inscription au registre est payée à part.
- Si l’achat se fait par acte sous seing privé authentifié, on paie l’authentification et l’inscription.

## Autres frais à prévoir
- Certificat permanent du registre foncier (environ 15 € en ligne) et autres documents.
- Frais bancaires, expertise du bien et assurances obligatoires du crédit.
- Honoraires d’avocat, si vous faites appel à un accompagnement juridique.
- Après l’achat, la taxe foncière annuelle (IMI).

## Quand consulter une avocate
Que le bien soit votre résidence principale, que vous soyez jeune ou non résident : le régime fiscal change beaucoup le montant final. Le vérifier avant le compromis évite les mauvaises surprises au moment de l’acte.$t$, $t$[{"q": "L’IMT se paie-t-il avant ou après l’acte ?", "a": "Avant. L’IMT et le droit de timbre sont payés avant l’acte notarié ou l’acte sous seing privé authentifié, et le justificatif est présenté lors de la signature. Au guichet Casa Pronta, ils peuvent être payés sur place."}, {"q": "Les montants de l’IMT changent-ils chaque année ?", "a": "Les tranches sont en général actualisées par la loi de finances. En 2026, elles ont augmenté d’environ 2 %. Vérifiez toujours le barème en vigueur à la date de l’acte."}]$t$::jsonb),
  ($t$cpcv-contrato-promessa-compra-e-venda$t$, 'fr', $t$cpcv-compromis-de-vente$t$, $t$CPCV et acompte$t$, $t$Le CPCV au Portugal : compromis de vente, acompte et précautions$t$, $t$Le compromis de vente portugais (CPCV) expliqué : ce qu’il doit contenir, le montant habituel de l’acompte et ce qui se passe en cas de désistement.$t$, $t$Guide · Droit immobilier$t$, $t$Le CPCV : ce que c’est, quel acompte verser et quelles précautions prendre$t$, $t$Le contrat de promesse d’achat et de vente (CPCV), équivalent du compromis de vente, est l’accord par lequel l’acheteur et le vendeur s’engagent à conclure la vente plus tard, lors de l’acte. Il ne transfère pas la propriété, mais il fixe le prix, l’acompte, les délais et les conséquences si l’une des parties se désiste. C’est donc l’étape où une erreur coûte le plus cher.$t$, $t$## Ce que doit contenir le CPCV
- Identification complète de l’acheteur, du vendeur et du bien (description au registre foncier et article fiscal).
- Prix total, montant de l’acompte et éventuels compléments, avec les dates de paiement.
- Délai ou date limite pour l’acte et qui le fixe.
- Permis d’habiter et situation du bien (libre de charges, d’occupants et de meubles, ou non).
- Ce qui se passe si le crédit immobilier est refusé.
- Si le bien est en construction, la description des travaux et des finitions.

## Quel acompte verser
La loi ne fixe pas de montant. En pratique, il est négocié entre les parties et se situe en général entre 10 % et 20 % du prix. L’acompte est déduit du prix final lors de l’acte.

## Forme du contrat
Le CPCV doit être écrit. Lorsqu’il porte sur un bâtiment construit ou en construction, la loi exige la reconnaissance des signatures en présence des parties et la certification de l’existence d’un permis d’habiter ou de construire.

## Et si quelqu’un se désiste ?
Si c’est l’acheteur qui ne respecte pas ses engagements, il perd l’acompte. Si c’est le vendeur, il doit rendre le double de l’acompte. Dans certains cas, il est possible de demander au tribunal l’exécution forcée, c’est-à-dire que la vente se fasse même sans l’accord de l’autre partie.

## Quand consulter une avocate
Avant de signer et de verser l’acompte. La relecture du contrat et la vérification préalable du bien sont le service qui a le plus d’impact sur tout l’achat. Découvrez notre façon de travailler en [droit immobilier](/fr/services/droit-immobilier).$t$, $t$[{"q": "Le CPCV est-il obligatoire ?", "a": "Non. L’achat peut se faire directement par l’acte. Le CPCV est utilisé quand il faut du temps, par exemple pour obtenir un crédit ou réunir des documents, et il protège les deux parties pendant cette période."}, {"q": "Puis-je utiliser un modèle de CPCV trouvé sur internet ?", "a": "Oui, mais les modèles ne tiennent pas compte des particularités de chaque opération, comme le crédit, les travaux ou les délais. Un contrat relu par un avocat réduit le risque de litige."}]$t$::jsonb),
  ($t$verificar-antes-de-comprar-casa$t$, 'fr', $t$verifications-avant-achat-immobilier$t$, $t$Vérifications avant l’achat$t$, $t$Que vérifier avant d’acheter au Portugal : registre, permis, charges$t$, $t$Ce qu’il faut vérifier avant d’acheter au Portugal : registre foncier, fiche fiscale, permis d’habiter, charges, copropriété et certificat énergétique.$t$, $t$Guide · Droit immobilier$t$, $t$Que vérifier avant d’acheter un bien au Portugal$t$, $t$Avant de verser un acompte, vérifiez qui est le propriétaire, si le bien est grevé d’hypothèques, de saisies ou d’autres charges, s’il existe un permis d’habiter compatible avec l’usage prévu, si la surface et la description correspondent à la réalité et si des charges de copropriété restent impayées. Ces vérifications se font à partir de documents publics et évitent la plupart des problèmes.$t$, $t$## Documents à demander
- **Certificat permanent du registre foncier** : indique le propriétaire, la description du bien et les charges inscrites (hypothèques, saisies, usufruits, servitudes).
- **Fiche fiscale (caderneta predial)** : indique l’article fiscal, la valeur fiscale et la surface déclarée à l’administration fiscale.
- **Permis d’habiter** (ou document qui en dispense, pour les bâtiments anciens).
- **Fiche technique du logement**, pour les logements construits à partir de 2004.
- **Certificat énergétique**, obligatoire pour vendre.
- **Attestation de dettes de copropriété**, que le vendeur doit présenter lors de l’acte.

## Ce qu’il faut comparer
- Le nom du vendeur au registre correspond-il à la personne qui vend ? S’il s’agit d’une succession ou d’un couple, tous doivent intervenir.
- La surface et la composition (chambres, annexes, piscine) correspondent-elles au registre, à la fiche fiscale et au permis ? Des travaux non autorisés peuvent empêcher le crédit ou imposer une régularisation.
- Y a-t-il une hypothèque ? Elle n’empêche pas la vente, mais doit être levée lors de l’acte.

## Situations qui demandent plus d’attention
- Villas avec annexes, piscines ou extensions.
- Biens en zone rurale ou avec terrain.
- Logements destinés à la [location de courte durée](/fr/guides/location-courte-duree-albufeira).
- Ventes par des héritiers, des sociétés ou par procuration.

## Quand consulter une avocate
Lorsqu’un document ne concorde pas, lorsque la vente implique une succession ou une procuration, ou lorsque le bien a fait l’objet de travaux. C’est précisément la vérification que nous menons avant le compromis, dans le domaine du [droit immobilier](/fr/services/droit-immobilier).$t$, $t$[{"q": "Où obtenir le certificat permanent du registre foncier ?", "a": "En ligne, sur le portail du registre foncier, ou dans n’importe quel bureau du registre. La version en ligne coûte environ 15 € et reste valable six mois, avec un code d’accès que vous pouvez partager."}, {"q": "Peut-on acheter un bien sans permis d’habiter ?", "a": "En règle générale, l’acte exige le permis d’habiter ou un document qui en dispense, par exemple pour les bâtiments construits avant qu’il ne devienne obligatoire. Si le permis n’existe pas ou ne correspond pas au bien, le problème doit être réglé avant l’achat."}]$t$::jsonb),
  ($t$preciso-de-advogado-para-comprar-casa$t$, 'fr', $t$faut-il-un-avocat-pour-acheter-au-portugal$t$, $t$Faut-il un avocat ?$t$, $t$Faut-il un avocat pour acheter au Portugal ? Rôle et intérêt$t$, $t$La loi portugaise n’impose pas d’avocat pour acheter un bien, mais à certaines étapes un conseil juridique évite des pertes. Son rôle et quand il est utile.$t$, $t$Guide · Droit immobilier$t$, $t$Faut-il un avocat pour acheter un bien au Portugal ?$t$, $t$Ce n’est pas obligatoire. La loi permet d’acheter sans avocat. Mais l’avocat est le seul professionnel de l’achat qui travaille uniquement pour vous : il vérifie le bien, rédige ou relit le compromis de vente, protège l’acompte et s’occupe de l’acte et de l’inscription au registre. Il est surtout utile en cas de crédit, de travaux, de succession, de location de courte durée ou quand l’acheteur ne vit pas au Portugal.$t$, $t$## Le rôle de l’avocat dans un achat immobilier
- Vérifie le registre foncier, les charges, le permis d’habiter et la situation fiscale du bien ([vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier)).
- Négocie et rédige ou relit le compromis de vente, y compris les clauses sur le crédit et le désistement.
- Confirme les impôts applicables et les éventuelles exonérations.
- Prépare l’acte notarié ou établit l’acte sous seing privé authentifié, et demande l’inscription au registre.
- Représente l’acheteur par procuration s’il ne peut pas être présent.

## Agent immobilier, banque et notaire : ce qu’ils ne font pas
L’agent immobilier est rémunéré sur la vente et travaille pour que l’opération se fasse. La banque protège son propre crédit. Le notaire garantit la légalité formelle de l’acte, mais ne négocie pas et ne défend les intérêts d’aucune des parties.

## Quand c’est le plus utile
- Avant de signer le compromis ou de verser l’acompte.
- Biens avec travaux, annexes, terrain ou succession.
- Achats destinés à la [location de courte durée](/fr/guides/location-courte-duree-albufeira) ou à l’investissement.
- [Acheteurs étrangers](/fr/guides/acheter-au-portugal-en-tant-qu-etranger) ou qui ne peuvent pas être présents.

## Combien ça coûte
Cela dépend du travail à réaliser. Nous vous adressons une proposition d’honoraires claire après la première consultation, avant de commencer.$t$, $t$[{"q": "L’avocat peut-il me représenter lors de l’acte ?", "a": "Oui, avec une procuration. C’est une solution courante pour les personnes qui vivent hors du Portugal ou ne peuvent pas être présentes à la date prévue."}, {"q": "Quand faut-il contacter l’avocat ?", "a": "Idéalement avant de signer le compromis de vente. Une fois le compromis signé et l’acompte versé, la marge pour corriger un problème est beaucoup plus réduite."}]$t$::jsonb),
  ($t$alojamento-local-albufeira$t$, 'fr', $t$location-courte-duree-albufeira$t$, $t$Location courte durée à Albufeira$t$, $t$Location courte durée (alojamento local) à Albufeira : règles 2026$t$, $t$Acheter ou exploiter une location de courte durée (alojamento local) à Albufeira en 2026 : enregistrement, règles municipales et copropriété.$t$, $t$Guide · Droit immobilier$t$, $t$Location de courte durée (alojamento local) à Albufeira : règles 2026$t$, $t$Pour exploiter une location de courte durée (alojamento local), il faut un enregistrement valide, déclaré à la mairie, et respecter les règles de sécurité, d’assurance et de copropriété. Depuis 2024, les communes peuvent adopter leurs propres règlements, définir des zones de restriction et suspendre temporairement les nouveaux enregistrements, et en 2026 plusieurs communes révisent leurs règles. Avant d’acheter un bien destiné à la location de courte durée à Albufeira, vérifiez ce que la mairie autorise dans ce secteur.$t$, $t$## Comment fonctionne l’enregistrement
- L’enregistrement se fait par simple déclaration préalable sur le guichet électronique unique (Balcão Único Eletrónico), adressée à la mairie.
- La mairie peut s’y opposer dans le délai légal.
- Le numéro d’enregistrement doit figurer dans les annonces publiées sur les plateformes.

## Le rôle de la mairie
Les communes peuvent adopter des règlements sur la location de courte durée, créer des zones de restriction limitant les nouveaux enregistrements et, jusqu’à l’entrée en vigueur du règlement, suspendre les nouveaux enregistrements pour une durée limitée. Les communes comptant plus de mille enregistrements (comme Albufeira) ont vu leur délai pour se prononcer prolongé jusqu’au 31 décembre 2026. Les règles applicables à une rue ou à un quartier peuvent donc changer rapidement : vérifiez toujours la situation actuelle auprès de la mairie d’Albufeira.

## Acheter un bien avec un enregistrement de location de courte durée
- L’enregistrement peut être transmis avec la vente, mais il faut vérifier qu’il est valide et que les règles municipales le permettent.
- Vérifiez si le logement fait partie d’un immeuble en copropriété et ce que prévoit la copropriété : l’assemblée peut, dans certaines conditions, s’opposer à l’activité.
- Vérifiez le permis d’habiter et que le bien remplit les exigences (assurance, registre des réclamations, sécurité).

## Obligations fiscales
Les revenus de location de courte durée sont imposés à l’impôt sur le revenu (IRS), ou à l’impôt sur les sociétés (IRC) si l’activité passe par une société. Mieux vaut décider du mode d’exploitation avant l’achat.

## Quand consulter une avocate
Avant de signer le compromis pour un bien acheté en vue d’une location de courte durée : c’est le moment de vérifier l’enregistrement, le règlement municipal et la copropriété, et de conditionner l’opération à ces vérifications. Voir [vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier) et [acheter une maison en Algarve](/fr/guides/acheter-une-maison-en-algarve).$t$, $t$[{"q": "Si j’achète un bien avec un enregistrement de location de courte durée, puis-je continuer à le louer ?", "a": "Cela dépend de la validité de l’enregistrement et des règles de la commune pour ce secteur. C’est une vérification à faire avant de signer le compromis."}, {"q": "La copropriété peut-elle interdire la location de courte durée ?", "a": "Dans les immeubles comptant plusieurs logements, la loi prévoit des cas où l’assemblée des copropriétaires peut s’opposer à l’activité, par exemple en cas de nuisances répétées. Mieux vaut connaître le règlement de copropriété avant l’achat."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
