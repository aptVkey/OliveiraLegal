-- Traduções EN e FR (rascunho) das últimas páginas portuguesas sem tradução:
-- 8 guias de Imobiliário e 7 localidades (Guia, Paderne, Ferreiras, Silves, Portimão, Faro e Olhão).
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$imt-jovem$t$, 'en', $t$imt-exemption-young-buyers-portugal$t$, $t$IMT exemption for buyers up to 35$t$, $t$IMT Exemption for Young Buyers in Portugal (2026)$t$, $t$Exemption from IMT and stamp duty for buyers aged 35 or under buying their first permanent home in Portugal: 2026 limits, conditions and how to apply.$t$, $t$Guide · Real Estate Law$t$, $t$IMT exemption for young buyers in 2026: who qualifies and how to apply$t$, $t$Buyers aged 35 or under who buy their first permanent home in Portugal may be exempt from property transfer tax (IMT) and from stamp duty on the purchase. In 2026, the exemption is full up to €330,539 on the mainland; above that value, and up to a ceiling, it is partial. The exemption is claimed in the IMT return, before the deed.$t$, $t$## Who can benefit
- Buyers aged 35 or under on the date of purchase.
- Who are not counted as a dependant for income tax (IRS) purposes in the year of purchase.
- Who have never owned a residential property.
- Who buy the home as their own permanent residence.

## Limits in 2026
- Full exemption up to €330,539 (mainland).
- Partial exemption between that value and about €660,982: tax is paid only on the part above the limit.
- Above that, there is no exemption.
- The limits are different in the autonomous regions (Azores and Madeira).

## Conditions after the purchase
The home must become your tax address within the period set by law and remain your own permanent residence for the required time. If not, the benefit is lost and the tax becomes due.

## How to apply
The exemption is claimed in the IMT return (Modelo 1), on the Tax Portal (Portal das Finanças) or at the office where the deed is signed, before the deed. If two people buy together and only one meets the requirements, the exemption applies to that person’s share.

## Who it is for
The exemption is for people who will live in the home as tax residents in Portugal. A holiday home or a purchase by a non-resident does not qualify.

