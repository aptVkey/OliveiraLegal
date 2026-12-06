-- Traduções EN e FR (rascunho): as 4 áreas de prática que faltavam (Comercial e Societário, Trabalho, Contencioso, Penal),
-- as localidades com mais clientes estrangeiros (Olhos de Água, Loulé, Lagoa) e 5 guias úteis a proprietários estrangeiros
-- (vender casa herdada, condomínio, arrendamento, Imposto do Selo na herança, testamento).
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$comercial-e-societario$t$, 'en', $t$corporate-and-commercial-law$t$, $t$Corporate and Commercial Law$t$, $t$Corporate and Commercial Lawyer in Albufeira | Margarida A. Oliveira$t$, $t$Setting up companies, articles of association, share transfers and commercial contracts for businesses in Albufeira and the Algarve. Clear, close legal support.$t$, $t$Practice areas · Albufeira, Algarve$t$, $t$Corporate and Commercial Law in Albufeira$t$, $t$We support entrepreneurs and companies from incorporation to day-to-day decisions: contracts, partners, management and restructuring. The aim is to prevent disputes and give certainty to every decision.$t$, $t$## How we can help
- **Setting up companies** and choosing the right type: private limited company (Lda.), single-member private limited company (Unipessoal Lda.) or public limited company (S.A.).
- **Articles of association and shareholders' agreements**, partners joining and leaving.
- **Share transfers**, capital increases and amendments to the articles.
- **General meetings**, minutes and the duties of directors.
- **Commercial contracts**: services, supply, distribution, commercial leases and transfers of a business.
- **Debt recovery** and negotiation with clients and suppliers.

## Tourism and restaurant businesses
Many Algarve businesses work in tourism and hospitality. We handle operating agreements, business transfers and leases of premises, as well as relations with suppliers and partners.

## Ongoing support
For companies that need regular support, we can agree ongoing assistance on terms set in advance: the company knows who it is dealing with, what is included and what it pays.