## When to speak to a lawyer
In joint purchases, with homes priced close to the limits, or when a home has already been in your name (for example, through an inheritance), the answer is not always obvious. It is worth checking before the promissory contract. See also [the costs of buying property](/en/guides/costs-of-buying-property-in-portugal).$t$, $t$[{"q": "Does the young buyers’ exemption cover the stamp duty on the mortgage?", "a": "No. The exemption covers stamp duty on the purchase of the property, but not the stamp duty due on the mortgage loan."}, {"q": "I inherited part of a house. Can I still get the exemption?", "a": "It depends on the specific situation, in particular the nature and size of the inherited share. It is one of the cases where the documents should be reviewed before going ahead."}]$t$::jsonb),
  ($t$escritura-ou-documento-particular-autenticado$t$, 'en', $t$deed-or-authenticated-private-document-portugal$t$, $t$Deed or authenticated document$t$, $t$Notarial Deed or Authenticated Private Document in Portugal$t$, $t$A property purchase in Portugal can be signed by notarial deed, at Casa Pronta or by a private document authenticated by a lawyer. Differences, costs and care.$t$, $t$Guide · Real Estate Law$t$, $t$Notarial deed or authenticated private document?$t$, $t$The sale of a home in Portugal can be formalised by public deed (escritura, at a notary), at the Casa Pronta desk or by an authenticated private document (documento particular autenticado), which can be done by lawyers, solicitadores, notaries and registry offices. All three have the same legal effect: they transfer ownership. What changes is the place, the price and how the registration is handled.$t$, $t$## Public deed
Signed before a notary, who reads the document to the parties and confirms their identity and intentions. The price is set freely and the registration is handled separately or by the notary.

## Casa Pronta
A desk at the registry offices where, in a single appointment, the purchase is signed, the taxes are paid and the home is registered. It has a fixed price (about €375 without a mortgage and about €700 with one).

## Authenticated private document
The parties sign the contract and a lawyer (or solicitador, notary or registry office) authenticates the document, confirming the parties’ identity and intentions. The document is filed electronically and the registration is requested online. It is a common option when the lawyer has handled the whole process.

## Which to choose
- With a mortgage, the bank usually says where it prefers the signing to take place.
- If the lawyer handled the checks and the promissory contract, the authenticated private document keeps everything with the same professional.
- What matters most is not the form but that the property checks and taxes are dealt with before signing.

See the costs of each option in [the costs of buying property](/en/guides/costs-of-buying-property-in-portugal).$t$, $t$[{"q": "Is an authenticated private document as safe as a notarial deed?", "a": "Yes. It has the same value for transferring ownership and for registration, provided the formalities are met, including electronic filing of the document."}, {"q": "Can the lawyer register the property?", "a": "Yes. Lawyers can request the land registration online, so the purchase and registration are handled in the same process."}]$t$::jsonb),
  ($t$comprar-casa-com-hipoteca-ou-penhora$t$, 'en', $t$buying-property-with-mortgage-or-attachment-portugal$t$, $t$Property with a mortgage or attachment$t$, $t$Buying Property with a Mortgage or Attachment in Portugal$t$, $t$A property with a mortgage can be sold in Portugal if the mortgage is cancelled at the deed. An attachment (penhora) needs more care. How it works.$t$, $t$Guide · Real Estate Law$t$, $t$Buying a property with a mortgage or attachment: is it possible?$t$, $t$Yes. It is very common to buy a home that still has the seller’s mortgage on it: the debt is paid from the sale price and the mortgage is cancelled at the signing itself. An attachment (penhora) is different and more delicate: it must be lifted before or at the time of the purchase, with the agreement of the creditor or the court, or the buyer may end up with the problem.$t$, $t$## Property with a mortgage
1. The seller asks the bank for the amount owed on the expected date of the deed.
2. At the signing, part of the price is paid to the seller’s bank, which issues the release document (distrate) authorising the cancellation of the mortgage.
3. The cancellation is registered together with the purchase.

The promissory contract should provide for this procedure and ensure the home is handed over free of encumbrances.

## Property with an attachment
An attachment results from a debt of the owner (to the Tax Authority, Social Security, a bank or another creditor) in enforcement proceedings. To buy safely you need to:
- Know who is owed, how much and in which proceedings.
- Obtain the agreement of the creditor and the enforcement agent for the payment and the lifting of the attachment.
- Make sure the cancellation is registered.

## Other encumbrances to check
Usufruct, rights of residence, easements, leases and registered court actions also affect what you are buying. They appear on the [land registry certificate](/en/guides/property-checks-before-buying).

## When to speak to a lawyer
Whenever the certificate shows an attachment, a court action or an encumbrance you do not understand. These situations can be resolved, but should not go ahead without advice.$t$, $t$[{"q": "Can I pay the deposit if the property has a mortgage?", "a": "Yes, as long as the promissory contract provides that the mortgage is cancelled at the deed and says what happens if that is not possible. With an attachment, more caution is advisable before paying anything."}, {"q": "Who pays for cancelling the mortgage?", "a": "As a rule, the seller, because the debt is theirs. The promissory contract should say so expressly."}]$t$::jsonb),
  ($t$desistencia-do-negocio-sinal$t$, 'en', $t$withdrawing-from-property-purchase-deposit-portugal$t$, $t$Withdrawal: what happens to the deposit$t$, $t$Pulling Out of a Property Purchase in Portugal: the Deposit$t$, $t$If the buyer pulls out, they lose the deposit; if the seller pulls out, they repay double. When there are exceptions and what specific performance is.$t$, $t$Guide · Real Estate Law$t$, $t$Pulling out of the deal: what happens to the deposit?$t$, $t$If the buyer pulls out without a reason provided for in the contract, they lose the deposit (sinal) they paid. If the seller pulls out, they must repay double the deposit. Alternatively, the party who kept their side of the deal can, in some cases, ask the court to order the sale even against the other party’s will (specific performance). What the promissory contract says can change these rules.$t$, $t$## The deposit rule
- **The buyer pulls out:** the seller may keep the deposit.
- **The seller pulls out:** the buyer may claim double the deposit.
- If the home was handed over before the deed, the rules may be different.

## When pulling out is justified
The promissory contract may include conditions, such as mortgage approval. If the mortgage is refused and the contract provided for it, the buyer can withdraw and get the deposit back. There are also grounds when the seller cannot hand over the home in the promised condition (for example, with an attachment still to be cancelled).

## Specific performance
Instead of keeping the deposit or claiming double, the party who kept their side can ask the court to stand in for the party who pulled out and order the sale. This is possible in most promises to buy a home, even if the contract says otherwise, when the buyer has already paid a deposit and the property can still be sold.

## What to do
1. Gather the promissory contract, proof of payment and the correspondence exchanged.
2. Send a written notice setting a deadline to perform.
3. If there is no reply, weigh with a lawyer whether to claim the deposit (or double) or seek specific performance.

See also [the promissory contract (CPCV)](/en/guides/cpcv-promissory-contract).$t$, $t$[{"q": "The seller received a better offer. Can they pull out?", "a": "They can refuse to sell, but must repay double the deposit, and the buyer can instead ask the court for specific performance of the contract."}, {"q": "Is there a deadline to act?", "a": "Yes, there are legal deadlines to enforce your rights. Do not let months go by without taking a position in writing."}]$t$::jsonb),
  ($t$advogado-ou-solicitador-compra-de-casa$t$, 'en', $t$lawyer-or-solicitador-buying-property-portugal$t$, $t$Lawyer or solicitador?$t$, $t$Lawyer or Solicitador When Buying Property in Portugal$t$, $t$Lawyers and solicitadores in Portugal can both handle documents, authentication and registration. The difference lies in legal advice and representation in disputes.$t$, $t$Guide · Real Estate Law$t$, $t$Lawyer or solicitador: who does what when buying property$t$, $t$In Portugal, lawyers (advogados) and solicitadores, a separate legal profession, can both handle documents, authenticate contracts and request registrations. The main difference lies in broader legal advice and representation in court: if a dispute arises (with the seller, the builder or the bank), only a lawyer can act for you at every stage.$t$, $t$## What both can do
- Obtain certificates and documents.
- Authenticate the [private sale document](/en/guides/deed-or-authenticated-private-document-portugal).
- Request the land registration.
- Handle powers of attorney and matters with the Tax Authority.

## What sets the lawyer apart
- Legal advice in every area the purchase may touch: family (matrimonial property regime), inheritance, companies, tax, leases.
- Negotiating and drafting contracts with protective clauses.
- Representation in court, at every level, if the deal goes wrong.
- Bound by the Statute of the Portuguese Bar Association and professional secrecy.

## How to choose
In simple purchases with documents in order, the difference may be small. With a mortgage, building works, an inheritance, foreign buyers or a risk of conflict, having a lawyer from the start gives more security, because the person who checked the deal is the one who defends it if needed.

See also [do I need a lawyer to buy property?](/en/guides/do-i-need-a-lawyer-to-buy-property-in-portugal)$t$, $t$[{"q": "Can a solicitador represent me in court?", "a": "Solicitadores have a limited role in court proceedings. In a dispute with the seller or the builder, representation is by a lawyer."}]$t$::jsonb),
  ($t$quanto-custa-advogado-compra-de-casa$t$, 'en', $t$lawyer-fees-buying-property-portugal$t$, $t$How much a lawyer costs$t$, $t$How Much a Lawyer Costs to Buy Property in Portugal$t$, $t$How lawyer fees are set for buying property in Portugal, what is usually included and what to ask before hiring a lawyer.$t$, $t$Guide · Real Estate Law$t$, $t$How much does a lawyer cost to buy property?$t$, $t$It depends on the work the deal requires: a simple purchase with documents in order is different from a purchase with a mortgage, works to be legalised, an inheritance or a buyer who lives abroad. Most important is to receive, before work starts, a written fee proposal setting out what is included.$t$, $t$## How fees are set
- **Fixed fee for the transaction**: the most common approach for a property purchase. It gives predictability.
- **Hourly**: used when the work is hard to predict, for example long negotiations.
- Expenses such as certificates, registrations and official fees are usually paid separately.

## What should be included
- Checking the registration, encumbrances, licence and tax position of the property.
- Reviewing or drafting the promissory contract.
- Support through to the deed or the authentication of the document, and registration.
- Power of attorney and representation, if needed.

## What to ask before hiring
1. What is and is not included?
2. Are expenses charged separately?
3. Who handles the process and how can I contact them?
4. How long until the deed?

## How we work
We start with a consultation to understand the deal. We then present a clear fee proposal, before any work starts, with direct contact with the lawyer in charge. We work in English, French and Portuguese. See the [Real Estate Law](/en/services/real-estate-law) practice area.$t$, $t$[{"q": "Is the first consultation paid?", "a": "Yes. The fee is given when booking and depends on the format (in person or online). At the consultation you will learn the next steps and an estimate of costs."}]$t$::jsonb),
  ($t$inquilino-nao-paga-renda$t$, 'en', $t$tenant-not-paying-rent-portugal$t$, $t$Tenant not paying rent$t$, $t$Tenant Not Paying Rent in Portugal: What Landlords Can Do$t$, $t$What a landlord in Portugal can do when a tenant stops paying rent: deadlines, notice of termination and the special eviction procedure.$t$, $t$Guide · Real Estate Law$t$, $t$Tenant not paying rent: what the landlord can do$t$, $t$When a tenant stops paying, the landlord can claim the rent arrears and, if non-payment lasts for the period set by law (as a rule, three months), terminate the lease. If the tenant does not leave, the next step is the special eviction procedure or an eviction action in court. The landlord may never change the locks, cut off electricity or water, or remove the tenant’s belongings on their own initiative.$t$, $t$## First steps
1. Confirm the amounts owed and gather the lease, receipts and correspondence.
2. Send a written demand with a deadline to pay.
3. Consider whether an agreement to pay or to leave is possible.

## Terminating the lease
If the arrears last for the period set by law, the landlord can terminate the lease by notice to the tenant, served in the required form (for example, a judicial notice or personal service by a lawyer or enforcement agent). In some cases the tenant can end the default by paying the arrears and the statutory compensation within the deadline.

## Special eviction procedure
With the lease terminated and the tenant still in the property, the landlord can use the special eviction procedure at the Tenant and Landlord Office (Balcão do Arrendatário e do Senhorio), provided the lease was reported to the Tax Authority and stamp duty was paid. In more complex cases, an eviction action is brought in court.

## What not to do
Changing locks, cutting off utilities or removing the tenant’s belongings is illegal and can make the landlord liable.

## Prevention
A well-drafted [lease agreement](/en/guides/lease-agreement-portugal), with suitable guarantees and reported to the Tax Authority, makes it much easier to react if the tenant defaults.$t$, $t$[{"q": "How long does an eviction take?", "a": "It depends on the route chosen, whether the tenant opposes it and the workload of the services involved. The special eviction procedure is, as a rule, faster than a court action."}, {"q": "I am a tenant and received a notice of termination. What should I do?", "a": "Read the deadlines carefully and seek advice immediately. In some situations it is possible to end the default or to contest."}]$t$::jsonb),
  ($t$casa-nova-com-defeitos$t$, 'en', $t$defects-in-new-build-property-portugal$t$, $t$New-build home with defects$t$, $t$Defects in a New-Build Home in Portugal: Warranty and Claims$t$, $t$Bought a new-build home in Portugal with defects? Warranty periods (5 years, 10 for structural defects), how to report them and what you can demand.$t$, $t$Guide · Real Estate Law$t$, $t$New-build home with defects: deadlines and how to claim$t$, $t$Anyone who buys a home from a professional seller (a builder or developer) in Portugal has a legal warranty: 10 years for defects in structural elements and 5 years for the rest. Once a defect is found, report it in writing as soon as possible. You can demand repair, replacement, a price reduction or, in serious cases, termination of the contract.$t$, $t$## Which defects are covered
Leaks, cracks, plumbing or electrical problems, insulation, window frames and, in general, anything that makes the home different from what was promised or unfit for normal use.

## How to claim
1. Record the defects with photos, dates and, if possible, a technical report.
2. Notify the seller in writing (registered letter with acknowledgement of receipt or e-mail with proof of receipt), describing the defects and what you demand.
3. Give a reasonable deadline for the repair.
4. If there is no reply, consider court action or arbitration.

The law sets deadlines to report a defect after finding it and to take legal action. Do not let time pass.

## Resale home bought from a private seller
The rules are different and stricter for the buyer: the warranty depends on what was agreed and on the defects the seller knew of or concealed. That is why [checks before buying](/en/guides/property-checks-before-buying) matter so much.

## Common parts of the building
Defects in the common parts (roof, façade, garage) are normally claimed by the condominium management (see [condominium problems](/en/guides/condominium-problems-portugal)).

## When to speak to a lawyer
When the builder does not reply, disputes responsibility or proposes repairs that do not solve the problem. The deadlines are short and a well-drafted notice makes a difference. See also the [Litigation and Arbitration](/en/services/litigation-and-arbitration) practice area.$t$, $t$[{"q": "Does the warranty pass to the next buyer?", "a": "As a rule, warranty rights follow the property if it is resold within the warranty period. The specific situation should be checked."}]$t$::jsonb),
  ($t$guia$t$, 'en', $t$guia$t$, $t$Lawyer in Guia$t$, $t$Lawyer in Guia, Albufeira · Businesses, Leases and Property$t$, $t$Lawyer for people who live or run a business in Guia, Albufeira: companies, leases, employment, property and family. Office in Albufeira, in person or online.$t$, $t$Lawyers · Guia, Albufeira$t$, $t$A lawyer for people who live or work in Guia$t$, $t$We advise individuals and businesses in Guia from our law office in the centre of Albufeira, a few minutes away. Shops and restaurants, villas and housing developments between the EN125 road and the coast, employment contracts and leases: we handle these matters closely, in person or by video call, in English, French or Portuguese.$t$, $t$## How we can help
- **Businesses and trade**: setting up companies, contracts with suppliers and customers, debt recovery. See [Corporate and Commercial Law](/en/services/corporate-and-commercial-law).
- **Commercial and residential leases**: leases for shops and restaurants, rent arrears and ending the lease. See [lease agreements](/en/guides/lease-agreement-portugal).
- **Employment**: contracts, working hours and shifts in shops and restaurants, seasonal work and dismissals. See [Employment Law](/en/services/employment-law).
- **Property**: buying and selling villas and apartments, prior checks and the promissory contract. See [Real Estate Law](/en/services/real-estate-law).
- **Family and inheritance**: divorce, parental responsibilities, division of estates and wills. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).

## Common situations in Guia
- Restaurants and shops that need to review their leases, employment contracts or supply contracts.
- Employees with questions about working hours, shifts, holidays or the end of a fixed-term contract.
- Buying villas and apartments in recent developments, where the habitation licence and the technical file should be checked (see [what to check before buying](/en/guides/property-checks-before-buying)).
- Defects in new-build homes and the builder’s warranty (see [new-build home with defects](/en/guides/defects-in-new-build-property-portugal)).

## Where matters are dealt with
Guia is part of the municipality of Albufeira, so its matters are handled at Albufeira’s public offices: the Tax Office, the registry offices, the Town Council (licences and short-term rentals) and the local civil and criminal courts of Albufeira, in the Faro judicial district. We know these offices and handle the procedures for you.

## The office
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. Consultations are in person, by appointment, or online, by video call, in English, French or Portuguese. Before any work starts, you receive a clear fee proposal.$t$, $t$[{"q": "Do you have an office in Guia?", "a": "No. The office is in the centre of Albufeira, a few minutes from Guia. We also hold consultations by video call, so there is no need to travel."}, {"q": "Do you advise businesses in Guia on an ongoing basis?", "a": "Yes. As well as one-off matters, we can support a business regularly with contracts, debt recovery and employment issues, with fees agreed at the outset."}]$t$::jsonb),
  ($t$paderne$t$, 'en', $t$paderne$t$, $t$Lawyer in Paderne$t$, $t$Lawyer in Paderne, Albufeira · Land, Inheritance and Property$t$, $t$Lawyer for people who live in Paderne: land and rural plots, inheritance and division of estates, legalising houses, family and employment. Office in Albufeira.$t$, $t$Lawyers · Paderne, Albufeira$t$, $t$A lawyer for people who live in Paderne$t$, $t$We advise people who live in Paderne from our law office in the centre of Albufeira. In this rural parish, with family land, old houses and inheritances passed down through generations, many matters concern property and inheritance. We see clients in person or by video call, in English, French or Portuguese.$t$, $t$## How we can help
- **Land and rural plots**: buying and selling, registration, boundaries, paths and rights of way. See [buying rural land](/en/guides/buying-rural-land-portugal).
- **Inheritance and division of estates**: declaration of heirs, dividing family land and houses, heirs who cannot agree. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Legalising houses and outbuildings**: old buildings, unlicensed extensions and the habitation licence. See [Real Estate Law](/en/services/real-estate-law).
- **Family**: divorce, parental responsibilities and child maintenance.
- **Employment**: contracts and dismissals. See [Employment Law](/en/services/employment-law).

## Common situations in Paderne
- **Estates left undivided for years**: land or houses still in the name of grandparents or parents who have died. Before selling or building, you need the [declaration of heirs](/en/guides/declaration-of-heirs-portugal) and the [division of the estate](/en/guides/dividing-an-inheritance-in-portugal).
- **Land with outdated registration**: areas, boundaries or owners that do not match between the land registry, the tax records and reality.
- **Old houses and unlicensed outbuildings**: these can block a sale or a mortgage and require legalisation (see [what to check before buying](/en/guides/property-checks-before-buying)).
- **Building on rural land**: not all land can be built on. Before buying, check with the Town Council what the municipal master plan allows on that site.
- **Selling the family house**: when there are several heirs, all must agree (see [selling an inherited house](/en/guides/selling-an-inherited-house-in-portugal)).

## Where matters are dealt with
Paderne is part of the municipality of Albufeira, so its matters are handled at Albufeira’s public offices: the Tax Office, the registry offices, the Town Council (licences and short-term rentals) and the local civil and criminal courts of Albufeira, in the Faro judicial district. We know these offices and handle the procedures for you.

## The office
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. Consultations are in person, by appointment, or online, by video call, in English, French or Portuguese. Before any work starts, you receive a clear fee proposal.$t$, $t$[{"q": "Do you have an office in Paderne?", "a": "No. The office is in the centre of Albufeira. If you prefer not to travel, the first consultation can be by video call."}, {"q": "I inherited land in Paderne that is still in my grandparents’ name. Where do I start?", "a": "With the declaration of heirs for each person who died and a check of the land registry and the tax records. Then the estate is divided or, if everyone agrees, the land is sold. We review the documents and suggest the simplest route."}]$t$::jsonb),
  ($t$ferreiras$t$, 'en', $t$ferreiras$t$, $t$Lawyer in Ferreiras$t$, $t$Lawyer in Ferreiras, Albufeira · Homes, Families and Work$t$, $t$Lawyer for people who live in Ferreiras: buying a home, mortgages, construction defects, condominiums, divorce and employment. Office in Albufeira.$t$, $t$Lawyers · Ferreiras, Albufeira$t$, $t$A lawyer for people who live in Ferreiras$t$, $t$We advise people who live in Ferreiras from our law office in the centre of Albufeira. This parish has grown a great deal in recent years, with many families, recent housing and the Albufeira-Ferreiras railway station. The most common matters are buying a home, the condominium, family and employment. We see clients in person or by video call, in English, French or Portuguese.$t$, $t$## How we can help
- **Buying a home**: property checks, promissory contract, mortgage and deed. See [buying a house in Portugal: step by step](/en/guides/buying-a-house-in-portugal).
- **New homes and condominiums**: construction defects, warranties, common parts and condominium debts. See [Real Estate Law](/en/services/real-estate-law).
- **Family**: divorce, parental responsibilities, child maintenance and unmarried partnerships. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Employment**: contracts, overtime, holidays and dismissals. See [Employment Law](/en/services/employment-law).
- **Leases**: contracts, rent arrears and ending the lease.

## Common situations in Ferreiras
- **A first home**: buyers aged 35 or under may be exempt from IMT and stamp duty when buying their own permanent home (see [IMT exemption for young buyers](/en/guides/imt-exemption-young-buyers-portugal)).
- **Defects in recent homes**: leaks, cracks or problems in the common parts. There are deadlines to report defects and demand repair (see [new-build home with defects](/en/guides/defects-in-new-build-property-portugal)).
- **New condominiums**: the first meeting, rules, fees and works (see [condominium problems](/en/guides/condominium-problems-portugal)).
- **A couple separating with a shared home and mortgage**: who keeps the home, what happens to the mortgage and how parental responsibilities are arranged.

## Where matters are dealt with
Ferreiras is part of the municipality of Albufeira, so its matters are handled at Albufeira’s public offices: the Tax Office, the registry offices, the Town Council (licences and short-term rentals) and the local civil and criminal courts of Albufeira, in the Faro judicial district. We know these offices and handle the procedures for you.

## The office
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. Consultations are in person, by appointment, or online, by video call, in English, French or Portuguese. Before any work starts, you receive a clear fee proposal.$t$, $t$[{"q": "Do you have an office in Ferreiras?", "a": "No. The office is in the centre of Albufeira, a few minutes from Ferreiras. We also hold consultations by video call."}, {"q": "I bought a new home in Ferreiras and it has defects. What should I do?", "a": "Record the defects with photos and report them in writing to the seller or builder within the legal deadlines. If they are not repaired, we can demand the repair or other remedies provided by law."}]$t$::jsonb),
  ($t$silves$t$, 'en', $t$silves$t$, $t$Lawyer in Silves$t$, $t$Lawyer in Silves · Armação de Pêra, Algoz and Messines$t$, $t$Lawyer for people who live in the municipality of Silves: Armação de Pêra, Algoz, Tunes and Messines. Land and orchards, inheritance, property, family.$t$, $t$Lawyers · Silves, Algarve$t$, $t$A lawyer for people who live in the municipality of Silves$t$, $t$We advise clients in the municipality of Silves from our law office in Albufeira, which borders it. Between the citrus orchards and rural estates inland and the tourist area of Armação de Pêra, the most common matters are land, inheritance and property. We work in English, French and Portuguese, in person or by video call.$t$, $t$## How we can help
- **Rural land and farms**: buying and selling land and orchards, agricultural leases, boundaries, paths and rights of way. See [buying rural land](/en/guides/buying-rural-land-portugal).
- **Inheritance and division of estates**: family properties in the name of several generations, heirs who live far away or cannot agree. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Property in Armação de Pêra and Pêra**: apartments, villas and short-term rentals. See [Real Estate Law](/en/services/real-estate-law).
- **Family**: divorce, parental responsibilities and child maintenance.
- **Employment**: contracts, seasonal work in farming and tourism, dismissals. See [Employment Law](/en/services/employment-law).

## Common situations in the municipality of Silves
- **Family land not yet divided**: before selling or dividing it, you need the [declaration of heirs](/en/guides/declaration-of-heirs-portugal) and the [division of the estate](/en/guides/dividing-an-inheritance-in-portugal).
- **Buying land to build on**: not all rural plots can be built on; check the municipal master plan before the promissory contract.
- **Country houses with unlicensed outbuildings or extensions**, which can hold up a sale or a mortgage (see [what to check before buying](/en/guides/property-checks-before-buying)).
- **Short-term rentals in Armação de Pêra** (see [short-term rentals](/en/guides/short-term-rental-albufeira)).

## Courts and public offices
Silves has a court of general jurisdiction of the Faro judicial district. Family and children’s cases for people living in the municipality are heard in Portimão, the same court that serves Albufeira and that we know well.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$t$, $t$[{"q": "Do you have an office in Silves?", "a": "No. The office is in Albufeira, the neighbouring municipality. The first consultation can be in person in Albufeira or by video call."}, {"q": "I inherited farmland with my siblings. Can we divide it?", "a": "It depends on the area and on the rules on splitting rural plots. Often the solution is for one heir to keep the land and compensate the others, or to sell. We review the case before the division."}]$t$::jsonb),
  ($t$portimao$t$, 'en', $t$portimao$t$, $t$Lawyer in Portimão$t$, $t$Lawyer in Portimão · Alvor and Praia da Rocha$t$, $t$Lawyer for people who live in Portimão, Alvor or Praia da Rocha: employment, family, disputes, property and criminal law. We handle cases at the Portimão courts.$t$, $t$Lawyers · Portimão, Algarve$t$, $t$A lawyer for people who live in Portimão$t$, $t$We advise clients in Portimão, Alvor, Praia da Rocha and Mexilhoeira Grande from our law office in Albufeira. Portimão hosts several specialised courts of the Faro judicial district, including the employment and family courts, which also hear cases for people living in Albufeira. We know these courts well. We work in English, French and Portuguese, in person or by video call.$t$, $t$## How we can help
- **Employment**: hotels, restaurants and shops, seasonal contracts, overtime, dismissals and accidents at work. See [Employment Law](/en/services/employment-law).
- **Family**: divorce, parental responsibilities, child maintenance and non-compliance. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Disputes**: civil claims, debt recovery, contractual liability and appeals. See [Litigation and Arbitration](/en/services/litigation-and-arbitration).
- **Criminal**: defending suspects and representing victims. See [Criminal Law](/en/services/criminal-law).
- **Property and leases**: buying apartments, leases and condominiums. See [Real Estate Law](/en/services/real-estate-law).

## Common situations in Portimão
- **The end of the high season**: fixed-term contracts ending, unpaid hours and untaken holidays.
- **Separations with young children**: arranging parental responsibilities and child maintenance.
- **Landlords and tenants**: rent arrears and ending the lease (see [tenant not paying rent](/en/guides/tenant-not-paying-rent-portugal)).
- **Condominiums in Praia da Rocha buildings**: works, unpaid fees and short-term rentals (see [condominium problems](/en/guides/condominium-problems-portugal)).

## Courts and public offices
Portimão has central civil and criminal courts, a criminal investigation court, an employment court and a family and children’s court of the Faro judicial district, as well as local courts. The Portimão family and children’s court also serves Albufeira, Lagoa, Silves and Lagos.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$t$, $t$[{"q": "Do you have an office in Portimão?", "a": "No. The office is in Albufeira. We handle cases at the Portimão courts, and the first consultation can be in person in Albufeira or by video call."}, {"q": "I was dismissed at the end of the season. Can I still make a claim?", "a": "It depends on the type of contract and the deadlines, which are short for dismissals. Speak to a lawyer as soon as possible, with your contract and payslips."}]$t$::jsonb),
  ($t$faro$t$, 'en', $t$faro$t$, $t$Lawyer in Faro$t$, $t$Lawyer in Faro, Algarve · English-speaking$t$, $t$Lawyer for people who live in Faro: leases, disputes, family, employment, criminal law and property. We handle cases at the courts of the Faro judicial district.$t$, $t$Lawyers · Faro, Algarve$t$, $t$A lawyer for people who live in Faro$t$, $t$We advise clients in Faro from our law office in Albufeira. Faro is the seat of the judicial district, with central and specialised courts, and is home to the regional public offices. Leases, family, employment, civil disputes and criminal cases are the most common matters. We work in English, French and Portuguese, in person or by video call.$t$, $t$## How we can help
- **Leases**: contracts with students and families, rent arrears, evictions and repairs. See [lease agreements](/en/guides/lease-agreement-portugal).
- **Civil disputes**: debt recovery, contractual liability and higher-value claims in the central courts. See [Litigation and Arbitration](/en/services/litigation-and-arbitration).
- **Family**: divorce, parental responsibilities and child maintenance. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Employment**: contracts, dismissals and employment claims. See [Employment Law](/en/services/employment-law).
- **Criminal**: defending suspects and representing victims. See [Criminal Law](/en/services/criminal-law).
- **Property**: buying a home, mortgages and the deed. See [buying a house in Portugal: step by step](/en/guides/buying-a-house-in-portugal).

## Common situations in Faro
- **Landlords letting to students** and tenants with problems under their lease (see [tenant not paying rent](/en/guides/tenant-not-paying-rent-portugal)).
- **Young people buying a first home**, with a possible IMT exemption (see [IMT exemption for young buyers](/en/guides/imt-exemption-young-buyers-portugal)).
- **Inherited houses in the historic centre** that need works or that the heirs want to sell (see [selling an inherited house](/en/guides/selling-an-inherited-house-in-portugal)).
- **Criminal cases**: being made a formal suspect (arguido), the first questioning and the trial.

## Courts and public offices
Faro is the seat of the Faro judicial district, with central civil and criminal courts, family and children’s courts, employment courts and local courts, as well as the regional offices of the Tax Authority and Social Security.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$t$, $t$[{"q": "Do you have an office in Faro?", "a": "No. The office is in Albufeira. We handle cases at the Faro courts, and the first consultation can be in person in Albufeira or by video call."}, {"q": "I have been made a formal suspect (arguido). What should I do?", "a": "Do not make any statement before speaking to a lawyer. You have the right to be assisted by a lawyer and not to answer questions about the facts."}]$t$::jsonb),
  ($t$olhao$t$, 'en', $t$olhao$t$, $t$Lawyer in Olhão$t$, $t$Lawyer in Olhão · Fuseta, Moncarapacho and Quelfes$t$, $t$Lawyer for people who live in the municipality of Olhão: old houses and renovation, inheritance, leases, short-term rentals, family and employment.$t$, $t$Lawyers · Olhão, Algarve$t$, $t$A lawyer for people who live in the municipality of Olhão$t$, $t$We advise clients across the municipality of Olhão, from the town to Fuseta, Moncarapacho and Quelfes, from our law office in Albufeira. The historic centre, with many old houses waiting to be restored, attracts buyers and investors, and inherited family homes are a frequent matter. We work in English, French and Portuguese, in person or by video call.$t$, $t$## How we can help
- **Old houses and renovation**: buying property in the historic centre, building and habitation licences. See [Real Estate Law](/en/services/real-estate-law).
- **Inheritance and division of estates**: family homes with several heirs, declaration of heirs and division. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Leases and short-term rentals**: contracts, rent arrears and short-term rental registration.
- **Family**: divorce, parental responsibilities and child maintenance.
- **Employment**: contracts, dismissals and employment claims. See [Employment Law](/en/services/employment-law).

## Common situations in the municipality of Olhão
- **Buying an old house to restore**: check the registration, the tax records and what the Town Council allows in terms of works before the promissory contract (see [what to check before buying](/en/guides/property-checks-before-buying)).
- **Family homes not yet divided**: without the [declaration of heirs](/en/guides/declaration-of-heirs-portugal) and the division of the estate, you cannot safely sell or carry out works.
- **Heirs who disagree** about selling or keeping the house (see [heirs who disagree](/en/guides/heirs-disagree-inventory-proceedings-portugal)).
- **Short-term rentals in the historic centre**: check the registration and municipal rules (see [short-term rentals](/en/guides/short-term-rental-albufeira)).

## Courts and public offices
Olhão has a court of general jurisdiction of the Faro judicial district, as well as a Tax Office and registry offices. Family, employment and higher-value cases are heard by the district’s specialised and central courts.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$t$, $t$[{"q": "Do you have an office in Olhão?", "a": "No. The office is in Albufeira. The first consultation can be in person in Albufeira or by video call."}, {"q": "I want to buy an old house in Olhão to restore. Where do I start?", "a": "With a check of the registration, the tax records and the planning status of the property, and by confirming with the Town Council what works are possible. Only then sign the promissory contract, ideally conditional on those checks."}]$t$::jsonb),
  ($t$imt-jovem$t$, 'fr', $t$imt-jeunes-exoneration-au-portugal$t$, $t$Exonération d’IMT jusqu’à 35 ans$t$, $t$Exonération d’IMT pour les jeunes au Portugal (2026)$t$, $t$Exonération d’IMT et de droit de timbre pour les acheteurs de 35 ans ou moins qui achètent leur première résidence principale au Portugal : plafonds 2026 et démarches.$t$, $t$Guide · Droit immobilier$t$, $t$Exonération d’IMT pour les jeunes en 2026 : conditions et démarches$t$, $t$Les acheteurs de 35 ans ou moins qui achètent leur première résidence principale au Portugal peuvent être exonérés des droits de mutation (IMT) et du droit de timbre sur l’achat. En 2026, l’exonération est totale jusqu’à 330 539 € sur le continent ; au-delà, et jusqu’à un plafond, elle est partielle. L’exonération se demande dans la déclaration d’IMT, avant l’acte de vente.$t$, $t$## Qui peut en bénéficier
- Les acheteurs âgés de 35 ans ou moins à la date de l’achat.
- Qui ne sont pas considérés comme personne à charge pour l’impôt sur le revenu (IRS) l’année de l’achat.
- Qui n’ont jamais été propriétaires d’un logement.
- Qui achètent le bien pour en faire leur résidence principale.

## Plafonds en 2026
- Exonération totale jusqu’à 330 539 € (continent).
- Exonération partielle entre ce montant et environ 660 982 € : l’impôt n’est dû que sur la partie qui dépasse le plafond.
- Au-delà, pas d’exonération.
- Les plafonds sont différents dans les régions autonomes (Açores et Madère).

## Conditions après l’achat
Le logement doit devenir votre adresse fiscale dans le délai prévu par la loi et rester votre résidence principale pendant la durée exigée. À défaut, l’avantage est perdu et l’impôt devient exigible.

## Comment le demander
L’exonération se demande dans la déclaration d’IMT (Modelo 1), sur le portail des impôts (Portal das Finanças) ou au guichet où l’acte est signé, avant l’acte. Si deux personnes achètent ensemble et qu’une seule remplit les conditions, l’exonération s’applique à la quote-part de cette personne.

## À qui elle s’adresse
L’exonération vise ceux qui vivront dans le logement en tant que résidents fiscaux au Portugal. Une résidence secondaire ou un achat par un non-résident n’y ouvre pas droit.

## Quand consulter une avocate
En cas d’achat à deux, de prix proche des plafonds ou si un logement a déjà été à votre nom (par exemple par succession), la réponse n’est pas toujours évidente. Mieux vaut vérifier avant le compromis. Voir aussi [les frais d’achat immobilier](/fr/guides/frais-d-achat-immobilier-portugal).$t$, $t$[{"q": "L’exonération couvre-t-elle le droit de timbre du crédit immobilier ?", "a": "Non. Elle couvre le droit de timbre sur l’achat du bien, mais pas celui dû sur le crédit immobilier."}, {"q": "J’ai hérité d’une part de maison. Puis-je encore bénéficier de l’exonération ?", "a": "Cela dépend de la situation concrète, notamment de la nature et de l’importance de la part héritée. C’est un cas où il convient d’analyser les documents avant d’avancer."}]$t$::jsonb),
  ($t$escritura-ou-documento-particular-autenticado$t$, 'fr', $t$acte-notarie-ou-acte-sous-seing-prive-authentifie$t$, $t$Acte notarié ou acte authentifié$t$, $t$Acte notarié ou acte sous seing privé authentifié au Portugal$t$, $t$Au Portugal, un achat se signe par acte notarié, au guichet Casa Pronta ou par acte sous seing privé authentifié par un avocat. Différences, coûts et précautions.$t$, $t$Guide · Droit immobilier$t$, $t$Acte notarié ou acte sous seing privé authentifié ?$t$, $t$Au Portugal, la vente d’un logement peut être formalisée par acte authentique (escritura, chez le notaire), au guichet Casa Pronta ou par acte sous seing privé authentifié (documento particular autenticado), qui peut être établi par des avocats, des solicitadores, des notaires et les bureaux du registre. Les trois ont le même effet juridique : ils transfèrent la propriété. Ce qui change, c’est le lieu, le prix et la façon de traiter l’inscription au registre.$t$, $t$## L’acte notarié
Il est établi par un notaire, qui lit l’acte aux parties et confirme leur identité et leur volonté. Le prix est libre et l’inscription au registre est faite à part ou par le notaire lui-même.

## Casa Pronta
Guichet des bureaux du registre où, en un seul rendez-vous, on signe l’achat, on paie les impôts et on inscrit le bien. Le prix est fixe (environ 375 € sans crédit et environ 700 € avec crédit).

## L’acte sous seing privé authentifié
Les parties signent le contrat et un avocat (ou un solicitador, un notaire ou un bureau du registre) authentifie l’acte, en confirmant l’identité et la volonté des parties. L’acte est déposé par voie électronique et l’inscription est demandée en ligne. C’est une formule fréquente quand l’avocat a suivi tout le dossier.

## Laquelle choisir
- Avec un crédit immobilier, la banque indique souvent où elle préfère que l’acte ait lieu.
- Si l’avocat a mené les vérifications et le compromis, l’acte sous seing privé authentifié permet de tout regrouper chez le même professionnel.
- L’essentiel n’est pas la forme, mais que les vérifications du bien et les impôts soient réglés avant l’acte.

Voir le coût de chaque option dans [les frais d’achat immobilier](/fr/guides/frais-d-achat-immobilier-portugal).$t$, $t$[{"q": "L’acte sous seing privé authentifié est-il aussi sûr que l’acte notarié ?", "a": "Oui. Il a la même valeur pour le transfert de propriété et pour l’inscription au registre, à condition de respecter les formalités, dont le dépôt électronique de l’acte."}, {"q": "L’avocate peut-elle faire l’inscription du bien au registre ?", "a": "Oui. Les avocats peuvent demander l’inscription au registre foncier en ligne, ce qui permet de traiter l’achat et l’inscription dans un même dossier."}]$t$::jsonb),
  ($t$comprar-casa-com-hipoteca-ou-penhora$t$, 'fr', $t$acheter-un-bien-hypotheque-ou-saisi-au-portugal$t$, $t$Bien hypothéqué ou saisi$t$, $t$Acheter un bien hypothéqué ou saisi au Portugal$t$, $t$Au Portugal, un bien hypothéqué peut être vendu si l’hypothèque est levée lors de l’acte. Une saisie (penhora) demande plus de prudence. Le fonctionnement.$t$, $t$Guide · Droit immobilier$t$, $t$Acheter un bien hypothéqué ou saisi : est-ce possible ?$t$, $t$Oui. Il est très courant d’acheter un logement encore grevé de l’hypothèque du crédit du vendeur : la dette est remboursée avec le prix de vente et l’hypothèque est levée lors de l’acte lui-même. Une saisie (penhora) est différente et plus délicate : elle doit être levée avant ou au moment de l’achat, avec l’accord du créancier ou du tribunal, faute de quoi l’acheteur risque d’hériter du problème.$t$, $t$## Bien hypothéqué
1. Le vendeur demande à sa banque le montant dû à la date prévue de l’acte.
2. Lors de l’acte, une partie du prix est versée à la banque du vendeur, qui délivre la mainlevée (distrate) autorisant la radiation de l’hypothèque.
3. La radiation est inscrite au registre en même temps que l’achat.

Le compromis doit prévoir cette procédure et garantir que le bien est livré libre de toute charge.

## Bien saisi
La saisie résulte d’une dette du propriétaire (envers le fisc, la Sécurité sociale, une banque ou un autre créancier) dans une procédure d’exécution. Pour acheter en sécurité, il faut :
- Savoir à qui et combien il est dû, et dans quelle procédure.
- Obtenir l’accord du créancier et de l’agent d’exécution pour le paiement et la levée de la saisie.
- S’assurer que la radiation est inscrite au registre.

## Autres charges à vérifier
L’usufruit, les droits d’habitation, les servitudes, les baux et les actions en justice inscrites affectent aussi ce que vous achetez. Ils figurent sur le [certificat du registre foncier](/fr/guides/verifications-avant-achat-immobilier).

## Quand consulter une avocate
Chaque fois que le certificat fait apparaître une saisie, une action en justice ou une charge que vous ne comprenez pas. Ces situations se règlent, mais ne doivent pas avancer sans accompagnement.$t$, $t$[{"q": "Puis-je verser les arrhes si le bien est hypothéqué ?", "a": "Oui, à condition que le compromis prévoie la levée de l’hypothèque lors de l’acte et ce qui se passe si elle n’est pas possible. En cas de saisie, la prudence s’impose avant de verser quoi que ce soit."}, {"q": "Qui paie la levée de l’hypothèque ?", "a": "En règle générale, le vendeur, car la dette est la sienne. Le compromis doit le prévoir expressément."}]$t$::jsonb),
  ($t$desistencia-do-negocio-sinal$t$, 'fr', $t$desistement-achat-immobilier-arrhes-au-portugal$t$, $t$Désistement : que deviennent les arrhes$t$, $t$Renoncer à un achat immobilier au Portugal : les arrhes$t$, $t$Si l’acheteur renonce, il perd les arrhes ; si le vendeur renonce, il les rembourse au double. Les exceptions et l’exécution forcée de la vente.$t$, $t$Guide · Droit immobilier$t$, $t$Renoncer à la vente : que deviennent les arrhes ?$t$, $t$Si l’acheteur renonce sans motif prévu au contrat, il perd les arrhes (sinal) versées. Si c’est le vendeur qui renonce, il doit rembourser le double des arrhes. Autrement, la partie qui a respecté ses engagements peut, dans certains cas, demander au tribunal de prononcer la vente même contre la volonté de l’autre (exécution spécifique). Le contenu du compromis peut modifier ces règles.$t$, $t$## La règle des arrhes
- **L’acheteur renonce :** le vendeur peut garder les arrhes.
- **Le vendeur renonce :** l’acheteur peut exiger le double des arrhes.
- Si le bien a été remis avant l’acte, les règles peuvent être différentes.

## Quand le désistement est justifié
Le compromis peut prévoir des conditions, par exemple l’obtention du crédit immobilier. Si le crédit est refusé et que le contrat l’a prévu, l’acheteur peut renoncer et récupérer les arrhes. Le désistement est aussi fondé quand le vendeur ne peut pas livrer le bien dans les conditions promises (par exemple avec une saisie non levée).

## Exécution spécifique
Au lieu de garder les arrhes ou d’en exiger le double, la partie qui a respecté ses engagements peut demander au tribunal de se substituer à celle qui renonce et de prononcer la vente. C’est possible dans la plupart des promesses d’achat de logement, même si le contrat dit le contraire, lorsque l’acheteur a déjà versé des arrhes et que le bien peut encore être vendu.

## Que faire
1. Rassemblez le compromis, les preuves de paiement et les échanges.
2. Envoyez une mise en demeure écrite fixant un délai pour s’exécuter.
3. Sans réponse, choisissez avec une avocate entre réclamer les arrhes (ou leur double) et demander l’exécution spécifique.

Voir aussi [le compromis de vente (CPCV)](/fr/guides/cpcv-compromis-de-vente).$t$, $t$[{"q": "Le vendeur a reçu une meilleure offre. Peut-il renoncer ?", "a": "Il peut refuser de vendre, mais doit rembourser le double des arrhes, et l’acheteur peut, à la place, demander l’exécution spécifique du contrat."}, {"q": "Y a-t-il un délai pour réagir ?", "a": "Oui, il existe des délais légaux pour faire valoir vos droits. Ne laissez pas passer des mois sans prendre position par écrit."}]$t$::jsonb),
  ($t$advogado-ou-solicitador-compra-de-casa$t$, 'fr', $t$avocat-ou-solicitador-achat-immobilier-au-portugal$t$, $t$Avocat ou solicitador ?$t$, $t$Avocat ou solicitador pour un achat immobilier au Portugal$t$, $t$Au Portugal, avocats et solicitadores traitent documents, authentifications et inscriptions. La différence : le conseil juridique et la représentation en justice.$t$, $t$Guide · Droit immobilier$t$, $t$Avocat ou solicitador : qui fait quoi lors d’un achat immobilier$t$, $t$Au Portugal, les avocats (advogados) et les solicitadores, une profession juridique distincte, peuvent tous deux traiter les documents, authentifier les contrats et demander les inscriptions au registre. La principale différence tient au conseil juridique plus large et à la représentation en justice : en cas de litige (avec le vendeur, le constructeur ou la banque), seul l’avocat peut vous accompagner à toutes les étapes.$t$, $t$## Ce que tous deux peuvent faire
- Obtenir certificats et documents.
- Authentifier l’[acte sous seing privé de vente](/fr/guides/acte-notarie-ou-acte-sous-seing-prive-authentifie).
- Demander l’inscription au registre foncier.
- Traiter les procurations et les démarches auprès du fisc.

## Ce qui distingue l’avocat
- Le conseil juridique dans tous les domaines que l’achat peut toucher : famille (régime matrimonial), successions, sociétés, fiscalité, baux.
- La négociation et la rédaction de contrats avec des clauses de protection.
- La représentation en justice, à tous les degrés, si l’affaire tourne mal.
- La soumission au statut de l’Ordre des avocats et au secret professionnel.

## Comment choisir
Pour un achat simple, avec des documents en ordre, la différence peut être faible. Avec un crédit, des travaux, une succession, des acheteurs étrangers ou un risque de conflit, l’accompagnement par un avocat dès le départ apporte plus de sécurité, car celui qui a vérifié l’affaire est celui qui la défend si nécessaire.

Voir aussi [faut-il un avocat pour acheter au Portugal ?](/fr/guides/faut-il-un-avocat-pour-acheter-au-portugal)$t$, $t$[{"q": "Un solicitador peut-il me représenter en justice ?", "a": "Les solicitadores n’interviennent que de façon limitée dans les procédures judiciaires. Dans un litige avec le vendeur ou le constructeur, la représentation est assurée par un avocat."}]$t$::jsonb),
  ($t$quanto-custa-advogado-compra-de-casa$t$, 'fr', $t$honoraires-avocat-achat-immobilier-au-portugal$t$, $t$Combien coûte un avocat$t$, $t$Combien coûte un avocat pour acheter un bien au Portugal$t$, $t$Comment sont fixés les honoraires d’avocat pour un achat immobilier au Portugal, ce qui est habituellement inclus et ce qu’il faut demander avant de s’engager.$t$, $t$Guide · Droit immobilier$t$, $t$Combien coûte un avocat pour acheter un bien ?$t$, $t$Cela dépend du travail que l’opération exige : un achat simple, avec des documents en ordre, n’est pas un achat avec crédit, des travaux à régulariser, une succession ou un acheteur qui vit à l’étranger. L’essentiel est de recevoir, avant de commencer, une proposition d’honoraires écrite qui précise ce qui est inclus.$t$, $t$## Comment se fixent les honoraires
- **Forfait pour l’opération** : la formule la plus courante pour un achat immobilier. Elle donne de la visibilité.
- **À l’heure** : utilisée quand le travail est difficile à prévoir, par exemple en cas de longues négociations.
- Les frais comme les certificats, les inscriptions et les émoluments sont en général payés à part.

## Ce qui doit être inclus
- La vérification du registre, des charges, du permis et de la situation fiscale du bien.
- La relecture ou la rédaction du compromis.
- L’accompagnement jusqu’à l’acte ou l’authentification et l’inscription au registre.
- La procuration et la représentation, si nécessaire.

## Que demander avant de s’engager
1. Qu’est-ce qui est inclus, et qu’est-ce qui ne l’est pas ?
2. Les frais sont-ils facturés à part ?
3. Qui suit le dossier et comment le joindre ?
4. Combien de temps jusqu’à l’acte ?

## Notre façon de travailler
Nous commençons par une consultation pour comprendre l’opération. Nous présentons ensuite une proposition d’honoraires claire, avant tout travail, avec un contact direct avec l’avocate responsable. Nous travaillons en français, en anglais et en portugais. Voir le domaine [Droit immobilier](/fr/services/droit-immobilier).$t$, $t$[{"q": "La première consultation est-elle payante ?", "a": "Oui. Le montant est indiqué lors de la prise de rendez-vous et dépend du format (au cabinet ou en ligne). Lors de la consultation, vous connaîtrez les étapes suivantes et une estimation des coûts."}]$t$::jsonb),
  ($t$inquilino-nao-paga-renda$t$, 'fr', $t$locataire-ne-paie-pas-le-loyer-au-portugal$t$, $t$Locataire qui ne paie pas$t$, $t$Locataire qui ne paie pas le loyer au Portugal : que faire$t$, $t$Ce que peut faire un bailleur au Portugal quand le locataire ne paie plus le loyer : délais, résiliation du bail et procédure spéciale d’expulsion.$t$, $t$Guide · Droit immobilier$t$, $t$Locataire qui ne paie pas le loyer : ce que peut faire le bailleur$t$, $t$Quand le locataire ne paie plus, le bailleur peut réclamer les loyers impayés et, si le défaut de paiement dure la période prévue par la loi (en règle générale, trois mois), résilier le bail. Si le locataire ne part pas, il faut passer par la procédure spéciale d’expulsion ou par une action en expulsion. Le bailleur ne peut jamais changer la serrure, couper l’électricité ou l’eau, ni retirer les biens du locataire de sa propre initiative.$t$, $t$## Premières démarches
1. Vérifiez les montants dus et rassemblez le bail, les quittances et les échanges.
2. Envoyez une mise en demeure écrite avec un délai pour payer.
3. Voyez si un accord de paiement ou de départ est possible.

## Résiliation du bail
Si le retard dure le temps prévu par la loi, le bailleur peut résilier le bail par une notification au locataire, faite dans la forme exigée (par exemple, une notification judiciaire ou une remise en main propre par un avocat ou un agent d’exécution). Dans certains cas, le locataire peut mettre fin au retard en payant les loyers impayés et l’indemnité légale dans le délai.

## Procédure spéciale d’expulsion
Une fois le bail résilié et si le locataire est toujours dans le logement, le bailleur peut recourir à la procédure spéciale d’expulsion auprès du Guichet du locataire et du bailleur (Balcão do Arrendatário e do Senhorio), à condition que le bail ait été déclaré au fisc et le droit de timbre payé. Dans les cas plus complexes, on engage une action en expulsion devant le tribunal.

## Ce qu’il ne faut pas faire
Changer les serrures, couper les services ou retirer les biens du locataire est illégal et peut engager la responsabilité du bailleur.

## Prévenir
Un [bail d’habitation](/fr/guides/bail-d-habitation-au-portugal) bien rédigé, avec des garanties adaptées et déclaré au fisc, facilite beaucoup la réaction en cas d’impayé.$t$, $t$[{"q": "Combien de temps dure une expulsion ?", "a": "Cela dépend de la voie choisie, de l’opposition du locataire et de la charge des services. La procédure spéciale d’expulsion est, en règle générale, plus rapide qu’une action en justice."}, {"q": "Je suis locataire et j’ai reçu une résiliation. Que faire ?", "a": "Lisez attentivement les délais et faites-vous conseiller immédiatement. Dans certains cas, il est possible de mettre fin au retard ou de contester."}]$t$::jsonb),
  ($t$casa-nova-com-defeitos$t$, 'fr', $t$vices-maison-neuve-au-portugal$t$, $t$Maison neuve avec des vices$t$, $t$Vices d’une maison neuve au Portugal : garantie et réclamation$t$, $t$Vous avez acheté un logement neuf avec des vices au Portugal ? Délais de garantie (5 ans, 10 pour la structure), comment les dénoncer et ce que vous pouvez exiger.$t$, $t$Guide · Droit immobilier$t$, $t$Maison neuve avec des vices : délais et réclamation$t$, $t$Au Portugal, celui qui achète un logement à un vendeur professionnel (constructeur ou promoteur) bénéficie d’une garantie légale : 10 ans pour les vices des éléments de structure et 5 ans pour les autres. Dès qu’un vice est constaté, il faut le signaler par écrit au plus vite. Vous pouvez exiger la réparation, le remplacement, une réduction du prix ou, dans les cas graves, la résolution du contrat.$t$, $t$## Quels vices sont couverts
Infiltrations, fissures, problèmes de plomberie ou d’électricité, isolation, menuiseries et, de façon générale, tout ce qui rend le logement différent de ce qui était promis ou impropre à un usage normal.

## Comment réclamer
1. Constatez les vices avec des photos, des dates et, si possible, un rapport technique.
2. Écrivez au vendeur (lettre recommandée avec accusé de réception ou e-mail avec preuve de réception), en décrivant les vices et ce que vous exigez.
3. Accordez un délai raisonnable pour la réparation.
4. Sans réponse, envisagez la voie judiciaire ou l’arbitrage.

La loi fixe des délais pour dénoncer le vice après sa découverte et pour agir en justice. Ne laissez pas passer le temps.

## Logement ancien acheté à un particulier
Les règles sont différentes et plus exigeantes pour l’acheteur : la garantie dépend de ce qui a été convenu et des vices que le vendeur connaissait ou a cachés. D’où l’importance des [vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier).

## Parties communes de l’immeuble
Les vices des parties communes (toit, façade, garage) sont en général réclamés par l’administration de la copropriété (voir [problèmes de copropriété](/fr/guides/problemes-de-copropriete-au-portugal)).

## Quand consulter une avocate
Quand le constructeur ne répond pas, conteste sa responsabilité ou propose des réparations qui ne règlent rien. Les délais sont courts et une réclamation bien rédigée fait la différence. Voir aussi le domaine [Contentieux et arbitrage](/fr/services/contentieux-et-arbitrage).$t$, $t$[{"q": "La garantie passe-t-elle à l’acheteur suivant ?", "a": "En règle générale, les droits de garantie suivent le bien en cas de revente pendant la durée de la garantie. Il convient de vérifier la situation concrète."}]$t$::jsonb),
  ($t$guia$t$, 'fr', $t$guia$t$, $t$Avocate à Guia$t$, $t$Avocate à Guia, Albufeira · Entreprises, baux et immobilier$t$, $t$Avocate pour ceux qui vivent ou ont une activité à Guia, Albufeira : sociétés, baux, droit du travail, immobilier et famille. Cabinet à Albufeira, sur place ou en ligne.$t$, $t$Avocats · Guia, Albufeira$t$, $t$Une avocate pour ceux qui vivent ou travaillent à Guia$t$, $t$Nous accompagnons particuliers et entreprises de Guia depuis notre cabinet du centre d’Albufeira, à quelques minutes. Commerces et restaurants, villas et lotissements entre la route EN125 et la côte, contrats de travail et baux : nous traitons ces dossiers avec proximité, au cabinet ou par visioconférence, en français, en anglais ou en portugais.$t$, $t$## Comment nous pouvons vous aider
- **Entreprises et commerce** : création de sociétés, contrats avec fournisseurs et clients, recouvrement de créances. Voir [droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).
- **Baux commerciaux et d’habitation** : baux de boutiques et de restaurants, loyers impayés et fin du bail. Voir [le bail d’habitation](/fr/guides/bail-d-habitation-au-portugal).
- **Travail** : contrats, horaires et roulements dans le commerce et la restauration, travail saisonnier et licenciements. Voir [droit du travail](/fr/services/droit-du-travail).
- **Immobilier** : achat et vente de villas et d’appartements, vérifications et compromis. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Famille et successions** : divorce, autorité parentale, partages et testaments. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).