Employment matters are handled under [Employment Law](/en/services/employment-law).$t$, $t$[{"q": "What type of company should I set up?", "a": "It depends on the number of partners, the capital, the risk of the business and your growth plans. In a private limited company (Lda.) and a single-member one, the partners' liability is, as a rule, limited to the capital. We review your situation before you decide."}, {"q": "Can the articles of association be changed after incorporation?", "a": "Yes. Amendments are approved by the partners, under the law and the articles themselves, and then registered at the Commercial Registry. We prepare the resolutions and handle the registration."}, {"q": "Can foreign entrepreneurs set up a company in Portugal?", "a": "Yes. Each partner needs a Portuguese tax number (NIF), and the process can largely be handled through a lawyer with a power of attorney. We advise on the most suitable structure."}]$t$::jsonb),
  ($t$direito-do-trabalho$t$, 'en', $t$employment-law$t$, $t$Employment Law$t$, $t$Employment Lawyer in Albufeira, Algarve | Margarida A. Oliveira$t$, $t$Employment contracts, dismissals, disciplinary proceedings and workplace disputes, for employees and employers in Albufeira and the Algarve.$t$, $t$Practice areas · Albufeira, Algarve$t$, $t$Employment Law in Albufeira$t$, $t$We advise employees and employers at every stage of the employment relationship: from hiring to the end of the contract, including disciplinary proceedings and court disputes.$t$, $t$## For employees
- Review of **employment contracts**, working hours, holidays and pay.
- **Dismissals** and termination: checking lawfulness and the amounts owed.
- **Disciplinary proceedings**: responding to the statement of charges.
- **Harassment** at work and **workplace accidents**.

## For employers
- Fixed-term and permanent **employment contracts**, and service contracts.
- **Internal rules**, working hours and organisation of working time.
- **Disciplinary proceedings** and dismissal procedures.
- **Seasonal hiring**, very common in Algarve tourism and hospitality.

## Resolving disputes
We first look for a negotiated solution. When that is not possible, we represent the client in court. In employment matters the deadlines are often short: contact us as soon as you receive a communication from the other party.$t$, $t$[{"q": "I received a statement of charges (nota de culpa). What should I do?", "a": "Read it carefully and seek legal advice immediately: the deadline to respond is short (as a rule, 10 working days). In your response you can give your version of the facts, attach documents and name witnesses."}, {"q": "I was dismissed. What am I entitled to?", "a": "It depends on how and why you were dismissed. In any case, you are entitled to the amounts already due, such as pay, holidays and proportional allowances. If the dismissal is unlawful, you may be entitled to compensation or reinstatement. We review your case."}, {"q": "Do you also advise employers?", "a": "Yes. We support companies with hiring, work organisation, disciplinary proceedings and disputes with employees."}]$t$::jsonb),
  ($t$contencioso-e-arbitragem$t$, 'en', $t$litigation-and-arbitration$t$, $t$Litigation and Arbitration$t$, $t$Litigation and Arbitration Lawyer in Albufeira | M. A. Oliveira$t$, $t$Court representation, debt recovery, payment orders, arbitration and mediation for individuals and companies in Albufeira and the Algarve.$t$, $t$Practice areas · Albufeira, Algarve$t$, $t$Litigation and Arbitration in Albufeira$t$, $t$When a dispute cannot be settled by agreement, you need a well-prepared case. We represent individuals and companies in court and in alternative dispute resolution.$t$, $t$## How we can help
- **Civil claims**: breach of contract, civil liability and damages.
- **Debt recovery**: payment orders (injunção), enforcement proceedings and seizures.
- **Property, condominium and lease disputes**.
- **Commercial disputes** and disputes between partners.
- **Arbitration and mediation**.
- **Appeals**.

## Before going to court
We start by assessing the evidence and the risks of the case, including the likely costs and timescales. Often a well-reasoned letter or a negotiation settles the matter without court proceedings.

## Arbitration and mediation
Arbitration and mediation can be quicker and more discreet than the courts. We help you decide whether they make sense in your case and accompany you throughout.$t$, $t$[{"q": "What is a payment order (injunção)?", "a": "It is a simplified procedure to recover debts arising from contracts. If the debtor does not object, the creditor obtains an enforceable title to move to enforcement, without a full court action."}, {"q": "How much does a court case cost?", "a": "It depends on the value and complexity of the case. There are court fees and the lawyer's fees. Before going ahead, we give you an estimate."}, {"q": "Can the dispute be settled without going to court?", "a": "In many cases, yes. Negotiation, mediation or arbitration often lead to a quicker solution. We assess the best route with you."}]$t$::jsonb),
  ($t$penal-e-penitenciario$t$, 'en', $t$criminal-law$t$, $t$Criminal Law$t$, $t$Criminal Lawyer in Albufeira, Algarve | Margarida A. Oliveira$t$, $t$Defence of suspects and defendants, representation of victims, sentence enforcement and parole in Albufeira and the Algarve. English and French spoken.$t$, $t$Practice areas · Albufeira, Algarve$t$, $t$Criminal and Prison Law in Albufeira$t$, $t$Legal advice and representation at every stage of criminal proceedings, protecting the rights of defendants, victims and assisting parties, and support on sentence enforcement, parole and the rights of people deprived of liberty.$t$, $t$## Criminal proceedings
- Assistance at **questioning** and other steps before the police and the Public Prosecutor.
- **Defence of defendants** during the investigation, the pre-trial phase and the trial.
- **Representation of victims** and acting as assisting party (assistente).
- **Civil compensation claims** within criminal proceedings.
- **Appeals**.

## Sentence enforcement
- **Parole** and leave from prison.
- Serving sentences and **alternatives to prison**, such as suspended sentences or community service.
- **Rights of people deprived of liberty** and contact with prisons.
- Proceedings before the **Sentence Enforcement Court**.

## When to contact us
Criminal matters require a quick response. If you have been made a formal suspect (arguido) or summoned to be questioned, contact us as soon as possible. This applies equally to visitors and residents who are not Portuguese.$t$, $t$[{"q": "I have been made an arguido. What does it mean?", "a": "It means you are formally the subject of criminal proceedings, with specific rights and duties, such as the right to be assisted by a lawyer and the right not to answer questions about the facts. It does not mean you are guilty."}, {"q": "What is the difference between a victim and an assisting party?", "a": "The victim is the person directly harmed by the crime. The assisting party (assistente) is the victim, or another entitled person, who joins the proceedings to work with the Public Prosecutor and take an active part, for example by presenting evidence or appealing. An assisting party must be represented by a lawyer."}, {"q": "I do not speak Portuguese. Can I be assisted in English or French?", "a": "Yes. We assist clients in English and French, and in court you are entitled to an interpreter."}]$t$::jsonb),
  ($t$olhos-de-agua$t$, 'en', $t$olhos-de-agua$t$, $t$Lawyer in Olhos de Água$t$, $t$Lawyer in Olhos de Água, Albufeira · English-speaking$t$, $t$Lawyer for residents and homeowners in Olhos de Água: short-term rentals, buying as a foreigner, condominiums, leases and inheritance. English and French spoken.$t$, $t$Lawyers · Olhos de Água, Albufeira$t$, $t$A lawyer for people who live or own a home in Olhos de Água$t$, $t$We advise people who live or own a home in Olhos de Água from our law office in the centre of Albufeira, a few minutes away. In this beach and tourism area, many clients own holiday apartments, invest in short-term rentals or are foreign buyers. We work in English, French and Portuguese, in person or by video call.$t$, $t$## How we can help
- **Short-term rentals (alojamento local)**: registration, municipal rules, the condominium and buying properties already registered. See [short-term rentals in Albufeira](/en/guides/short-term-rental-albufeira).
- **Buying and selling as a foreigner**: NIF, power of attorney, property checks and the deed. See [buying property in Portugal as a foreigner](/en/guides/buying-property-in-portugal-as-a-foreigner).
- **Condominiums and tourist developments**: meetings, fees, works and rules. See [condominium problems](/en/guides/condominium-problems-portugal).
- **Leases**: short and long-term contracts and non-payment. See [lease agreements](/en/guides/lease-agreement-portugal).
- **Inheritance with a foreign element**: heirs living abroad, wills and the applicable law. See [inheritance for foreigners](/en/guides/inheritance-for-foreigners-in-portugal).

## Common situations in Olhos de Água
- **Buying an apartment for short-term rental**: check that the registration is valid and what Albufeira Town Council allows in that area before signing the promissory contract.
- **Owners who live abroad**: with a power of attorney, we handle everything in Portugal without you having to travel.
- **Condominium disputes**: works on common parts, noise, use of units for short-term rental.
- **A will for people with a home in Portugal** who live in another country, or for foreigners resident here (see [wills for foreigners](/en/guides/will-for-foreigners-in-portugal)).

## Where matters are dealt with
Olhos de Água is part of the municipality of Albufeira, so its matters are handled at Albufeira's public offices: the Tax Office, the registry offices, the Town Council (licences and short-term rentals) and the local civil and criminal courts of Albufeira, in the Faro judicial district. We know these offices and handle the procedures for you.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$t$, $t$[{"q": "Do you have an office in Olhos de Água?", "a": "No. The office is in the centre of Albufeira, a few minutes from Olhos de Água. We also hold consultations by video call, which is useful for owners who live abroad."}, {"q": "Do you work in English and French?", "a": "Yes. Consultations can be in English, French or Portuguese."}]$t$::jsonb),
  ($t$loule$t$, 'en', $t$loule$t$, $t$Lawyer in Loulé$t$, $t$Lawyer in Loulé · Vilamoura, Quarteira and Almancil$t$, $t$Lawyer for residents and homeowners in Loulé: Vilamoura, Quarteira, Almancil, Quinta do Lago and Vale do Lobo. Property, foreign owners, inheritance and family.$t$, $t$Lawyers · Loulé, Algarve$t$, $t$A lawyer for people who live or own a home in the municipality of Loulé$t$, $t$We advise clients across the municipality of Loulé from our law office in neighbouring Albufeira. From the coast at Vilamoura, Quarteira and Almancil, with many foreign owners and high-value homes, to the inland parishes with family land and inheritances, we handle each matter closely, in person or by video call, in English, French or Portuguese.$t$, $t$## How we can help
- **High-value property**: villas and apartments in Vilamoura, Almancil and around Quinta do Lago and Vale do Lobo. Prior checks, promissory contract and deed. See [Real Estate Law](/en/services/real-estate-law).
- **Foreign buyers and owners**: NIF, power of attorney, non-resident taxes and inheritance. See [buying property in Portugal as a foreigner](/en/guides/buying-property-in-portugal-as-a-foreigner).
- **Condominiums and tourist developments**: meetings, fees, works and the use of units for short-term rental. See [condominium problems](/en/guides/condominium-problems-portugal).
- **Inheritance and inland property**: declaration of heirs, division of the estate and registration of rural land. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).
- **Family and employment**: divorce, parental responsibilities, contracts and dismissals.

## Common situations in the municipality of Loulé
- **Purchases above one million euros**: at these values property transfer tax (IMT) is charged at a single rate and the budget changes considerably (see [costs of buying property](/en/guides/costs-of-buying-property-in-portugal)).
- **Buyers who are not tax resident**: the [7.5% IMT rate](/en/guides/imt-for-non-residents) may apply.
- **Short-term rentals in Quarteira and Vilamoura**: check the registration and municipal rules before buying.
- **Villas with pools, outbuildings or extensions** not covered by the licence (see [what to check before buying](/en/guides/property-checks-before-buying)).
- **Wills for foreigners living in the Algarve** (see [wills for foreigners](/en/guides/will-for-foreigners-in-portugal)).

## Courts and public offices
Loulé has a local civil court and an enforcement court of the Faro judicial district, as well as a Tax Office and registry offices. Family, employment and higher-value cases are heard by the district's specialised and central courts.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$t$, $t$[{"q": "Do you have an office in Loulé?", "a": "No. The office is in Albufeira, the neighbouring municipality. The first consultation can be in person in Albufeira or by video call."}, {"q": "Do you work in English and French?", "a": "Yes. Consultations can be in English, French or Portuguese, which is common with owners in Vilamoura and Almancil."}]$t$::jsonb),
  ($t$lagoa$t$, 'en', $t$lagoa$t$, $t$Lawyer in Lagoa$t$, $t$Lawyer in Lagoa · Carvoeiro, Ferragudo and Porches$t$, $t$Lawyer for residents and homeowners in Lagoa: Carvoeiro, Ferragudo, Porches and Estômbar. Property, short-term rentals, companies and family. English spoken.$t$, $t$Lawyers · Lagoa, Algarve$t$, $t$A lawyer for people who live or own a home in the municipality of Lagoa$t$, $t$We advise clients in the municipality of Lagoa from our law office in Albufeira. With Carvoeiro, Ferragudo and Porches, it is an area of villas, tourism and foreign owners, and with Estômbar and Parchal it also has shops and small businesses. We work in English, French and Portuguese, in person or by video call.$t$, $t$## How we can help
- **Villas and apartments**: buying, selling and checking licences, pools and outbuildings. See [Real Estate Law](/en/services/real-estate-law).
- **Short-term rentals (alojamento local)**: registration, municipal rules, the condominium and buying properties already registered.
- **Foreign owners**: NIF, power of attorney, non-resident taxes, wills and inheritance.
- **Companies**: setting up companies, contracts, debt recovery and claims in insolvency. See [Corporate and Commercial Law](/en/services/corporate-and-commercial-law).
- **Family and employment**: divorce, parental responsibilities, contracts and dismissals.

## Common situations in the municipality of Lagoa
- **Villas in Carvoeiro and Porches with unlicensed works**: check the licence and the property tax record before going ahead (see [buying property in the Algarve](/en/guides/buying-property-in-the-algarve)).
- **Buying a home already registered as a short-term rental**: the registration and municipal rules must be checked before the promissory contract.
- **Owners living abroad** who need to sell, let or deal with an inheritance without travelling (see [inheritance for foreigners](/en/guides/inheritance-for-foreigners-in-portugal)).
- **Companies with clients who do not pay**, or who stop paying because of insolvency.

## Courts and public offices
Lagoa hosts the commercial court of the Faro judicial district, which hears insolvency and company cases. Criminal and family cases for residents of the municipality are heard in Portimão.

## Working with clients at a distance
The office is in the centre of Albufeira, at Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. The first consultation can be in person, by appointment, or by video call. Documents, powers of attorney and signatures can largely be handled without travelling, and we accompany clients at courts and public offices whenever the matter requires it. Before any work starts, you receive a clear fee proposal.$t$, $t$[{"q": "Do you have an office in Lagoa?", "a": "No. The office is in Albufeira. The first consultation can be in person in Albufeira or by video call."}, {"q": "Can I sell my house in Carvoeiro without coming to Portugal?", "a": "Yes. With a power of attorney, the lawyer can handle the documents, the promissory contract and the deed on your behalf."}]$t$::jsonb),
  ($t$vender-casa-herdada$t$, 'en', $t$selling-an-inherited-house-in-portugal$t$, $t$Selling an inherited house$t$, $t$Selling an Inherited House in Portugal: Heirs, Division and Tax$t$, $t$How to sell an inherited house in Portugal: declaration of heirs, registration, sale by all the heirs or after division, stamp duty and capital gains tax.$t$, $t$Guide · Real Estate Law$t$, $t$Selling an inherited house in Portugal: heirs, division and tax$t$, $t$To sell an inherited house in Portugal, you first need the declaration of heirs (habilitação de herdeiros) and the house registered in the heirs' names. The sale can be made by all the heirs together, before the estate is divided, or by whoever receives the house after the division. The sale may give rise to capital gains tax, calculated from the value attributed at the time of the inheritance.$t$, $t$## Steps
1. **Declaration of heirs**: identifies who the heirs are (at a notary or registry office).
2. **Notifying the Tax Authority**: the death and the assets are reported for stamp duty purposes, by the end of the third month after the month of death.
3. **Registration**: the house is registered in the heirs' names.
4. **Sale**: by all the heirs together, or after the division, by whoever receives the property.

## Stamp duty on the inheritance
Inheritances are subject to 10% stamp duty, but the spouse, children, grandchildren and parents are exempt. Other heirs (siblings, nephews and nieces, others) pay it (see [inheritance tax in Portugal](/en/guides/inheritance-tax-in-portugal)).

## Tax on the sale
If the house is sold for more than the value attributed to it in the inheritance, there is a capital gain subject to income tax. In some cases the tax can be reduced or excluded, for example by reinvesting in a main home.

## When the heirs cannot agree
Without agreement, the division is made through inventory proceedings. They take longer, so a well-handled negotiation is usually worth it.

## Heirs living abroad
This is common in the Algarve. With a power of attorney, the lawyer can represent the heirs at every stage. See [inheritance for foreigners](/en/guides/inheritance-for-foreigners-in-portugal) and [Family and Inheritance Law](/en/services/family-and-inheritance-law).$t$, $t$[{"q": "Can one heir sell their share alone?", "a": "They can sell their right to the inheritance, but the other heirs normally have a right of first refusal. Selling the house as a whole requires everyone's agreement."}]$t$::jsonb),
  ($t$problemas-condominio$t$, 'en', $t$condominium-problems-portugal$t$, $t$Condominium problems$t$, $t$Condominium Problems in Portugal: Works, Debts and Meetings$t$, $t$Condominium debts, works on common parts, decisions of the owners' meeting and disputes between neighbours in Portugal: your rights and how to respond.$t$, $t$Guide · Real Estate Law$t$, $t$Condominium problems in Portugal: works, debts and meetings$t$, $t$In Portugal, the condominium decides on the common parts and expenses at the owners' meeting, and each owner contributes in proportion to their share (permilagem). When an owner does not pay, the minutes approving the contributions can be used to recover them. Anyone who disagrees with a decision can challenge it, within short deadlines.$t$, $t$## Condominium debts
- The minutes setting the fees and the amounts owed can be used directly in enforcement proceedings against the owner in debt.
- When a unit is sold, the seller must present at the deed a statement from the administrator with any condominium debts. Buyers should check it ([what to check before buying](/en/guides/property-checks-before-buying)).

## Works
- Maintenance works on the common parts are decided at the meeting and paid by all.
- Improvements require qualified majorities.
- Works in a unit that affect the structure, the façade or the architectural line of the building require authorisation.

## Meetings and challenges
A decision that breaches the law or the condominium rules can be challenged. The deadlines to ask for a new meeting or go to court are short and run from the decision or from when it was communicated.

## Neighbour disputes and short-term rentals
Noise, leaks from another unit or misuse of common parts are first dealt with through dialogue and the administrator; then, if necessary, through the courts. On short-term rentals in the building, see [short-term rentals in Albufeira](/en/guides/short-term-rental-albufeira).

## Owners who live abroad
Many owners in Algarve developments do not live in Portugal. A lawyer can represent you at meetings with a proxy, review the accounts and act on your behalf.$t$, $t$[{"q": "I bought a unit with condominium debts. Who pays?", "a": "It depends on when the debts fell due and on the statement presented at the deed. It is a situation to review with the purchase documents."}]$t$::jsonb),
  ($t$contrato-de-arrendamento$t$, 'en', $t$lease-agreement-portugal$t$, $t$Lease agreements$t$, $t$Lease Agreements in Portugal: What to Include and Registration$t$, $t$What a Portuguese residential lease should include, terms, guarantees and how the landlord reports the lease to the Tax Authority and pays stamp duty.$t$, $t$Guide · Real Estate Law$t$, $t$Lease agreements in Portugal: what to include and how to register$t$, $t$In Portugal, a lease must be in writing and should identify the parties, the property, the rent, the term, the guarantees and the rules of use. The landlord must report the lease to the Tax Authority and pay stamp duty equal to 10% of one month's rent. A well-drafted contract is the best protection for both landlord and tenant.$t$, $t$## What it should include
- Identification of the landlord, the tenant and the property (including the habitation licence).
- Rent, how and when it is paid, and the rules for rent reviews.
- Term of the lease and rules on renewal and on giving notice not to renew.
- Deposit or other guarantees, such as a guarantor.
- Who pays condominium fees, works and utilities.
- Rules on pets, subletting and short-term rental, where relevant.

## Term
For leases of a permanent home, the law sets a minimum term, except for contracts for temporary purposes (for example, temporary work or study). There are also rules on renewal and on how much notice each party must give.

## Reporting to the Tax Authority
The landlord reports the start of the lease on the Portal das Finanças and pays stamp duty. Reporting is also needed to use the special eviction procedure, should it ever be necessary.

## Tax on rental income
Rent is income subject to tax in Portugal, including for non-resident landlords. The rates depend on the length of the lease and the regime chosen.

## When to talk to a lawyer
When drafting contracts with particular features (furnished, foreign tenants or landlords, short terms, guarantors) or when a problem arises during the lease. See [Real Estate Law](/en/services/real-estate-law).$t$, $t$[{"q": "Can I let a property without a written contract?", "a": "You should not. The law requires written form, and not having a contract reported to the Tax Authority mainly harms the landlord, who loses quick ways of responding to non-payment."}]$t$::jsonb),
  ($t$imposto-do-selo-na-heranca$t$, 'en', $t$inheritance-tax-in-portugal$t$, $t$Inheritance tax in Portugal$t$, $t$Inheritance Tax in Portugal: 10% Stamp Duty and Who Is Exempt$t$, $t$Inheritance tax in Portugal in 2026: 10% stamp duty, exemption for spouse, partner, children and parents, how property is valued and when it is paid.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Inheritance tax in Portugal: who pays 10% and who is exempt$t$, $t$Portugal has no separate inheritance tax: inheritances are subject to 10% stamp duty on the value of the assets received. The spouse, the de facto partner, children, grandchildren and other descendants, and parents and grandparents are exempt. Siblings, nephews and nieces, uncles and aunts and unrelated people pay it, for example. The exemption does not remove the obligation to report the death to the Tax Authority.$t$, $t$## Who pays and who is exempt
- **Exempt**: spouse, de facto partner, descendants (children, grandchildren) and ascendants (parents, grandparents).
- **Pay 10%**: siblings, nephews and nieces, uncles and aunts, cousins, stepchildren and any other person or entity receiving assets.
- There are other exemptions, for example for certain personal or household items.

## On what value
- **Property**: the tax value (valor patrimonial tributário) shown in the property tax record, not the market value.
- **Bank deposits and investments**: the balance on the date of death.
- **Shares in companies, vehicles and other assets**: under their own valuation rules.
- The debts and charges of the estate are deducted.

## How it is assessed and paid
The tax is assessed by the Tax Authority based on the notification of the death (stamp duty form Modelo 1), which the head of the estate (cabeça de casal) must file by the end of the third month after the month of death. Each heir who is not exempt pays on their share. Large amounts can be paid in instalments.

## Example
An aunt leaves two nephews a house with a tax value of €120,000 and €30,000 in deposits, with no debts. Each nephew receives €75,000 and pays €7,500 in stamp duty.

## Foreign heirs and assets in Portugal
Portuguese stamp duty applies to assets located in Portugal, whatever the nationality of the deceased or the heirs. The heirs' country of residence may also tax the inheritance. See [inheritance for foreigners](/en/guides/inheritance-for-foreigners-in-portugal).

## After the inheritance
If an inherited property is sold, capital gains tax may be due (see [selling an inherited house](/en/guides/selling-an-inherited-house-in-portugal)). Planning ahead, for example with a [will](/en/guides/making-a-will-in-portugal), can make a difference. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).$t$, $t$[{"q": "Do children pay tax on their parents' estate in Portugal?", "a": "No. Children are exempt from the 10% stamp duty on inheritances. They must, however, be included in the notification to the Tax Authority."}, {"q": "Is life insurance part of the estate?", "a": "As a rule, no: the life insurance capital is paid directly to the beneficiaries named in the policy, outside the division of the estate. It is worth checking the policy terms."}]$t$::jsonb),
  ($t$fazer-testamento$t$, 'en', $t$making-a-will-in-portugal$t$, $t$Making a will in Portugal$t$, $t$Making a Will in Portugal: Types, Costs and What It Can Include$t$, $t$How to make a will in Portugal: public or sealed will, what you can and cannot decide, notary costs, revocation and mistakes to avoid.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Making a will in Portugal: types, costs and what it can include$t$, $t$In Portugal, a will is usually made before a notary, as a public or a sealed will. It lets you leave the disposable portion to whoever you wish, allocate specific assets to each heir, appoint an executor and name a guardian for minor children. It cannot remove the forced share of the spouse, children or parents. It can be changed or revoked at any time.$t$, $t$## Types of will
- **Public will**: written by the notary from your statements, in the presence of two witnesses, and kept at the notary's office. It is the most common and the safest.
- **Sealed will**: written and signed by you (or by another person at your request) and approved by the notary. You can keep it or deposit it.
- A handwritten paper kept at home, without a notary, is not a valid will under Portuguese law.
- A joint will by two people in the same document is not accepted under Portuguese law.

## What you can decide
- Leave the disposable portion to relatives, a partner, friends or institutions.
- State which assets go to each heir, to make the division easier.
- Leave the usufruct of assets to a spouse or partner.
- Appoint an executor to carry out your wishes.
- Name a guardian for minor children.

## Forced share
Portuguese law reserves a minimum share of the estate for the spouse, children and parents. With a spouse and children, the reserved share is two thirds and you can freely dispose of one third. Foreign nationals may, in some cases, choose the law of their nationality instead (see [wills for foreigners](/en/guides/will-for-foreigners-in-portugal)).

## Costs and registration
The fee is set freely and varies between notaries. The will is recorded in a central register, which the heirs consult after the death.

## Mistakes to avoid
- Leaving one child more than the disposable portion allows: the others can ask for a reduction.
- Forgetting assets abroad or the applicable law if you are a foreign national.
- Not updating the will after a divorce, marriage or the birth of children.

## When to talk to a lawyer
Before going to the notary, to prepare a will that complies with the law and avoids disputes between heirs. We work in English, French and Portuguese. See [Family and Inheritance Law](/en/services/family-and-inheritance-law).$t$, $t$[{"q": "Can I change my will later?", "a": "Yes. A will can be revoked or changed at any time by making a new one. As a rule, the most recent prevails to the extent it is incompatible with the earlier one."}, {"q": "Is a will made in my home country valid in Portugal?", "a": "Often yes, if it complies with the formal rules of the country where it was made. A Portuguese will for your assets in Portugal, coordinated with the one at home, is usually simpler for your heirs."}]$t$::jsonb),
  ($t$comercial-e-societario$t$, 'fr', $t$droit-des-affaires-et-des-societes$t$, $t$Droit des affaires et des sociétés$t$, $t$Avocate en droit des affaires à Albufeira | Margarida A. Oliveira$t$, $t$Création de sociétés, statuts, cessions de parts et contrats commerciaux pour les entreprises à Albufeira et en Algarve. Un accompagnement juridique clair et proche.$t$, $t$Domaines d’intervention · Albufeira, Algarve$t$, $t$Droit des affaires et des sociétés à Albufeira$t$, $t$Nous accompagnons entrepreneurs et entreprises de la création de la société aux décisions du quotidien : contrats, associés, gérance et réorganisations. L’objectif est de prévenir les conflits et de sécuriser chaque décision.$t$, $t$## Comment nous pouvons vous aider
- **Création de sociétés** et choix de la forme adaptée : société à responsabilité limitée (Lda.), société unipersonnelle (Unipessoal Lda.) ou société anonyme (S.A.).
- **Statuts et pactes d’associés**, entrée et sortie d’associés.
- **Cessions de parts**, augmentations de capital et modifications des statuts.
- **Assemblées générales**, procès-verbaux et obligations des gérants.
- **Contrats commerciaux** : prestation de services, fourniture, distribution, bail commercial et cession de fonds de commerce.
- **Recouvrement de créances** et négociation avec clients et fournisseurs.

## Entreprises du tourisme et de la restauration
Une grande partie des entreprises de l’Algarve travaillent dans le tourisme et la restauration. Nous accompagnons les contrats d’exploitation, les cessions de fonds et les baux des établissements, ainsi que les relations avec fournisseurs et partenaires.

## Accompagnement régulier
Pour les entreprises qui ont besoin d’un appui régulier, nous pouvons convenir d’un accompagnement aux conditions définies à l’avance : l’entreprise sait à qui s’adresser, ce qui est inclus et ce qu’elle paie.

Les questions sociales sont traitées dans le domaine du [droit du travail](/fr/services/droit-du-travail).$t$, $t$[{"q": "Quelle forme de société choisir ?", "a": "Cela dépend du nombre d’associés, du capital, du risque de l’activité et de vos projets de développement. Dans une Lda. ou une société unipersonnelle, la responsabilité des associés est, en règle générale, limitée au capital. Nous analysons votre situation avant de décider."}, {"q": "Peut-on modifier les statuts après la création ?", "a": "Oui. Les modifications sont décidées par les associés, conformément à la loi et aux statuts, puis inscrites au registre du commerce. Nous préparons les délibérations et nous occupons de l’inscription."}, {"q": "Un entrepreneur étranger peut-il créer une société au Portugal ?", "a": "Oui. Chaque associé a besoin d’un numéro fiscal portugais (NIF), et la procédure peut en grande partie être menée par un avocat muni d’une procuration. Nous conseillons la structure la plus adaptée."}]$t$::jsonb),
  ($t$direito-do-trabalho$t$, 'fr', $t$droit-du-travail$t$, $t$Droit du travail$t$, $t$Avocate en droit du travail à Albufeira, Algarve | M. A. Oliveira$t$, $t$Contrats de travail, licenciements, procédures disciplinaires et litiges du travail, pour salariés et employeurs à Albufeira et en Algarve.$t$, $t$Domaines d’intervention · Albufeira, Algarve$t$, $t$Droit du travail à Albufeira$t$, $t$Nous conseillons salariés et employeurs à chaque étape de la relation de travail : de l’embauche à la fin du contrat, y compris les procédures disciplinaires et les litiges devant le tribunal.$t$, $t$## Pour les salariés
- Analyse des **contrats de travail**, horaires, congés et rémunération.
- **Licenciements** et fin du contrat : vérification de la légalité et des sommes dues.
- **Procédures disciplinaires** : réponse à la note de griefs.
- **Harcèlement** au travail et **accidents du travail**.

## Pour les employeurs
- **Contrats de travail** à durée déterminée et indéterminée, et contrats de prestation de services.
- **Règlements intérieurs**, horaires et organisation du temps de travail.
- **Procédures disciplinaires** et procédures de licenciement.
- **Embauches saisonnières**, très fréquentes dans le tourisme et la restauration en Algarve.

## Résolution des conflits
Nous cherchons d’abord une solution négociée. À défaut, nous représentons le client devant le tribunal. En droit du travail, les délais sont souvent courts : contactez-nous dès que vous recevez une communication de l’autre partie.$t$, $t$[{"q": "J’ai reçu une note de griefs (nota de culpa). Que faire ?", "a": "Lisez-la attentivement et demandez immédiatement conseil : le délai pour répondre est court (en règle générale, 10 jours ouvrables). Dans votre réponse, vous pouvez présenter votre version des faits, joindre des documents et citer des témoins."}, {"q": "J’ai été licencié. À quoi ai-je droit ?", "a": "Cela dépend de la forme et du motif du licenciement. Dans tous les cas, vous avez droit aux sommes déjà dues, comme le salaire, les congés et les primes au prorata. Si le licenciement est illicite, vous pouvez avoir droit à une indemnité ou à la réintégration. Nous analysons votre dossier."}, {"q": "Conseillez-vous aussi les entreprises ?", "a": "Oui. Nous accompagnons les entreprises pour l’embauche, l’organisation du travail, les procédures disciplinaires et les litiges avec les salariés."}]$t$::jsonb),
  ($t$contencioso-e-arbitragem$t$, 'fr', $t$contentieux-et-arbitrage$t$, $t$Contentieux et arbitrage$t$, $t$Avocate en contentieux et arbitrage à Albufeira | M. A. Oliveira$t$, $t$Représentation en justice, recouvrement de créances, injonctions de payer, arbitrage et médiation pour particuliers et entreprises à Albufeira et en Algarve.$t$, $t$Domaines d’intervention · Albufeira, Algarve$t$, $t$Contentieux et arbitrage à Albufeira$t$, $t$Lorsqu’un conflit ne se règle pas à l’amiable, il faut une défense bien préparée. Nous représentons particuliers et entreprises devant les tribunaux et dans les modes alternatifs de règlement des litiges.$t$, $t$## Comment nous pouvons vous aider
- **Actions civiles** : inexécution de contrats, responsabilité civile et indemnisation.
- **Recouvrement de créances** : injonctions de payer (injunção), procédures d’exécution et saisies.
- **Litiges immobiliers**, de copropriété et de bail.
- **Litiges commerciaux** et entre associés.
- **Arbitrage et médiation**.
- **Recours**.

## Avant d’aller en justice
Nous commençons par analyser les preuves et les risques de la procédure, y compris les coûts et les délais probables. Souvent, une lettre bien argumentée ou une négociation règle l’affaire sans procès.

## Arbitrage et médiation
L’arbitrage et la médiation peuvent être plus rapides et plus discrets que les tribunaux. Nous vous aidons à évaluer s’ils sont adaptés à votre cas et vous accompagnons tout au long de la procédure.$t$, $t$[{"q": "Qu’est-ce qu’une injonction de payer (injunção) ?", "a": "C’est une procédure simplifiée pour recouvrer des créances contractuelles. Si le débiteur ne s’y oppose pas, le créancier obtient un titre exécutoire qui permet de passer au recouvrement forcé, sans action judiciaire complète."}, {"q": "Combien coûte une procédure judiciaire ?", "a": "Cela dépend de la valeur et de la complexité de l’affaire. Il y a des frais de justice et les honoraires de l’avocat. Avant d’avancer, nous vous présentons une estimation."}, {"q": "Peut-on régler le conflit sans aller en justice ?", "a": "Dans bien des cas, oui. La négociation, la médiation ou l’arbitrage permettent souvent d’aboutir plus vite. Nous évaluons avec vous la meilleure voie."}]$t$::jsonb),
  ($t$penal-e-penitenciario$t$, 'fr', $t$droit-penal$t$, $t$Droit pénal$t$, $t$Avocate pénaliste à Albufeira, Algarve | Margarida A. Oliveira$t$, $t$Défense des personnes mises en cause, représentation des victimes, exécution des peines et libération conditionnelle à Albufeira et en Algarve. Français parlé.$t$, $t$Domaines d’intervention · Albufeira, Algarve$t$, $t$Droit pénal et pénitentiaire à Albufeira$t$, $t$Conseil et représentation à toutes les étapes de la procédure pénale, pour défendre les droits des personnes mises en cause, des victimes et des parties civiles (assistentes), ainsi qu’un accompagnement en matière d’exécution des peines, de libération conditionnelle et de droits des personnes privées de liberté.$t$, $t$## Procédure pénale
- Assistance lors des **auditions** et autres actes devant la police et le ministère public.
- **Défense des personnes mises en cause** pendant l’enquête, l’instruction et le procès.
- **Représentation des victimes** et constitution comme assistente.
- **Demandes d’indemnisation civile** dans le cadre du procès pénal.
- **Recours**.

## Exécution des peines
- **Libération conditionnelle** et permissions de sortie.
- Exécution des peines et **alternatives à l’emprisonnement**, comme le sursis ou le travail d’intérêt général.
- **Droits des personnes privées de liberté** et contact avec les établissements pénitentiaires.
- Procédures devant le **tribunal d’application des peines**.

## Quand nous contacter
Les affaires pénales exigent une réaction rapide. Si vous avez été constitué arguido ou convoqué pour être entendu, contactez-nous au plus vite. Cela vaut aussi pour les visiteurs et les résidents étrangers.$t$, $t$[{"q": "J’ai été constitué arguido. Qu’est-ce que cela signifie ?", "a": "Cela signifie que vous êtes formellement visé par une procédure pénale, avec des droits et des devoirs propres, comme le droit d’être assisté par un avocat et le droit de ne pas répondre aux questions sur les faits. Cela ne signifie pas que vous êtes coupable."}, {"q": "Quelle différence entre victime et assistente ?", "a": "La victime est la personne directement lésée par l’infraction. L’assistente est la victime, ou une autre personne habilitée, qui se constitue dans la procédure pour collaborer avec le ministère public et y participer activement, par exemple en apportant des preuves ou en faisant appel. L’assistente doit être représenté par un avocat."}, {"q": "Je ne parle pas portugais. Puis-je être assisté en français ?", "a": "Oui. Nous recevons nos clients en français et en anglais, et devant le tribunal vous avez droit à un interprète."}]$t$::jsonb),
  ($t$olhos-de-agua$t$, 'fr', $t$olhos-de-agua$t$, $t$Avocate à Olhos de Água$t$, $t$Avocate à Olhos de Água, Albufeira · Française parlée$t$, $t$Avocate pour les résidents et propriétaires à Olhos de Água : location courte durée, achat par des étrangers, copropriété, baux et successions. Français parlé.$t$, $t$Avocats · Olhos de Água, Albufeira$t$, $t$Une avocate pour ceux qui vivent ou ont une maison à Olhos de Água$t$, $t$Nous accompagnons ceux qui vivent ou possèdent un logement à Olhos de Água depuis notre cabinet du centre d’Albufeira, à quelques minutes. Dans cette zone de plage et de tourisme, beaucoup de clients possèdent un appartement de vacances, investissent dans la location de courte durée ou sont des acheteurs étrangers. Nous recevons en français, en anglais et en portugais, au cabinet ou par visioconférence.$t$, $t$## Comment nous pouvons vous aider
- **Location de courte durée (alojamento local)** : enregistrement, règles municipales, copropriété et achat de biens déjà enregistrés. Voir [location de courte durée à Albufeira](/fr/guides/location-courte-duree-albufeira).
- **Achat et vente par des étrangers** : NIF, procuration, vérifications et acte de vente. Voir [acheter au Portugal en tant qu’étranger](/fr/guides/acheter-au-portugal-en-tant-qu-etranger).
- **Copropriétés et résidences touristiques** : assemblées, charges, travaux et règlements. Voir [problèmes de copropriété](/fr/guides/problemes-de-copropriete-au-portugal).
- **Baux** : contrats de courte et longue durée et impayés. Voir [le bail d’habitation](/fr/guides/bail-d-habitation-au-portugal).
- **Successions avec un élément étranger** : héritiers vivant à l’étranger, testaments et loi applicable. Voir [succession des étrangers](/fr/guides/succession-des-etrangers-au-portugal).

## Situations fréquentes à Olhos de Água
- **Acheter un appartement pour la location de courte durée** : vérifiez que l’enregistrement est valable et ce que la mairie d’Albufeira autorise dans le secteur avant de signer le compromis.
- **Propriétaires vivant à l’étranger** : avec une procuration, nous nous occupons de tout au Portugal sans que vous ayez à vous déplacer.
- **Conflits de copropriété** : travaux sur les parties communes, bruit, utilisation des logements en location de courte durée.
- **Testament pour ceux qui ont une maison au Portugal** et vivent dans un autre pays, ou pour les étrangers résidant ici (voir [testament pour les étrangers](/fr/guides/testament-pour-etrangers-au-portugal)).

## Où se traitent les démarches
Olhos de Água fait partie de la commune d’Albufeira : les démarches se font auprès des services d’Albufeira, à savoir le centre des impôts, les bureaux du registre, la mairie (permis et location de courte durée) et les tribunaux locaux civil et pénal d’Albufeira, dans le ressort judiciaire de Faro. Nous connaissons ces services et nous occupons des démarches pour vous.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$t$, $t$[{"q": "Avez-vous un cabinet à Olhos de Água ?", "a": "Non. Le cabinet se trouve dans le centre d’Albufeira, à quelques minutes d’Olhos de Água. Nous recevons aussi par visioconférence, ce qui est pratique pour les propriétaires vivant à l’étranger."}, {"q": "Parlez-vous français ?", "a": "Oui. Les consultations peuvent avoir lieu en français, en anglais ou en portugais."}]$t$::jsonb),
  ($t$loule$t$, 'fr', $t$loule$t$, $t$Avocate à Loulé$t$, $t$Avocate à Loulé · Vilamoura, Quarteira et Almancil$t$, $t$Avocate pour les résidents et propriétaires à Loulé : Vilamoura, Quarteira, Almancil, Quinta do Lago et Vale do Lobo. Immobilier, étrangers, successions, famille.$t$, $t$Avocats · Loulé, Algarve$t$, $t$Une avocate pour ceux qui vivent ou ont une maison dans la commune de Loulé$t$, $t$Nous accompagnons des clients de toute la commune de Loulé depuis notre cabinet d’Albufeira, la commune voisine. Du littoral de Vilamoura, Quarteira et Almancil, avec de nombreux propriétaires étrangers et des biens de grande valeur, aux paroisses de l’intérieur, avec des terres et des successions familiales, nous traitons chaque dossier avec proximité, au cabinet ou par visioconférence, en français, en anglais ou en portugais.$t$, $t$## Comment nous pouvons vous aider
- **Immobilier de prestige** : villas et appartements à Vilamoura, Almancil et autour de Quinta do Lago et Vale do Lobo. Vérifications, compromis et acte de vente. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Acheteurs et propriétaires étrangers** : NIF, procuration, impôts des non-résidents et successions. Voir [acheter au Portugal en tant qu’étranger](/fr/guides/acheter-au-portugal-en-tant-qu-etranger).
- **Copropriétés et résidences touristiques** : assemblées, charges, travaux et location de courte durée. Voir [problèmes de copropriété](/fr/guides/problemes-de-copropriete-au-portugal).
- **Successions et terres de l’intérieur** : acte de notoriété, partage et inscription des terrains. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).
- **Famille et travail** : divorce, autorité parentale, contrats et licenciements.

## Situations fréquentes dans la commune de Loulé
- **Achats de plus d’un million d’euros** : à ces montants, les droits de mutation (IMT) sont perçus à un taux unique et le budget change beaucoup (voir [frais d’achat immobilier](/fr/guides/frais-d-achat-immobilier-portugal)).
- **Acheteurs non résidents fiscaux** : le [taux d’IMT de 7,5 %](/fr/guides/imt-non-residents) peut s’appliquer.
- **Location de courte durée à Quarteira et Vilamoura** : vérifier l’enregistrement et les règles municipales avant d’acheter.
- **Villas avec piscine, annexes ou extensions** non couvertes par le permis (voir [vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier)).
- **Testament des étrangers vivant en Algarve** (voir [testament pour les étrangers](/fr/guides/testament-pour-etrangers-au-portugal)).

## Tribunaux et administrations
Loulé dispose d’un tribunal local civil et d’un tribunal de l’exécution du ressort judiciaire de Faro, ainsi que d’un centre des impôts et de bureaux du registre. Les affaires familiales, prud’homales et de valeur élevée relèvent des tribunaux spécialisés et centraux du ressort.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$t$, $t$[{"q": "Avez-vous un cabinet à Loulé ?", "a": "Non. Le cabinet se trouve à Albufeira, la commune voisine. La première consultation peut avoir lieu au cabinet à Albufeira ou par visioconférence."}, {"q": "Parlez-vous français ?", "a": "Oui. Les consultations peuvent avoir lieu en français, en anglais ou en portugais, ce qui est fréquent avec les propriétaires de Vilamoura et d’Almancil."}]$t$::jsonb),
  ($t$lagoa$t$, 'fr', $t$lagoa$t$, $t$Avocate à Lagoa$t$, $t$Avocate à Lagoa · Carvoeiro, Ferragudo et Porches$t$, $t$Avocate pour les résidents et propriétaires à Lagoa : Carvoeiro, Ferragudo, Porches et Estômbar. Immobilier, location courte durée, entreprises et famille.$t$, $t$Avocats · Lagoa, Algarve$t$, $t$Une avocate pour ceux qui vivent ou ont une maison dans la commune de Lagoa$t$, $t$Nous accompagnons des clients de la commune de Lagoa depuis notre cabinet d’Albufeira. Avec Carvoeiro, Ferragudo et Porches, c’est une zone de villas, de tourisme et de propriétaires étrangers ; avec Estômbar et Parchal, elle compte aussi des commerces et des petites entreprises. Nous recevons en français, en anglais et en portugais, au cabinet ou par visioconférence.$t$, $t$## Comment nous pouvons vous aider
- **Villas et appartements** : achat, vente et vérification des permis, piscines et annexes. Voir [droit immobilier](/fr/services/droit-immobilier).
- **Location de courte durée (alojamento local)** : enregistrement, règles municipales, copropriété et achat de biens déjà enregistrés.
- **Propriétaires étrangers** : NIF, procuration, impôts des non-résidents, testament et succession.
- **Entreprises** : création de sociétés, contrats, recouvrement et déclaration de créances en cas d’insolvabilité. Voir [droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).
- **Famille et travail** : divorce, autorité parentale, contrats et licenciements.

## Situations fréquentes dans la commune de Lagoa
- **Villas à Carvoeiro et Porches avec des travaux non autorisés** : vérifiez le permis et la fiche fiscale avant d’avancer (voir [acheter une maison en Algarve](/fr/guides/acheter-une-maison-en-algarve)).
- **Acheter un logement déjà enregistré en location de courte durée** : l’enregistrement et les règles municipales doivent être vérifiés avant le compromis.
- **Propriétaires vivant à l’étranger** qui doivent vendre, louer ou régler une succession sans se déplacer (voir [succession des étrangers](/fr/guides/succession-des-etrangers-au-portugal)).
- **Entreprises dont les clients ne paient pas**, ou cessent de payer pour cause d’insolvabilité.

## Tribunaux et administrations
Lagoa accueille le tribunal de commerce du ressort judiciaire de Faro, compétent pour les insolvabilités et les affaires de sociétés. Les affaires pénales et familiales des habitants de la commune relèvent des tribunaux de Portimão.

## Un accompagnement à distance
Le cabinet se trouve dans le centre d’Albufeira, Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I. La première consultation peut avoir lieu au cabinet, sur rendez-vous, ou par visioconférence. Documents, procurations et signatures se traitent en grande partie sans déplacement, et nous accompagnons le client devant les tribunaux et les administrations chaque fois que le dossier l’exige. Avant de commencer, vous recevez une proposition d’honoraires claire.$t$, $t$[{"q": "Avez-vous un cabinet à Lagoa ?", "a": "Non. Le cabinet se trouve à Albufeira. La première consultation peut avoir lieu au cabinet à Albufeira ou par visioconférence."}, {"q": "Puis-je vendre ma maison à Carvoeiro sans venir au Portugal ?", "a": "Oui. Avec une procuration, l’avocate peut s’occuper des documents, du compromis et de l’acte de vente en votre nom."}]$t$::jsonb),
  ($t$vender-casa-herdada$t$, 'fr', $t$vendre-une-maison-heritee-au-portugal$t$, $t$Vendre une maison héritée$t$, $t$Vendre une maison héritée au Portugal : héritiers, partage, impôts$t$, $t$Vendre une maison héritée au Portugal : acte de notoriété, inscription au registre, vente par tous les héritiers ou après partage, droit de timbre et plus-value.$t$, $t$Guide · Droit immobilier$t$, $t$Vendre une maison héritée au Portugal : héritiers, partage et impôts$t$, $t$Pour vendre une maison héritée au Portugal, il faut d’abord l’acte de notoriété (habilitação de herdeiros) et l’inscription de la maison au nom des héritiers. La vente peut être faite par tous les héritiers ensemble, avant le partage, ou par celui qui reçoit la maison après le partage. La vente peut donner lieu à un impôt sur la plus-value, calculée à partir de la valeur retenue au moment de la succession.$t$, $t$## Étapes
1. **Acte de notoriété** : établit qui sont les héritiers (chez un notaire ou dans un bureau du registre).
2. **Déclaration à l’administration fiscale** : le décès et les biens sont déclarés pour le droit de timbre, avant la fin du troisième mois suivant celui du décès.
3. **Inscription** : la maison est inscrite au nom des héritiers.
4. **Vente** : par tous les héritiers ensemble, ou après le partage, par celui qui reçoit le bien.

## Droit de timbre sur la succession
Les successions sont soumises à un droit de timbre de 10 %, mais le conjoint, les enfants, les petits-enfants et les parents sont exonérés. Les autres héritiers (frères et sœurs, neveux et nièces, autres) le paient (voir [droits de succession au Portugal](/fr/guides/droits-de-succession-au-portugal)).

## Impôt sur la vente
Si la maison est vendue plus cher que la valeur retenue dans la succession, la plus-value est soumise à l’impôt sur le revenu. Dans certains cas, l’imposition peut être réduite ou exclue, par exemple en cas de réinvestissement dans une résidence principale.

## Quand les héritiers ne s’entendent pas
À défaut d’accord, le partage se fait par une procédure d’inventaire. Elle est plus longue : une négociation bien menée vaut donc souvent la peine.

## Héritiers vivant à l’étranger
C’est une situation fréquente en Algarve. Avec une procuration, l’avocate peut représenter les héritiers à chaque étape. Voir [succession des étrangers](/fr/guides/succession-des-etrangers-au-portugal) et [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Un héritier peut-il vendre sa part seul ?", "a": "Il peut vendre son droit dans la succession, mais les autres héritiers ont en principe un droit de préemption. Vendre la maison entière exige l’accord de tous."}]$t$::jsonb),
  ($t$problemas-condominio$t$, 'fr', $t$problemes-de-copropriete-au-portugal$t$, $t$Problèmes de copropriété$t$, $t$Problèmes de copropriété au Portugal : travaux, dettes, assemblées$t$, $t$Charges impayées, travaux sur les parties communes, décisions de l’assemblée et conflits de voisinage au Portugal : vos droits et comment réagir.$t$, $t$Guide · Droit immobilier$t$, $t$Problèmes de copropriété au Portugal : travaux, dettes et assemblées$t$, $t$Au Portugal, la copropriété décide en assemblée des parties communes et des dépenses, et chaque copropriétaire contribue au prorata de sa quote-part (permilagem). Lorsqu’un copropriétaire ne paie pas, le procès-verbal qui approuve les contributions permet de les recouvrer. Celui qui conteste une décision peut l’attaquer, dans des délais courts.$t$, $t$## Charges impayées
- Le procès-verbal qui fixe les charges et les montants dus peut être utilisé directement dans une procédure d’exécution contre le copropriétaire débiteur.
- Lors de la vente d’un lot, le vendeur doit présenter à l’acte une attestation du syndic indiquant les dettes envers la copropriété. L’acheteur doit la vérifier ([vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier)).

## Travaux
- Les travaux d’entretien des parties communes sont décidés en assemblée et payés par tous.
- Les travaux d’amélioration exigent des majorités qualifiées.
- Les travaux dans un lot qui touchent la structure, la façade ou la ligne architecturale de l’immeuble nécessitent une autorisation.

## Assemblées et contestation
Une décision contraire à la loi ou au règlement peut être contestée. Les délais pour demander une nouvelle assemblée ou saisir le tribunal sont courts et courent à partir de la décision ou de sa communication.

## Conflits de voisinage et location de courte durée
Bruit, infiltrations venant d’un autre lot ou mauvaise utilisation des parties communes se règlent d’abord par le dialogue et le syndic, puis, si nécessaire, devant le tribunal. Sur la location de courte durée dans l’immeuble, voir [location de courte durée à Albufeira](/fr/guides/location-courte-duree-albufeira).

## Propriétaires vivant à l’étranger
De nombreux propriétaires des résidences de l’Algarve ne vivent pas au Portugal. Un avocat peut vous représenter aux assemblées par procuration, vérifier les comptes et agir en votre nom.$t$, $t$[{"q": "J’ai acheté un lot avec des charges impayées. Qui paie ?", "a": "Cela dépend de la date d’exigibilité des dettes et de l’attestation présentée lors de l’acte. C’est une situation à analyser avec les documents de l’achat."}]$t$::jsonb),
  ($t$contrato-de-arrendamento$t$, 'fr', $t$bail-d-habitation-au-portugal$t$, $t$Le bail d’habitation$t$, $t$Bail d’habitation au Portugal : contenu et déclaration fiscale$t$, $t$Ce que doit contenir un bail d’habitation au Portugal, durée, garanties, et comment le bailleur déclare le bail à l’administration fiscale et paie le droit de timbre.$t$, $t$Guide · Droit immobilier$t$, $t$Le bail d’habitation au Portugal : contenu et déclaration$t$, $t$Au Portugal, le bail doit être écrit et doit identifier les parties, le logement, le loyer, la durée, les garanties et les règles d’utilisation. Le bailleur doit déclarer le bail à l’administration fiscale et payer un droit de timbre égal à 10 % d’un loyer mensuel. Un contrat bien rédigé est la meilleure protection, pour le bailleur comme pour le locataire.$t$, $t$## Ce que doit contenir le bail
- Identification du bailleur, du locataire et du logement (y compris le permis d’habiter).
- Montant du loyer, modalités et date de paiement, et règles de révision.
- Durée du bail et règles de renouvellement et de congé.
- Dépôt de garantie ou autres garanties, comme une caution.
- Qui paie les charges de copropriété, les travaux et les consommations.
- Règles sur les animaux, la sous-location et la location de courte durée, le cas échéant.

## Durée
Pour la location d’une résidence permanente, la loi fixe une durée minimale, sauf pour les contrats à finalité temporaire (par exemple, travail ou études temporaires). Il existe aussi des règles sur le renouvellement et le préavis de chaque partie.

## Déclaration à l’administration fiscale
Le bailleur déclare le début du bail sur le Portal das Finanças et paie le droit de timbre. Cette déclaration est aussi nécessaire pour recourir à la procédure spéciale d’expulsion, si un jour c’est nécessaire.

## Impôt sur les loyers
Les loyers sont des revenus imposables au Portugal, y compris pour les bailleurs non résidents. Les taux dépendent de la durée du bail et du régime choisi.

## Quand consulter une avocate
Pour rédiger des contrats particuliers (meublé, locataires ou bailleurs étrangers, durées courtes, cautions) ou lorsqu’un problème survient en cours de bail. Voir [droit immobilier](/fr/services/droit-immobilier).$t$, $t$[{"q": "Puis-je louer un logement sans contrat écrit ?", "a": "Vous ne devriez pas. La loi exige un écrit, et l’absence de contrat déclaré à l’administration fiscale pénalise surtout le bailleur, qui perd des moyens rapides de réagir aux impayés."}]$t$::jsonb),
  ($t$imposto-do-selo-na-heranca$t$, 'fr', $t$droits-de-succession-au-portugal$t$, $t$Droits de succession au Portugal$t$, $t$Droits de succession au Portugal : droit de timbre de 10 %$t$, $t$Droits de succession au Portugal en 2026 : droit de timbre de 10 %, exonération du conjoint, partenaire, enfants et parents, valeur des biens et paiement.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Droits de succession au Portugal : qui paie 10 % et qui est exonéré$t$, $t$Le Portugal n’a pas d’impôt sur les successions à proprement parler : les successions sont soumises à un droit de timbre de 10 % sur la valeur des biens reçus. Le conjoint, le partenaire de fait, les enfants, petits-enfants et autres descendants, ainsi que les parents et grands-parents, sont exonérés. Les frères et sœurs, neveux et nièces, oncles et tantes et les personnes sans lien de parenté paient, par exemple. L’exonération ne dispense pas de déclarer le décès à l’administration fiscale.$t$, $t$## Qui paie et qui est exonéré
- **Exonérés** : conjoint, partenaire de fait, descendants (enfants, petits-enfants) et ascendants (parents, grands-parents).
- **Paient 10 %** : frères et sœurs, neveux et nièces, oncles et tantes, cousins, beaux-enfants et toute autre personne ou entité qui reçoit des biens.
- Il existe d’autres exonérations, par exemple pour certains biens d’usage personnel ou domestique.

## Sur quelle valeur
- **Immobilier** : la valeur fiscale (valor patrimonial tributário) qui figure sur la fiche fiscale du bien, et non la valeur de marché.
- **Dépôts et placements** : le solde à la date du décès.
- **Parts de sociétés, véhicules et autres biens** : selon leurs propres règles d’évaluation.
- Les dettes et charges de la succession sont déduites.

## Calcul et paiement
L’impôt est liquidé par l’administration fiscale à partir de la déclaration du décès (formulaire Modelo 1 du droit de timbre), que l’administrateur de la succession (cabeça de casal) doit déposer avant la fin du troisième mois suivant celui du décès. Chaque héritier non exonéré paie sur sa part. Les montants élevés peuvent être payés en plusieurs fois.

## Exemple
Une tante laisse à deux neveux une maison d’une valeur fiscale de 120 000 € et 30 000 € de dépôts, sans dettes. Chaque neveu reçoit 75 000 € et paie 7 500 € de droit de timbre.

## Héritiers étrangers et biens au Portugal
Le droit de timbre portugais s’applique aux biens situés au Portugal, quelle que soit la nationalité du défunt ou des héritiers. Le pays de résidence des héritiers peut aussi imposer la succession ; c’est notamment le cas de la France pour les héritiers qui y résident. Voir [succession des étrangers](/fr/guides/succession-des-etrangers-au-portugal).

## Après la succession
En cas de vente d’un bien hérité, un impôt sur la plus-value peut être dû (voir [vendre une maison héritée](/fr/guides/vendre-une-maison-heritee-au-portugal)). Anticiper, par exemple avec un [testament](/fr/guides/faire-un-testament-au-portugal), peut faire la différence. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Les enfants paient-ils des droits sur la succession de leurs parents au Portugal ?", "a": "Non. Les enfants sont exonérés du droit de timbre de 10 % sur les successions. Ils doivent toutefois figurer dans la déclaration à l’administration fiscale."}, {"q": "L’assurance-vie fait-elle partie de la succession ?", "a": "En règle générale, non : le capital de l’assurance-vie est versé directement aux bénéficiaires désignés dans le contrat, en dehors du partage. Il est utile de vérifier les conditions du contrat."}]$t$::jsonb),
  ($t$fazer-testamento$t$, 'fr', $t$faire-un-testament-au-portugal$t$, $t$Faire un testament au Portugal$t$, $t$Faire un testament au Portugal : formes, coûts et contenu$t$, $t$Faire un testament au Portugal : testament authentique ou mystique, ce que l’on peut décider ou non, coût chez le notaire, révocation et erreurs à éviter.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Faire un testament au Portugal : formes, coûts et contenu$t$, $t$Au Portugal, le testament se fait en général devant un notaire, sous forme authentique ou mystique. Il permet de léguer la quotité disponible à qui l’on veut, d’attribuer des biens précis à chaque héritier, de désigner un exécuteur testamentaire et un tuteur pour les enfants mineurs. Il ne permet pas de priver le conjoint, les enfants ou les parents de leur réserve. Il peut être modifié ou révoqué à tout moment.$t$, $t$## Les formes de testament
- **Testament authentique (público)** : rédigé par le notaire à partir de vos déclarations, en présence de deux témoins, et conservé à l’étude. C’est le plus courant et le plus sûr.
- **Testament mystique (cerrado)** : écrit et signé par vous (ou par une autre personne à votre demande) et approuvé par le notaire. Vous pouvez le garder ou le déposer.
- Un écrit fait à la main et conservé chez soi, sans notaire, n’est pas un testament valable en droit portugais.
- Le testament conjoint de deux personnes dans un même acte n’est pas admis par la loi portugaise.

## Ce que vous pouvez décider
- Léguer la quotité disponible à des proches, un partenaire, des amis ou des institutions.
- Indiquer quels biens reviennent à chaque héritier, pour faciliter le partage.
- Laisser l’usufruit de biens au conjoint ou au partenaire.
- Désigner un exécuteur testamentaire.
- Désigner un tuteur pour les enfants mineurs.

## La réserve
La loi portugaise réserve une part minimale de la succession au conjoint, aux enfants et aux parents. Avec un conjoint et des enfants, la réserve est de deux tiers et la quotité disponible d’un tiers. Les règles diffèrent de celles du droit français, notamment sur la place du conjoint. Les étrangers peuvent, dans certains cas, choisir la loi de leur nationalité (voir [testament pour les étrangers](/fr/guides/testament-pour-etrangers-au-portugal)).

## Coût et enregistrement
Les honoraires sont libres et varient d’un notaire à l’autre. Le testament est inscrit dans un registre central, que les héritiers consultent après le décès.

## Erreurs à éviter
- Laisser à un enfant plus que la quotité disponible ne le permet : les autres peuvent demander la réduction.
- Oublier les biens situés à l’étranger ou la loi applicable si vous êtes étranger.
- Ne pas mettre à jour le testament après un divorce, un mariage ou une naissance.

## Quand consulter une avocate
Avant d’aller chez le notaire, pour préparer un testament conforme à la loi et qui évite les conflits entre héritiers. Nous recevons en français, en anglais et en portugais. Voir [droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Puis-je modifier mon testament plus tard ?", "a": "Oui. Le testament peut être révoqué ou modifié à tout moment par un nouveau testament. En règle générale, le plus récent prévaut dans la mesure où il est incompatible avec le précédent."}, {"q": "Mon testament français est-il valable au Portugal ?", "a": "Souvent oui, s’il respecte les règles de forme du pays où il a été établi. Un testament portugais pour vos biens au Portugal, articulé avec votre testament français, est en général plus simple pour vos héritiers."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