## Situations fréquentes à Guia
- Restaurants et commerces qui doivent revoir leurs baux, contrats de travail ou contrats d’approvisionnement.
- Salariés qui s’interrogent sur leurs horaires, roulements, congés ou la fin d’un contrat à durée déterminée.
- Achat de villas et d’appartements dans des lotissements récents, où il faut vérifier le permis d’habiter et la fiche technique (voir [vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier)).
- Vices des logements neufs et garantie du constructeur (voir [maison neuve avec des vices](/fr/guides/vices-maison-neuve-au-portugal)).

## Où se traitent les démarches
Guia fait partie de la commune d’Albufeira : les démarches se font auprès des services d’Albufeira, à savoir le centre des impôts, les bureaux du registre, la mairie (permis et location de courte durée) et les tribunaux locaux civil et pénal d’Albufeira, dans le ressort judiciaire de Faro. Nous connaissons ces services et nous occupons des démarches pour vous.

## Le cabinet
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. Les consultations ont lieu au cabinet, sur rendez-vous, ou en ligne, par visioconférence, en français, en anglais ou en portugais. Avant de commencer, vous recevez une proposition d’honoraires claire.$t$, $t$[{"q": "Avez-vous un cabinet à Guia ?", "a": "Non. Le cabinet se trouve dans le centre d’Albufeira, à quelques minutes de Guia. Nous recevons aussi par visioconférence, sans besoin de se déplacer."}, {"q": "Accompagnez-vous les entreprises de Guia dans la durée ?", "a": "Oui. Outre les dossiers ponctuels, nous pouvons suivre une entreprise de façon régulière pour ses contrats, ses recouvrements et ses questions sociales, avec des honoraires convenus à l’avance."}]$t$::jsonb),
  ($t$paderne$t$, 'fr', $t$paderne$t$, $t$Avocate à Paderne$t$, $t$Avocate à Paderne, Albufeira · Terrains, successions, immobilier$t$, $t$Avocate pour ceux qui vivent à Paderne : terrains et biens ruraux, successions et partages, régularisation de maisons, famille et travail. Cabinet à Albufeira.$t$, $t$Avocats · Paderne, Albufeira$t$, $t$Une avocate pour ceux qui vivent à Paderne$t$, $t$Nous accompagnons ceux qui vivent à Paderne depuis notre cabinet du centre d’Albufeira. Dans cette paroisse rurale, avec des terres de famille, des maisons anciennes et des successions transmises de génération en génération, beaucoup de dossiers relèvent de l’immobilier et des successions. Nous recevons au cabinet ou par visioconférence, en français, en anglais ou en portugais.$t$, $t$## Comment nous pouvons vous aider
- **Terrains et biens ruraux** : achat et vente, inscription au registre, limites, chemins et servitudes de passage. Voir [acheter un terrain rustique](/fr/guides/acheter-un-terrain-rustique-au-portugal).
- **Successions et partages** : habilitation d’héritiers, partage de terres et de maisons de famille, héritiers en désaccord. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Régularisation de maisons et d’annexes** : constructions anciennes, extensions sans permis et permis d’habiter. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Famille** : divorce, autorité parentale et pension alimentaire.
- **Travail** : contrats et licenciements. Voir [droit du travail](/fr/services/droit-du-travail).

## Situations fréquentes à Paderne
- **Successions non partagées depuis des années** : terrains ou maisons encore au nom de grands-parents ou de parents décédés. Avant de vendre ou de construire, il faut l’[habilitation d’héritiers](/fr/guides/habilitation-d-heritiers-au-portugal) et le [partage](/fr/guides/partage-de-succession-au-portugal).
- **Terrains au registre non à jour** : surfaces, limites ou propriétaires qui ne concordent pas entre le registre foncier, le cadastre fiscal et la réalité.
- **Maisons anciennes et annexes sans permis** : elles peuvent bloquer une vente ou un crédit et imposer une régularisation (voir [vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier)).
- **Construire sur un terrain rustique** : tous les terrains ne sont pas constructibles. Avant d’acheter, vérifiez auprès de la mairie ce que le plan d’urbanisme municipal autorise à cet endroit.
- **Vendre la maison de famille** : quand il y a plusieurs héritiers, tous doivent être d’accord (voir [vendre une maison héritée](/fr/guides/vendre-une-maison-heritee-au-portugal)).

## Où se traitent les démarches
Paderne fait partie de la commune d’Albufeira : les démarches se font auprès des services d’Albufeira, à savoir le centre des impôts, les bureaux du registre, la mairie (permis et location de courte durée) et les tribunaux locaux civil et pénal d’Albufeira, dans le ressort judiciaire de Faro. Nous connaissons ces services et nous occupons des démarches pour vous.

## Le cabinet
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. Les consultations ont lieu au cabinet, sur rendez-vous, ou en ligne, par visioconférence, en français, en anglais ou en portugais. Avant de commencer, vous recevez une proposition d’honoraires claire.$t$, $t$[{"q": "Avez-vous un cabinet à Paderne ?", "a": "Non. Le cabinet se trouve dans le centre d’Albufeira. Si vous préférez ne pas vous déplacer, la première consultation peut avoir lieu par visioconférence."}, {"q": "J’ai hérité d’un terrain à Paderne encore au nom de mes grands-parents. Par où commencer ?", "a": "Par l’habilitation d’héritiers de chaque personne décédée et la vérification du registre foncier et du cadastre fiscal. On procède ensuite au partage ou, en cas d’accord, à la vente. Nous analysons les documents et indiquons la voie la plus simple."}]$t$::jsonb),
  ($t$ferreiras$t$, 'fr', $t$ferreiras$t$, $t$Avocate à Ferreiras$t$, $t$Avocate à Ferreiras, Albufeira · Logement, famille et travail$t$, $t$Avocate pour ceux qui vivent à Ferreiras : achat d’un logement, crédit immobilier, vices de construction, copropriété, divorce et travail. Cabinet à Albufeira.$t$, $t$Avocats · Ferreiras, Albufeira$t$, $t$Une avocate pour ceux qui vivent à Ferreiras$t$, $t$Nous accompagnons ceux qui vivent à Ferreiras depuis notre cabinet du centre d’Albufeira. Cette paroisse s’est beaucoup développée ces dernières années, avec de nombreuses familles, des logements récents et la gare d’Albufeira-Ferreiras. Les dossiers les plus courants concernent l’achat d’un logement, la copropriété, la famille et le travail. Nous recevons au cabinet ou par visioconférence, en français, en anglais ou en portugais.$t$, $t$## Comment nous pouvons vous aider
- **Achat d’un logement** : vérification du bien, compromis, crédit immobilier et acte de vente. Voir [acheter une maison au Portugal](/fr/guides/acheter-une-maison-au-portugal).
- **Logements neufs et copropriété** : vices de construction, garanties, parties communes et charges impayées. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Famille** : divorce, autorité parentale, pension alimentaire et union de fait. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Travail** : contrats, heures supplémentaires, congés et licenciements. Voir [droit du travail](/fr/services/droit-du-travail).
- **Baux** : contrats, loyers impayés et fin du bail.

## Situations fréquentes à Ferreiras
- **Premier logement** : les acheteurs de 35 ans ou moins peuvent être exonérés d’IMT et de droit de timbre pour l’achat de leur résidence principale (voir [exonération d’IMT pour les jeunes](/fr/guides/imt-jeunes-exoneration-au-portugal)).
- **Vices dans des logements récents** : infiltrations, fissures ou problèmes dans les parties communes. Il y a des délais pour dénoncer les vices et exiger la réparation (voir [maison neuve avec des vices](/fr/guides/vices-maison-neuve-au-portugal)).
- **Nouvelles copropriétés** : première assemblée, règlement, charges et travaux (voir [problèmes de copropriété](/fr/guides/problemes-de-copropriete-au-portugal)).
- **Séparation d’un couple avec un logement et un crédit communs** : qui garde le logement, ce que devient le crédit et comment s’organise l’autorité parentale.

## Où se traitent les démarches
Ferreiras fait partie de la commune d’Albufeira : les démarches se font auprès des services d’Albufeira, à savoir le centre des impôts, les bureaux du registre, la mairie (permis et location de courte durée) et les tribunaux locaux civil et pénal d’Albufeira, dans le ressort judiciaire de Faro. Nous connaissons ces services et nous occupons des démarches pour vous.

## Le cabinet
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. Les consultations ont lieu au cabinet, sur rendez-vous, ou en ligne, par visioconférence, en français, en anglais ou en portugais. Avant de commencer, vous recevez une proposition d’honoraires claire.$t$, $t$[{"q": "Avez-vous un cabinet à Ferreiras ?", "a": "Non. Le cabinet se trouve dans le centre d’Albufeira, à quelques minutes de Ferreiras. Nous recevons aussi par visioconférence."}, {"q": "J’ai acheté un logement neuf à Ferreiras et il a des vices. Que faire ?", "a": "Constatez les vices avec des photos et signalez-les par écrit au vendeur ou au constructeur dans les délais légaux. S’ils ne sont pas réparés, nous pouvons exiger la réparation ou les autres solutions prévues par la loi."}]$t$::jsonb),
  ($t$silves$t$, 'fr', $t$silves$t$, $t$Avocate à Silves$t$, $t$Avocate à Silves · Armação de Pêra, Algoz et Messines$t$, $t$Avocate pour ceux qui vivent dans la commune de Silves : Armação de Pêra, Algoz, Tunes et Messines. Terrains et vergers, successions, immobilier, famille.$t$, $t$Avocats · Silves, Algarve$t$, $t$Une avocate pour ceux qui vivent dans la commune de Silves$t$, $t$Nous accompagnons des clients de la commune de Silves depuis notre cabinet d’Albufeira, commune limitrophe. Entre les vergers d’agrumes et les propriétés rurales de l’intérieur et la zone touristique d’Armação de Pêra, les dossiers les plus courants concernent les terrains, les successions et l’immobilier. Nous recevons en français, en anglais et en portugais, au cabinet ou par visioconférence.$t$, $t$## Comment nous pouvons vous aider
- **Biens ruraux et exploitations agricoles** : achat et vente de terrains et de vergers, bail rural, limites, chemins et servitudes. Voir [acheter un terrain rustique](/fr/guides/acheter-un-terrain-rustique-au-portugal).
- **Successions et partages** : propriétés familiales au nom de plusieurs générations, héritiers éloignés ou en désaccord. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Immobilier à Armação de Pêra et Pêra** : appartements, villas et location de courte durée. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Famille** : divorce, autorité parentale et pension alimentaire.
- **Travail** : contrats, travail saisonnier dans l’agriculture et le tourisme, licenciements. Voir [droit du travail](/fr/services/droit-du-travail).

## Situations fréquentes dans la commune de Silves
- **Terres de famille non partagées** : avant de vendre ou de diviser, il faut l’[habilitation d’héritiers](/fr/guides/habilitation-d-heritiers-au-portugal) et le [partage](/fr/guides/partage-de-succession-au-portugal).
- **Acheter un terrain pour construire** : tous les terrains rustiques ne sont pas constructibles ; vérifiez le plan d’urbanisme municipal avant le compromis.
- **Maisons de campagne avec annexes ou extensions sans permis**, qui peuvent bloquer une vente ou un crédit (voir [vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier)).
- **Location de courte durée à Armação de Pêra** (voir [location de courte durée](/fr/guides/location-courte-duree-albufeira)).

## Tribunaux et administrations
Silves dispose d’un tribunal de compétence générale du ressort judiciaire de Faro. Les affaires familiales et de mineurs des habitants de la commune sont jugées à Portimão, le même tribunal que pour Albufeira, que nous connaissons bien.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$t$, $t$[{"q": "Avez-vous un cabinet à Silves ?", "a": "Non. Le cabinet se trouve à Albufeira, la commune voisine. La première consultation peut avoir lieu au cabinet à Albufeira ou par visioconférence."}, {"q": "J’ai hérité d’un terrain agricole avec mes frères et sœurs. Pouvons-nous le diviser ?", "a": "Cela dépend de la surface et des règles sur la division des terrains rustiques. Souvent, la solution est qu’un héritier garde le terrain et indemnise les autres, ou de vendre. Nous analysons le dossier avant le partage."}]$t$::jsonb),
  ($t$portimao$t$, 'fr', $t$portimao$t$, $t$Avocate à Portimão$t$, $t$Avocate à Portimão · Alvor et Praia da Rocha$t$, $t$Avocate pour ceux qui vivent à Portimão, Alvor ou Praia da Rocha : travail, famille, litiges, immobilier et pénal. Affaires suivies aux tribunaux de Portimão.$t$, $t$Avocats · Portimão, Algarve$t$, $t$Une avocate pour ceux qui vivent à Portimão$t$, $t$Nous accompagnons des clients de Portimão, Alvor, Praia da Rocha et Mexilhoeira Grande depuis notre cabinet d’Albufeira. Portimão réunit plusieurs tribunaux spécialisés du ressort judiciaire de Faro, dont ceux du travail et de la famille, qui jugent aussi les affaires des habitants d’Albufeira. Nous connaissons bien ces tribunaux. Nous recevons en français, en anglais et en portugais, au cabinet ou par visioconférence.$t$, $t$## Comment nous pouvons vous aider
- **Travail** : hôtellerie, restauration et commerce, contrats saisonniers, heures supplémentaires, licenciements et accidents du travail. Voir [droit du travail](/fr/services/droit-du-travail).
- **Famille** : divorce, autorité parentale, pension alimentaire et non-respect des décisions. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Litiges** : actions civiles, recouvrement de créances, responsabilité contractuelle et recours. Voir [contentieux et arbitrage](/fr/services/contentieux-et-arbitrage).
- **Pénal** : défense des personnes mises en cause et représentation des victimes. Voir [droit pénal](/fr/services/droit-penal).
- **Immobilier et baux** : achat d’appartements, baux et copropriété. Voir [droit immobilier](/fr/services/droit-immobilier).

## Situations fréquentes à Portimão
- **Fin de la haute saison** : contrats à durée déterminée qui prennent fin, heures impayées et congés non pris.
- **Séparations avec des enfants mineurs** : organisation de l’autorité parentale et pension alimentaire.
- **Bailleurs et locataires** : loyers impayés et fin du bail (voir [locataire qui ne paie pas le loyer](/fr/guides/locataire-ne-paie-pas-le-loyer-au-portugal)).
- **Copropriétés des immeubles de Praia da Rocha** : travaux, charges impayées et location de courte durée (voir [problèmes de copropriété](/fr/guides/problemes-de-copropriete-au-portugal)).

## Tribunaux et administrations
Portimão accueille des tribunaux centraux civil et pénal, un tribunal d’instruction pénale, un tribunal du travail et un tribunal de la famille et des mineurs du ressort judiciaire de Faro, ainsi que des tribunaux locaux. Le tribunal de la famille et des mineurs de Portimão couvre aussi Albufeira, Lagoa, Silves et Lagos.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$t$, $t$[{"q": "Avez-vous un cabinet à Portimão ?", "a": "Non. Le cabinet se trouve à Albufeira. Nous suivons les affaires devant les tribunaux de Portimão, et la première consultation peut avoir lieu au cabinet à Albufeira ou par visioconférence."}, {"q": "J’ai été licencié à la fin de la saison. Puis-je encore réclamer ?", "a": "Cela dépend du type de contrat et des délais, qui sont courts en cas de licenciement. Consultez un avocat le plus tôt possible, avec votre contrat et vos fiches de paie."}]$t$::jsonb),
  ($t$faro$t$, 'fr', $t$faro$t$, $t$Avocate à Faro$t$, $t$Avocate à Faro, Algarve · Française parlée$t$, $t$Avocate pour ceux qui vivent à Faro : baux, litiges, famille, travail, pénal et immobilier. Nous suivons les affaires devant les tribunaux du ressort de Faro.$t$, $t$Avocats · Faro, Algarve$t$, $t$Une avocate pour ceux qui vivent à Faro$t$, $t$Nous accompagnons des clients de Faro depuis notre cabinet d’Albufeira. Faro est le siège du ressort judiciaire, avec des tribunaux centraux et spécialisés, et réunit les administrations régionales. Baux, famille, travail, litiges civils et affaires pénales sont les dossiers les plus courants. Nous recevons en français, en anglais et en portugais, au cabinet ou par visioconférence.$t$, $t$## Comment nous pouvons vous aider
- **Baux** : contrats avec des étudiants et des familles, loyers impayés, expulsions et travaux. Voir [le bail d’habitation](/fr/guides/bail-d-habitation-au-portugal).
- **Litiges civils** : recouvrements, responsabilité contractuelle et actions de valeur élevée devant les tribunaux centraux. Voir [contentieux et arbitrage](/fr/services/contentieux-et-arbitrage).
- **Famille** : divorce, autorité parentale et pension alimentaire. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Travail** : contrats, licenciements et créances salariales. Voir [droit du travail](/fr/services/droit-du-travail).
- **Pénal** : défense des personnes mises en cause et représentation des victimes. Voir [droit pénal](/fr/services/droit-penal).
- **Immobilier** : achat d’un logement, crédit immobilier et acte de vente. Voir [acheter une maison au Portugal](/fr/guides/acheter-une-maison-au-portugal).

## Situations fréquentes à Faro
- **Bailleurs qui louent à des étudiants** et locataires en difficulté avec leur bail (voir [locataire qui ne paie pas le loyer](/fr/guides/locataire-ne-paie-pas-le-loyer-au-portugal)).
- **Jeunes qui achètent un premier logement**, avec une possible exonération d’IMT (voir [exonération d’IMT pour les jeunes](/fr/guides/imt-jeunes-exoneration-au-portugal)).
- **Maisons héritées dans le centre historique** qui demandent des travaux ou que les héritiers veulent vendre (voir [vendre une maison héritée](/fr/guides/vendre-une-maison-heritee-au-portugal)).
- **Affaires pénales** : mise en cause comme arguido, premier interrogatoire et procès.

## Tribunaux et administrations
Faro est le siège du ressort judiciaire de Faro, avec des tribunaux centraux civil et pénal, des tribunaux de la famille et des mineurs, du travail et des tribunaux locaux, ainsi que les services régionaux du fisc et de la Sécurité sociale.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$t$, $t$[{"q": "Avez-vous un cabinet à Faro ?", "a": "Non. Le cabinet se trouve à Albufeira. Nous suivons les affaires devant les tribunaux de Faro, et la première consultation peut avoir lieu au cabinet à Albufeira ou par visioconférence."}, {"q": "J’ai été mis en cause comme arguido. Que faire ?", "a": "Ne faites aucune déclaration avant d’avoir parlé à un avocat. Vous avez le droit d’être assisté par un avocat et de ne pas répondre aux questions sur les faits."}]$t$::jsonb),
  ($t$olhao$t$, 'fr', $t$olhao$t$, $t$Avocate à Olhão$t$, $t$Avocate à Olhão · Fuseta, Moncarapacho et Quelfes$t$, $t$Avocate pour ceux qui vivent dans la commune d’Olhão : maisons anciennes et rénovation, successions, baux, location de courte durée, famille et travail.$t$, $t$Avocats · Olhão, Algarve$t$, $t$Une avocate pour ceux qui vivent dans la commune d’Olhão$t$, $t$Nous accompagnons des clients de toute la commune d’Olhão, de la ville à Fuseta, Moncarapacho et Quelfes, depuis notre cabinet d’Albufeira. Le centre historique, avec de nombreuses maisons anciennes à restaurer, attire acheteurs et investisseurs, et les successions de maisons de famille sont un sujet fréquent. Nous recevons en français, en anglais et en portugais, au cabinet ou par visioconférence.$t$, $t$## Comment nous pouvons vous aider
- **Maisons anciennes et réhabilitation** : achat de biens dans le centre historique, permis de construire et permis d’habiter. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Successions et partages** : maisons de famille avec plusieurs héritiers, habilitation et partage. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Baux et location de courte durée** : contrats, loyers impayés et enregistrement de la location de courte durée.
- **Famille** : divorce, autorité parentale et pension alimentaire.
- **Travail** : contrats, licenciements et créances salariales. Voir [droit du travail](/fr/services/droit-du-travail).

## Situations fréquentes dans la commune d’Olhão
- **Acheter une maison ancienne à restaurer** : vérifiez le registre, le cadastre fiscal et les travaux que la mairie autorise avant le compromis (voir [vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier)).
- **Maisons de famille non partagées** : sans [habilitation d’héritiers](/fr/guides/habilitation-d-heritiers-au-portugal) ni partage, on ne peut ni vendre ni faire de travaux en sécurité.
- **Héritiers en désaccord** sur la vente ou la conservation de la maison (voir [héritiers en désaccord](/fr/guides/heritiers-en-desaccord-inventaire-au-portugal)).
- **Location de courte durée dans le centre historique** : vérifier l’enregistrement et les règles municipales (voir [location de courte durée](/fr/guides/location-courte-duree-albufeira)).

## Tribunaux et administrations
Olhão dispose d’un tribunal de compétence générale du ressort judiciaire de Faro, ainsi que d’un centre des impôts et de bureaux du registre. Les affaires familiales, prud’homales et de valeur élevée relèvent des tribunaux spécialisés et centraux du ressort.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$t$, $t$[{"q": "Avez-vous un cabinet à Olhão ?", "a": "Non. Le cabinet se trouve à Albufeira. La première consultation peut avoir lieu au cabinet à Albufeira ou par visioconférence."}, {"q": "Je veux acheter une maison ancienne à Olhão pour la restaurer. Par où commencer ?", "a": "Par la vérification du registre, du cadastre fiscal et de la situation urbanistique du bien, et en confirmant auprès de la mairie quels travaux sont possibles. Ce n’est qu’ensuite qu’on signe le compromis, de préférence sous condition de ces vérifications."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);

-- Corrige uma gralha nas páginas portuguesas de Guia, Paderne, Ferreiras e Olhos de Água
-- («Quem vive em em Paderne», «Quem vive em na Guia»). Só altera o texto se a gralha ainda lá estiver.
update public.site_pages set body = replace(body, 'Quem vive em na Guia', 'Quem vive na Guia')
where lang = 'pt' and kind = 'cidade' and strpos(body, 'Quem vive em na Guia') > 0;
update public.site_pages set body = replace(body, 'Quem vive em em ', 'Quem vive em ')
where lang = 'pt' and kind = 'cidade' and strpos(body, 'Quem vive em em ') > 0;
