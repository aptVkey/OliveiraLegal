-- Traduções EN e FR (rascunho) dos 15 guias de Comercial e Societário (0055).
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$abrir-empresa-em-portugal$t$, 'en', $t$setting-up-a-company-in-portugal$t$, $t$Setting up a company in Portugal$t$, $t$Setting Up a Company in Portugal: Steps, Costs and Obligations$t$, $t$How to set up a company in Portugal: choosing the legal form, Empresa na Hora or online, share capital, tax registration, Social Security, beneficial owners and licences.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Setting up a company in Portugal: step by step$t$, $t$In Portugal, a company can be incorporated in a single day, through Empresa na Hora (€360) or Empresa Online (€220 with pre-approved articles). Before that, you need to choose the legal form, the name and the business purpose. Afterwards, there are obligations you cannot miss: registering the start of activity with the Tax Authority, appointing a certified accountant, Social Security, the beneficial owner register and, depending on the activity, municipal licences.$t$, $t$## 1. Choose the legal form
Sole trader, single-member private limited company or private limited company (Lda). The choice determines liability for debts and how you are taxed. See [Lda, single-member company or sole trader](/en/guides/lda-sole-trader-or-single-member-company-portugal).

## 2. Name, purpose and shareholders
- **Company name (firma):** it can be chosen from a bank of pre-approved names or requested from the National Register of Legal Persons. The company name does not protect the name as a trademark (see [trademark registration](/en/guides/trademark-registration-portugal)).
- **Purpose:** a description of the activities and their activity codes (CAE).
- **Shareholders and quotas:** who comes in, with how much, and who is manager. With more than one shareholder, a [shareholders’ agreement](/en/guides/shareholders-agreement-portugal) is advisable.

## 3. Incorporate the company
- **Empresa na Hora:** at a registry desk, with pre-approved articles, for €360.
- **Empresa Online:** online, with a Portuguese Citizen Card or digital certificate, for €220 with pre-approved articles or €360 with your own articles.
- **Share capital:** freely set, with a minimum of €1 per quota. Cash contributions can be made by the end of the first financial year.

## 4. After incorporation
- Register the start of activity with the Tax Authority and appoint a certified accountant.
- Register the company and its managers with Social Security.
- File the beneficial owner declaration within 30 days, and confirm it every year.
- Open a bank account in the company’s name.

## 5. Licences and premises
Restaurants, shops, short-term rentals and other activities need prior notification or a licence from the municipality. If you are renting or buying premises with a business already running, see [buying a restaurant or shop](/en/guides/buying-a-restaurant-or-shop-in-portugal).

## Foreigners
Non-residents need a Portuguese tax number (NIF) and, in some cases, a tax representative. See [a company in Portugal for foreigners](/en/guides/company-in-portugal-for-foreigners).

## When to speak to a lawyer
Before signing the articles of association and whenever there are several shareholders, property or foreign investment. See [do I need a business lawyer?](/en/guides/business-lawyer-portugal) and the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "How much does it cost to set up a company in Portugal?", "a": "With Empresa Online, €220 with pre-approved articles or €360 with your own; with Empresa na Hora, €360. On top of this come the certified accountant and, where relevant, licences and legal fees."}, {"q": "What is the minimum share capital for a private limited company?", "a": "Capital is freely set, with a minimum of €1 per quota. Even so, very low capital may inspire little confidence in banks, landlords and suppliers."}]$t$::jsonb),
  ($t$lda-unipessoal-ou-empresario-em-nome-individual$t$, 'en', $t$lda-sole-trader-or-single-member-company-portugal$t$, $t$Lda, single-member company or sole trader$t$, $t$Lda, Single-Member Company or Sole Trader in Portugal$t$, $t$Differences between a sole trader, a single-member company and an Lda in Portugal: liability for debts, income tax or corporate tax, accounting, costs and shareholders.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Lda, single-member company or sole trader?$t$, $t$The key difference is liability for debts. A sole trader (empresário em nome individual) is liable with all their personal assets. In a single-member company or an Lda, as a rule, only the company’s assets are at stake. Taxation also changes: a sole trader pays personal income tax (IRS); companies pay corporate tax (IRC), which in 2026 is 19%, with a 15% rate on the first €50,000 of profit for SMEs.$t$, $t$## Sole trader
- Set up by registering the start of activity with the Tax Authority, with no incorporation costs.
- Liable for business debts with personal assets and, in some cases, the couple’s joint assets.
- Pays IRS on business income, under the simplified regime or with organised accounts.
- Suitable for small, low-risk activities.

## Single-member private limited company (sociedade unipessoal por quotas)
- A single shareholder, who may be an individual or another company.
- Liability is, as a rule, limited to the company’s assets.
- Pays IRC and must keep organised accounts.
- Suitable for those who want to separate personal assets from the business without having partners.

## Private limited company (Lda)
- Two or more shareholders, each with a quota.
- Limited liability, IRC and organised accounts, as in the single-member company.
- The rules between shareholders are set in the articles and, ideally, in a [shareholders’ agreement](/en/guides/shareholders-agreement-portugal).

## Public limited company (SA)
Designed for larger projects: as a rule, it requires five shareholders and minimum capital of €50,000.

## Limited liability has limits
- Banks often ask shareholders for personal guarantees.
- Managers may be liable for tax and Social Security debts. See [company director liability](/en/guides/company-director-liability-portugal).

## How to decide
Weigh up the risk of the activity, expected profit, whether you want partners or investors and accounting costs. It often pays to start with one form and change later. See [setting up a company in Portugal](/en/guides/setting-up-a-company-in-portugal) and, if you do not live in Portugal, [a company in Portugal for foreigners](/en/guides/company-in-portugal-for-foreigners).$t$, $t$[{"q": "Is it better to pay IRS or IRC?", "a": "It depends on profit and on how you take money out of the business. With low profits, IRS under the simplified regime may be better; with higher profits, a company is usually more efficient. Run the numbers with your accountant."}, {"q": "Can I switch from sole trader to a company?", "a": "Yes. You can set up a company and transfer the business to it, including the establishment, contracts and employees, with some tax care on the transfer."}]$t$::jsonb),
  ($t$abrir-empresa-em-portugal-estrangeiro$t$, 'en', $t$company-in-portugal-for-foreigners$t$, $t$A company in Portugal for foreigners$t$, $t$Setting Up a Company in Portugal as a Foreigner: NIF and Visas$t$, $t$How a foreigner sets up a company in Portugal: NIF, tax representative, a foreign company as shareholder, beneficial owner, bank account and residence.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Setting up a company in Portugal as a foreigner$t$, $t$A foreigner can be a shareholder and manager of a Portuguese company on the same terms as a Portuguese citizen. The first step is to obtain a Portuguese tax number (NIF); those living outside the European Union usually need a tax representative. After that, the company is incorporated like any other. Living and working in Portugal is a separate matter: for non-EU citizens, it requires its own residence permit.$t$, $t$## Before incorporation
- **A NIF** for each shareholder and manager, requested from the Tax Authority, in person or through a representative.
- **A tax representative**, usually mandatory for those living outside the European Union.
- **Valid identity documents** and, where they are foreign, possibly translated.

## A foreign company as shareholder
This is possible. You need a certificate from the foreign company’s commercial register, apostilled and translated, and identification of whoever represents it. The foreign company also needs a Portuguese NIF.

## Beneficial owner
The individual who ultimately controls the company must be declared, even when the shareholder is a foreign structure. The declaration is filed within 30 days of incorporation and confirmed every year.

## Bank account
Banks apply anti-money-laundering rules and normally ask for proof of the source of funds, the business plan and the beneficial owners. Prepare these documents in advance.

## Residence and work
- EU citizens can live and work in Portugal by registering their residence.
- Citizens of other countries need a visa and a residence permit, for example as entrepreneurs or for independent professional activity. Owning a company does not, in itself, give a right of residence.

## Tax
The company pays corporate tax (IRC) in Portugal. Dividends paid to shareholders abroad may benefit from double taxation treaties. Plan this with an accountant before you start.

## See also
[Setting up a company in Portugal](/en/guides/setting-up-a-company-in-portugal) and [Lda, single-member company or sole trader](/en/guides/lda-sole-trader-or-single-member-company-portugal). We advise in Portuguese, English and French.$t$, $t$[{"q": "Do I need to live in Portugal to own a Portuguese company?", "a": "No. You can be a shareholder and manager from abroad. You need a NIF and, if you live outside the European Union, usually a tax representative."}, {"q": "Does owning a company in Portugal give me the right to live here?", "a": "Not automatically. Non-EU citizens need a visa and a residence permit, which have their own requirements."}]$t$::jsonb),
  ($t$acordo-parassocial$t$, 'en', $t$shareholders-agreement-portugal$t$, $t$Shareholders’ agreement$t$, $t$Shareholders’ Agreement in Portugal: What It Should Cover$t$, $t$What a shareholders’ agreement is in Portugal and what to include: management, key decisions, shareholders joining and leaving, pre-emption, deadlocks and non-compete.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Shareholders’ agreement: the rules between shareholders$t$, $t$The articles of association are public and govern the company. A shareholders’ agreement (acordo parassocial) is a private contract between the shareholders that complements the articles: it sets out who decides what, how deadlocks are resolved, what happens if a shareholder wants to leave or dies and how much their quota is worth. It is the document that best prevents disputes between shareholders, and it is far cheaper to do it at the start than to argue later.$t$, $t$## What it usually covers
- **Management:** who is manager, how they are chosen and how they are replaced.
- **Decisions requiring unanimity or a qualified majority**, such as selling assets, taking on loans or admitting new shareholders.
- **Contributions and funding:** who puts in money, when and on what terms.
- **Profit distribution:** dividend and reinvestment policy.
- **Non-compete and each shareholder’s commitment** to the business.

## Shareholders leaving
- **Pre-emption rights** on the sale of quotas (see [transfer of shares](/en/guides/transfer-of-shares-lda-portugal)).
- **Drag-along** and **tag-along** rights, for a sale of the company to third parties.
- **Call and put options** if a shareholder leaves, becomes incapacitated, divorces or dies.
- **A valuation formula** for the quota, to avoid arguments over price.

## Deadlocks
In a company with two 50% shareholders, a disagreement can paralyse the business. The agreement can provide for mediation, a casting vote, an independent third party or a buy-sell mechanism between shareholders.

## Legal effect
The agreement binds the shareholders among themselves but, as a rule, cannot be relied on against the company to invalidate resolutions. That is why the most important rules should also appear in the articles of association.

## When there is already a dispute
If the conflict already exists, see [shareholder disputes](/en/guides/shareholder-disputes-portugal).

## When to speak to a lawyer
When the company is set up or when a new shareholder or investor comes in. See the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "Does the shareholders’ agreement have to be registered?", "a": "No. It is a private contract between the shareholders and is not public, unlike the articles of association, which are filed with the commercial register."}, {"q": "Is a shareholders’ agreement worth it for a small company?", "a": "Yes, especially with two 50% shareholders or between relatives and friends. These are the companies where a deadlock or a shareholder leaving most easily paralyses the business."}]$t$::jsonb),
  ($t$trespasse-de-estabelecimento$t$, 'en', $t$buying-a-restaurant-or-shop-in-portugal$t$, $t$Buying a restaurant or shop (trespasse)$t$, $t$Buying a Restaurant or Shop in Portugal: Trespasse Explained$t$, $t$How the transfer of a business (trespasse) works in Portugal: written form, landlord notice and pre-emption, employees, licences and debts before you pay a deposit.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Trespasse: buying or selling a restaurant or shop$t$, $t$A trespasse is the transfer of a commercial establishment as a whole: the leased premises, the equipment, the goodwill and, as a rule, the employees. It does not need the landlord’s consent, but it must be done in writing and notified to the landlord within 15 days. If the trespasse is a sale, the landlord has a right of pre-emption unless the lease excludes it. In the Algarve, it is the most common way to buy a restaurant, bar or shop that is already trading.$t$, $t$## Trespasse or share transfer?
- **Trespasse:** you buy the establishment. The selling company’s debts, as a rule, stay with it.
- **Share transfer:** you buy the company that owns the business, with everything it has and owes. See [transfer of shares](/en/guides/transfer-of-shares-lda-portugal).

## The lease
- The lease passes to the buyer without the landlord’s consent.
- The trespasse must be notified to the landlord within 15 days.
- On a sale, the landlord has a right of pre-emption: they can take the establishment at the same price, unless agreed otherwise.
- Check the rent, the term and the renewal conditions of the lease.

## Employees
Employment contracts pass automatically to the buyer, with seniority. The seller remains jointly liable, for a period, for debts to employees that fell due before the transfer. Ask for the list of employees, salaries and any amounts owed.

## What to check before signing
- Licences: the prior notification or licence to use the premises for that activity.
- Debts for rent, suppliers, the Tax Authority and Social Security.
- Equipment: what is included, whether it is paid for and whether there are rental or leasing contracts.
- Actual turnover over recent years.

## Form
A trespasse must be in writing. A full contract is advisable, with an inventory, price, seller’s warranties and a non-compete clause for the area.

## When to speak to a lawyer
Before paying any deposit. See the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area and, to negotiate the lease and other contracts, [commercial contracts](/en/guides/commercial-contracts-portugal).$t$, $t$[{"q": "Do I need the landlord’s consent for a trespasse?", "a": "No. But the trespasse must be notified to the landlord within 15 days and, if it is a sale, the landlord has a right of pre-emption unless agreed otherwise."}, {"q": "Do the restaurant’s debts pass to the buyer?", "a": "In a trespasse, as a rule, debts to suppliers, the Tax Authority and Social Security stay with the selling company. Debts to employees and employment contracts follow their own rules, so check them beforehand."}]$t$::jsonb),
  ($t$cessao-de-quotas$t$, 'en', $t$transfer-of-shares-lda-portugal$t$, $t$Transfer of shares$t$, $t$Transfer of Shares in a Portuguese Lda: Selling or Buying a Quota$t$, $t$How a transfer of quotas works in Portugal: written form, company consent, pre-emption rights, registration, property transfer tax and due diligence.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Transfer of shares: selling or buying part of an Lda$t$, $t$A transfer of quotas (cessão de quotas) is the sale of a holding in a Portuguese private limited company. It is done by written document, without a notarial deed, and must be registered with the commercial register within two months. As a rule, a transfer to third parties needs the company’s consent, unless it is to a spouse, parents, children or other shareholders. Whoever buys a quota buys part of the company with everything it has and owes.$t$, $t$## Steps
- **Check the articles and the [shareholders’ agreement](/en/guides/shareholders-agreement-portugal)**, which may give the other shareholders pre-emption rights or limit sales.
- **The company’s consent**, where required, given by shareholders’ resolution.
- **The transfer contract**, in writing, with the price and warranties.
- **Commercial registration**, within two months, and notice to the company.
- If the buyer becomes manager, their appointment and registration.

## Buying a company: what to check
- Accounts for recent years and the position with the Tax Authority and Social Security.
- Debts to banks, suppliers and employees, and court cases.
- Key contracts, such as the lease of the premises, and licences.
- Seller’s warranties: a clause obliging the seller to pay earlier debts that only come to light later.

## Tax
- The seller may have capital gains, taxed under IRS or IRC.
- If the company owns property and the buyer ends up with 75% or more of the capital, property transfer tax (IMT) may be due.

## Trespasse as an alternative
If the aim is to buy only the business, without the company and its history, a [trespasse](/en/guides/buying-a-restaurant-or-shop-in-portugal) may be safer.

## When to speak to a lawyer
Before signing and, above all, before paying. See the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "Does a transfer of quotas require a notarial deed?", "a": "No. A written document is enough, but the transfer must be registered with the commercial register within two months."}, {"q": "Can the other shareholders block the sale of my quota?", "a": "As a rule, a sale to third parties needs the company’s consent, and the articles or shareholders’ agreement may give the other shareholders pre-emption rights. A sale to a spouse, parents, children or other shareholders is, as a rule, free."}]$t$::jsonb),
  ($t$contratos-comerciais$t$, 'en', $t$commercial-contracts-portugal$t$, $t$Commercial contracts$t$, $t$Commercial Contracts in Portugal: Key Clauses to Protect Your Business$t$, $t$Clauses to include in a commercial contract in Portugal: scope, price, payment terms, penalties, liability, confidentiality, termination, governing law and courts.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Commercial contracts: what must not be missing$t$, $t$Most disputes between businesses arise from vague or non-existent contracts. A good commercial contract sets out clearly what is being bought or provided, the price and payment terms, what happens in case of delay or breach, who is liable for damage and how the relationship ends. Supply, distribution, service and commercial lease agreements are the most common for small businesses.$t$, $t$## Essential clauses
- **Parties and scope:** who is contracting and what is included, in the necessary detail.
- **Price and payment:** amounts, invoicing, deadlines and late-payment interest.
- **Delivery or performance deadlines**, and what happens if they are missed.
- **Penalty clause:** an amount agreed in advance for breach.
- **Limitation of liability**, within what the law allows.
- **Confidentiality** and data protection.
- **Term, renewal and termination**, with notice periods.
- **Governing law and competent court**, or arbitration.

## Standard terms
When a business uses the same terms for all customers, the rules on standard contract terms apply: they must be communicated and explained, and some clauses are prohibited. If they are poorly communicated, they may not apply.

## Payment terms between businesses
In commercial transactions, there are maximum payment terms and commercial late-payment interest. In case of delay, the creditor is entitled to minimum compensation of €40 per invoice for collection costs. See [debt collection](/en/guides/debt-collection-portugal).

## Commercial leases
Leases of shops, restaurants and offices have their own rules: term, rent, works, transfer by [trespasse](/en/guides/buying-a-restaurant-or-shop-in-portugal) and the landlord’s rights. Negotiating the lease well is often decisive for the business.

## When to speak to a lawyer
Before signing high-value, long-term or exclusive contracts. See the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "Does an agreement by e-mail count as a contract?", "a": "It can, if it shows both parties’ agreement on the essential terms. But it is harder to prove and leaves many questions open, such as deadlines, penalties and liability."}, {"q": "Can I charge interest to a customer who pays late?", "a": "Yes. In transactions between businesses, commercial late-payment interest applies, plus minimum compensation of €40 per invoice for collection costs, even if the contract does not say so."}]$t$::jsonb),
  ($t$cobrar-dividas-a-clientes$t$, 'en', $t$debt-collection-portugal$t$, $t$Debt collection$t$, $t$Debt Collection in Portugal: From Letter to Payment Order and Court$t$, $t$How a business collects overdue invoices in Portugal: formal demand, commercial interest, €40 compensation, payment order, court action and enforcement.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$How to collect debts from customers$t$, $t$An unpaid invoice should be chased early: the longer it waits, the lower the chance of being paid. The usual route is a formal written demand and, if that fails, a payment order (injunção), which is quick and inexpensive and, if not opposed, gives the creditor an enforceable title to seek seizure of assets. In transactions between businesses, the creditor is entitled to commercial late-payment interest and minimum compensation of €40 per invoice for collection costs.$t$, $t$## 1. Organise your evidence
Contract or accepted quote, orders, delivery notes, invoices, e-mails and messages in which the customer acknowledges the debt.

## 2. Formal written demand
A letter, preferably from a lawyer, stating the amount, interest and a deadline to pay. Many debts are settled at this stage, by payment or an instalment plan.

## 3. Payment order (injunção)
For contract debts up to €15,000 and, in commercial transactions, of any amount. It is an online procedure with low court fees. The debtor has a deadline to pay or oppose; without opposition, the creditor obtains an enforceable title. See [payment order](/en/guides/payment-order-injuncao-portugal).

## 4. Court action
When the debt does not fit the payment order procedure or when it is opposed, the case goes to court, where it is decided whether the debt exists and how much it is.

## 5. Enforcement and seizure
With an enforceable title, the creditor applies for seizure of the debtor’s accounts, receivables, salary or assets, through an enforcement agent.

## Interest and costs
- Commercial late-payment interest, at a rate published every six months.
- Minimum compensation of €40 per invoice for collection costs, in transactions between businesses.

## If the debtor is insolvent
You must lodge your claim in the insolvency proceedings, within the deadline set in the judgment. See [company insolvency](/en/guides/company-insolvency-portugal).

## Prevention
Clear contracts, advance payments and guarantees reduce the risk. See [commercial contracts](/en/guides/commercial-contracts-portugal).$t$, $t$[{"q": "How long do I have to collect an invoice?", "a": "It depends on the type of claim. Some claims for supplies to consumers are presumed paid after two years, while others become time-barred after longer periods. It is safest to act within the first months of delay."}, {"q": "Is it worth collecting a small debt?", "a": "Often, yes: the payment order procedure has low costs and, in transactions between businesses, the debtor also pays commercial interest and minimum compensation of €40 per invoice."}]$t$::jsonb),
  ($t$injuncao$t$, 'en', $t$payment-order-injuncao-portugal$t$, $t$Payment order (injunção)$t$, $t$Payment Order (Injunção) in Portugal: Fast, Low-Cost Debt Recovery$t$, $t$How the Portuguese payment order (injunção) works: debts up to €15,000 or commercial transactions, the debtor’s deadline, opposition and enforceable title.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Payment order (injunção): recovering a debt without a long lawsuit$t$, $t$The injunção is a Portuguese procedure that lets a creditor quickly obtain an enforceable title to collect a money debt. It is filed online with the National Payment Order Office (Balcão Nacional de Injunções), for contract debts up to €15,000 and, in commercial transactions between businesses, of any amount. The debtor is notified to pay or oppose; if they do neither, the application becomes enforceable and the creditor can seek seizure of assets.$t$, $t$## When it is used
- Money debts arising from contracts worth up to €15,000.
- Late payment in commercial transactions, with no upper limit.
- It cannot be used to claim damages or obligations other than paying a sum of money.

## How it works
- The creditor files the application, usually through a lawyer or solicitor, and pays a court fee that depends on the amount.
- The debtor is notified to pay or file an opposition within 15 days.
- **No opposition:** the application becomes enforceable and the creditor can move on to enforcement and seizure.
- **Opposition:** the case moves to court, where the debt is decided.

## Advantages
- Speed and low costs when the debtor does not dispute the claim.
- You can claim the principal, interest and, in commercial transactions, minimum compensation of €40 per invoice.

## Points of care
- The debtor’s address must be correct: if notification fails, the process is delayed.
- Claiming amounts that are not owed may lead to a fine.

## Creditors or debtors abroad
Between EU countries, there is the European payment order, with its own rules.

## See also
[Debt collection](/en/guides/debt-collection-portugal) and the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "I have received an injunção. What should I do?", "a": "Read it carefully and count the 15-day deadline. If the debt is owed, pay; if it is not, or the amount is wrong, file an opposition within the deadline. Without a response, the creditor can move on to seizure."}, {"q": "How much does a payment order cost?", "a": "The court fee is low and depends on the amount of the debt. On top of this are the fees of whoever files the application, if the creditor does not file it directly."}]$t$::jsonb),
  ($t$responsabilidade-dos-gerentes$t$, 'en', $t$company-director-liability-portugal$t$, $t$Company director liability$t$, $t$Company Director Liability in Portugal: Tax Debts and Risks$t$, $t$When the manager of a Portuguese Lda is personally liable: tax reversal, Social Security debts, damage to creditors, culpable insolvency and protection.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Manager liability: when the company’s debt becomes yours$t$, $t$Limited liability protects shareholders, but it does not always protect managers (gerentes). The Tax Authority can claim a company’s tax debts from its manager through a procedure called reversão, when the company’s assets are insufficient. The same can happen with Social Security debts. Managers are also liable to the company and its creditors for damage caused by mismanagement, and may be affected if an insolvency is found to be culpable.$t$, $t$## Tax reversal (reversão fiscal)
- It only happens if the company’s assets are insufficient to pay the debt.
- It targets whoever actually managed the company, even if not registered as manager.
- For taxes that fell due during their management, the manager must prove that the failure to pay was not their fault.
- The manager is notified and can challenge the reversal, through a prior hearing and opposition.

## Social Security
Unpaid contributions can also be reversed against managers. Withholding employees’ contributions and not paying them over can also be a crime.

## To the company and creditors
- Managers must act with diligence and loyalty.
- They are liable for damage caused to the company by breaching these duties.
- They are liable to creditors when, through their fault, the company’s assets become insufficient to pay them.

## Culpable insolvency
If an insolvency is found to be culpable, for example because assets were dissipated or insolvency was not filed in time, managers may be disqualified from managing companies and ordered to compensate creditors. See [company insolvency](/en/guides/company-insolvency-portugal).

## How to protect yourself
- Always keep personal and company accounts separate.
- Pay taxes and contributions first, or request payment plans.
- Formally resign as manager and register the resignation when you leave.
- File for insolvency in time when the company cannot pay.

## When to speak to a lawyer
As soon as you receive a reversal notice: the deadlines to respond are short. See [do I need a business lawyer?](/en/guides/business-lawyer-portugal) and the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "I am a manager only on paper. Can I be held liable?", "a": "Tax reversal requires actual management of the company. If you never managed it in practice, you can defend yourself on that basis, but you will have to prove it."}, {"q": "I am no longer a manager. Am I still liable for debts?", "a": "You may be liable for debts relating to the period when you were manager. For later debts, it is important that your resignation was formalised and registered."}]$t$::jsonb),
  ($t$conflito-entre-socios$t$, 'en', $t$shareholder-disputes-portugal$t$, $t$Shareholder disputes$t$, $t$Shareholder Disputes in Portugal: Rights, Deadlocks and Exit$t$, $t$Shareholder disputes in a Portuguese Lda: right to information, challenging resolutions within 30 days, removing the manager, expulsion and selling your quota.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Shareholder disputes: what you can do$t$, $t$Disputes between shareholders are common and can paralyse a business. Portuguese law gives each shareholder tools: the right to information about management, challenging unlawful resolutions, usually within 30 days, removing the manager for just cause and, in some cases, expelling a shareholder or leaving the company. Often the best solution is to negotiate the purchase or sale of quotas.$t$, $t$## Right to information
Each shareholder can ask for true, complete and clear information about management and inspect the company’s books and documents. If information is refused, they can request a court inquiry.

## Challenging resolutions
- Resolutions contrary to the law or the articles can be annulled by the court.
- The deadline for an annulment action is, as a rule, 30 days.
- Some resolutions are void, and nullity can be raised at any time.

## Removing the manager
The shareholders can remove the manager at any time. Without just cause, the company may have to compensate them. With just cause, such as a serious breach of duties, a shareholder can ask the court to remove them.

## Expulsion and exit
- **Expelling a shareholder:** in the cases set out in the articles or when a shareholder’s disloyal or disruptive conduct causes significant harm to the company.
- **Withdrawal:** in the cases set out in the law or the articles, a shareholder can leave and receive the value of their quota.
- **Selling the quota** to another shareholder or a third party (see [transfer of shares](/en/guides/transfer-of-shares-lda-portugal)).

## Total deadlock
When two 50% shareholders cannot agree, it may be necessary to negotiate one of them leaving or, as a last resort, dissolving the company. See [closing a company](/en/guides/closing-a-company-in-portugal).

## Prevention
A [shareholders’ agreement](/en/guides/shareholders-agreement-portugal) with exit and deadlock rules prevents most of these disputes.

## When to speak to a lawyer
Before the general meeting and right after a resolution that harms you, because of the 30-day deadline. See the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "The manager will not give me access to the accounts. What can I do?", "a": "You can request the information in writing and, if refused, apply for a court inquiry into the company. An unjustified refusal may also be just cause to remove the manager."}, {"q": "How long do I have to challenge a resolution?", "a": "As a rule, 30 days for an annulment action, counted from the date of the meeting or from when you learned of the resolution, depending on the case."}]$t$::jsonb),
  ($t$registo-de-marca$t$, 'en', $t$trademark-registration-portugal$t$, $t$Trademark registration$t$, $t$Trademark Registration in Portugal: Protecting Your Business Name$t$, $t$How to register a trademark with INPI in Portugal: company name vs trademark, prior searches, classes, opposition, 10-year term and the EU trademark.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Trademark registration: protecting your business name and logo$t$, $t$Registering a company name does not protect it as a trademark. In Portugal, a trademark is registered with the National Institute of Industrial Property (INPI), for the classes of goods or services in which it will be used, and gives an exclusive right for 10 years, renewable. Before investing in a name, check that there are no earlier identical or similar trademarks, so you do not have to rebrand later.$t$, $t$## Company name, trademark and logo
- **Company name (firma):** the company’s name in the commercial register.
- **Trademark (marca):** the sign that distinguishes goods or services in the market.
- **Logo (logótipo):** the sign that identifies the establishment or business.
These are different registrations, with different protection.

## Steps
- **Prior search** for identical or similar trademarks, in Portugal and the European Union.
- **Online application to INPI**, stating the sign (word, figurative or combined) and the classes of goods and services.
- **Publication and opposition:** once published, third parties can oppose the application, as a rule within two months.
- **Decision**, and the registration is valid for 10 years, renewable indefinitely.

## National or EU trademark
- A Portuguese trademark protects only in Portugal.
- An EU trademark, registered with the EUIPO, protects in all Member States with a single application.
- For other countries, there is international registration.

## If someone copies your trademark
With a registered trademark, you can demand that the use stop, claim compensation and, in the most serious cases, file a criminal complaint. Without registration, defending yourself is much harder.

## When to speak to a lawyer
Before launching the name, designing the logo or opening the business. See [setting up a company in Portugal](/en/guides/setting-up-a-company-in-portugal) and the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "Does registering my company protect the name as a trademark?", "a": "No. The company name and the trademark are separate registrations. To have exclusive rights to the name for your goods or services, you must register the trademark with INPI."}, {"q": "How long does a trademark registration last?", "a": "10 years, renewable indefinitely for equal periods, as long as the trademark continues to be used."}]$t$::jsonb),
  ($t$insolvencia-de-empresa$t$, 'en', $t$company-insolvency-portugal$t$, $t$Company insolvency$t$, $t$Company Insolvency in Portugal: Duty to File, PER and Alternatives$t$, $t$What to do when a company cannot pay its debts in Portugal: the 30-day duty to file, PER, RERE, culpable insolvency and the effects on managers and creditors.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Company insolvency: when and how to act$t$, $t$A company is insolvent when it cannot meet its obligations as they fall due. In that case, Portuguese law requires the company to file for insolvency within 30 days of becoming aware of it. Before that point, there are recovery tools, such as the Special Revitalisation Process (PER) and the out-of-court regime (RERE), which allow negotiation with creditors. Acting late can make the insolvency culpable, with personal consequences for the managers.$t$, $t$## Warning signs
- Systematic delays in paying suppliers, the State or employees.
- Seizures and enforcement actions piling up.
- Negative equity and successive losses.

## Recovering before insolvency
- **PER:** for companies in financial difficulty or facing imminent insolvency. The court appoints an administrator and collection actions are suspended while a plan is negotiated with creditors.
- **RERE:** confidential out-of-court negotiation with creditors, with an agreement filed with the register.
- **Payment plans** with the Tax Authority and Social Security.

## Filing for insolvency
- The company has 30 days to file once it knows it is insolvent.
- The proceedings may lead to recovery, through an insolvency plan, or to liquidation of the assets to pay creditors.

## Culpable insolvency
An insolvency is culpable when it was created or worsened by the managers’ wilful conduct or gross negligence, for example by dissipating assets or not filing in time. Managers may be disqualified from managing companies and ordered to compensate creditors. See [company director liability](/en/guides/company-director-liability-portugal).

## For creditors
If a customer or supplier is declared insolvent, lodge your claim within the deadline set in the judgment. See [debt collection](/en/guides/debt-collection-portugal).

## If the company has no debts
To close a company with no outstanding debts, the route is dissolution. See [closing a company](/en/guides/closing-a-company-in-portugal).

## When to speak to a lawyer
At the first signs of difficulty, while there is still room to negotiate. See the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "Do managers take on the debts of an insolvent company?", "a": "Not automatically. But they may be liable for tax and Social Security debts through reversal and, if the insolvency is culpable, they may have to compensate creditors."}, {"q": "Does a PER stop creditors from collecting?", "a": "During the negotiations, collection actions against the company are suspended. If the plan is approved and confirmed by the court, it binds creditors, even those who voted against it."}]$t$::jsonb),
  ($t$encerrar-empresa$t$, 'en', $t$closing-a-company-in-portugal$t$, $t$Closing a company$t$, $t$Closing a Company in Portugal: Dissolution and Liquidation$t$, $t$How to close a company in Portugal: dissolution and liquidation, the same-day procedure, ceasing activity with the Tax Authority, debts, employees and dormant companies.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Closing a company: how to do it properly$t$, $t$A company does not cease to exist just because it has stopped trading. To close it in Portugal, it must be dissolved, its assets liquidated by paying the debts and sharing any surplus among the shareholders, and the closure registered. When there are no assets or debts, everything can be done at once in a same-day dissolution and liquidation procedure. Leaving a company dormant without closing it keeps the filing obligations in place and can lead to fines.$t$, $t$## Routes
- **Same-day dissolution and liquidation:** when the company has no assets or liabilities, done in a single act at a registry desk.
- **Dissolution and liquidation by shareholders’ resolution:** with a liquidator appointed, debts paid and the balance shared out.
- **Insolvency:** when the company cannot pay its debts. See [company insolvency](/en/guides/company-insolvency-portugal).

## Before closing
- Pay or settle debts to suppliers, the Tax Authority and Social Security.
- End employment contracts following the legal procedure, which entitles employees to compensation.
- Terminate leases, leasing and supply contracts.
- Prepare the final accounts with the certified accountant.

## Tax Authority and Social Security
- File the declaration of cessation of activity.
- Meet the final filing obligations, including the corporate tax return for the liquidation period.

## A dormant company
Leaving the company inactive without closing it keeps obligations such as accounting and tax returns. If they are not met, there are fines, and the register may start an ex officio dissolution procedure.

## If there is a dispute between shareholders
See [shareholder disputes](/en/guides/shareholder-disputes-portugal).

## When to speak to a lawyer
Before deciding to close, especially if there are debts, employees or assets to share. See the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "Can I just leave the company dormant?", "a": "You can suspend activity, but the company still has accounting and tax obligations. If they are not met, there are fines, and the register may start an ex officio dissolution."}, {"q": "What if the company has debts it cannot pay?", "a": "In that case, simple dissolution is not the route: the company must file for insolvency within 30 days of becoming aware of the situation."}]$t$::jsonb),
  ($t$advogado-de-empresas$t$, 'en', $t$business-lawyer-portugal$t$, $t$Do I need a business lawyer?$t$, $t$Do I Need a Business Lawyer in Portugal? When It Pays$t$, $t$When a lawyer pays off for your company in Portugal: incorporation, shareholders’ agreements, contracts, buying a business, debt collection and disputes.$t$, $t$Guide · Corporate and Commercial Law$t$, $t$Do I need a lawyer for my company?$t$, $t$Not always. A simple company with a single shareholder can be set up directly through Empresa na Hora or online. A lawyer pays off when decisions are hard to undo or involve a lot of money: companies with several shareholders, buying a business, major contracts, debt collection, shareholder disputes and financial difficulties. Many small businesses prefer a monthly retainer, so they have legal support when they need it.$t$, $t$## What a lawyer does for your company
- Chooses the legal form and drafts the articles and the [shareholders’ agreement](/en/guides/shareholders-agreement-portugal).
- Reviews and negotiates the purchase of a business, by [trespasse](/en/guides/buying-a-restaurant-or-shop-in-portugal) or [transfer of shares](/en/guides/transfer-of-shares-lda-portugal).
- Drafts and reviews [commercial contracts](/en/guides/commercial-contracts-portugal) and leases, and protects the name through [trademark registration](/en/guides/trademark-registration-portugal).
- Collects debts, from formal demand to [payment order](/en/guides/payment-order-injuncao-portugal) and seizure.
- Defends managers in tax reversals (see [company director liability](/en/guides/company-director-liability-portugal)).
- Represents the company in shareholder disputes, recovery proceedings and insolvency.

## Monthly retainer
A retainer gives the company a fixed monthly fee for consultations and routine work, with predictable costs and quick responses.

## Fees
These depend on the work involved and on whether there is a dispute. After the first consultation, we send a clear fee proposal before starting.

## When to contact us
Before signing: the articles of association, the purchase of a business, a major contract or an agreement with a shareholder. We see clients in person in Albufeira or by video call, in Portuguese, English and French. See [setting up a company in Portugal](/en/guides/setting-up-a-company-in-portugal) and the [Corporate and Commercial Law](/en/services/corporate-and-commercial-law) practice area.$t$, $t$[{"q": "Do I need a lawyer to set up a company?", "a": "It is not mandatory. But it pays off when there are several shareholders, foreign investment, property or tailor-made articles, because mistakes at incorporation are costly later."}, {"q": "Do you work with companies from other countries?", "a": "Yes. We assist foreign investors and companies that want to set up or buy a business in the Algarve, in Portuguese, English and French."}]$t$::jsonb),
  ($t$abrir-empresa-em-portugal$t$, 'fr', $t$creer-une-entreprise-au-portugal$t$, $t$Créer une entreprise au Portugal$t$, $t$Créer une entreprise au Portugal : étapes, coûts et obligations$t$, $t$Comment créer une entreprise au Portugal : forme juridique, Empresa na Hora ou en ligne, capital social, fisc, Sécurité sociale, bénéficiaires effectifs et licences.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Créer une entreprise au Portugal : étape par étape$t$, $t$Au Portugal, une société peut être constituée en une seule journée, via Empresa na Hora (360 €) ou Empresa Online (220 € avec des statuts pré-approuvés). Avant cela, il faut choisir la forme juridique, la dénomination et l’objet social. Ensuite, certaines obligations sont incontournables : la déclaration de début d’activité auprès du fisc, l’expert-comptable certifié, la Sécurité sociale, la déclaration du bénéficiaire effectif et, selon l’activité, les autorisations de la mairie.$t$, $t$## 1. Choisir la forme juridique
Entrepreneur individuel, société unipersonnelle à responsabilité limitée ou société à responsabilité limitée (Lda). Ce choix détermine la responsabilité pour les dettes et la fiscalité. Voir [Lda, unipersonnelle ou entrepreneur individuel](/fr/guides/lda-unipessoal-ou-entrepreneur-individuel-au-portugal).

## 2. Dénomination, objet et associés
- **Dénomination (firma) :** elle peut être choisie dans une liste de noms pré-approuvés ou demandée au Registre national des personnes morales. La dénomination ne protège pas le nom comme marque (voir [dépôt de marque](/fr/guides/depot-de-marque-au-portugal)).
- **Objet :** la description des activités et leurs codes d’activité (CAE).
- **Associés et parts :** qui entre, avec combien, et qui est gérant. Avec plusieurs associés, un [pacte d’associés](/fr/guides/pacte-d-associes-au-portugal) est conseillé.

## 3. Constituer la société
- **Empresa na Hora :** à un guichet, avec des statuts pré-approuvés, pour 360 €.
- **Empresa Online :** sur internet, avec une carte de citoyen portugaise ou un certificat numérique, pour 220 € avec statuts pré-approuvés ou 360 € avec des statuts propres.
- **Capital social :** libre, avec un minimum de 1 € par part. Les apports en numéraire peuvent être versés jusqu’à la fin du premier exercice.

## 4. Après la constitution
- Déclaration de début d’activité auprès du fisc et désignation d’un expert-comptable certifié.
- Inscription de la société et des gérants à la Sécurité sociale.
- Déclaration du bénéficiaire effectif dans les 30 jours, à confirmer chaque année.
- Compte bancaire au nom de la société.

## 5. Autorisations et locaux
Restaurants, commerces, location saisonnière et autres activités nécessitent une déclaration préalable ou une licence de la mairie. Si vous louez ou achetez des locaux avec une activité déjà en place, voir [reprise d’un fonds de commerce](/fr/guides/reprise-de-fonds-de-commerce-au-portugal).

## Étrangers
Les non-résidents ont besoin d’un numéro fiscal portugais (NIF) et, dans certains cas, d’un représentant fiscal. Voir [société au Portugal pour étrangers](/fr/guides/societe-au-portugal-pour-etrangers).

## Quand consulter une avocate
Avant de signer les statuts et chaque fois qu’il y a plusieurs associés, des biens immobiliers ou un investissement étranger. Voir [faut-il un avocat d’affaires ?](/fr/guides/avocat-d-affaires-au-portugal) et le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "Combien coûte la création d’une entreprise au Portugal ?", "a": "Avec Empresa Online, 220 € avec des statuts pré-approuvés ou 360 € avec des statuts propres ; avec Empresa na Hora, 360 €. S’y ajoutent l’expert-comptable certifié et, le cas échéant, les licences et les honoraires d’avocat."}, {"q": "Quel est le capital minimum d’une société à responsabilité limitée ?", "a": "Le capital est libre, avec un minimum de 1 € par part. Un capital très faible peut toutefois inspirer peu de confiance aux banques, bailleurs et fournisseurs."}]$t$::jsonb),
  ($t$lda-unipessoal-ou-empresario-em-nome-individual$t$, 'fr', $t$lda-unipessoal-ou-entrepreneur-individuel-au-portugal$t$, $t$Lda, unipersonnelle ou entrepreneur individuel$t$, $t$Lda, société unipersonnelle ou entrepreneur individuel au Portugal$t$, $t$Différences entre entrepreneur individuel, société unipersonnelle et Lda au Portugal : responsabilité, impôt sur le revenu ou sur les sociétés, comptabilité et associés.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Lda, société unipersonnelle ou entrepreneur individuel ?$t$, $t$La grande différence tient à la responsabilité pour les dettes. L’entrepreneur individuel (empresário em nome individual) répond sur l’ensemble de son patrimoine personnel. Dans une société unipersonnelle ou une Lda, en règle générale, seul le patrimoine de la société est engagé. La fiscalité change aussi : l’entrepreneur individuel paie l’impôt sur le revenu (IRS) ; les sociétés paient l’impôt sur les sociétés (IRC), de 19 % en 2026, avec un taux de 15 % sur les premiers 50 000 € de bénéfice des PME.$t$, $t$## Entrepreneur individuel
- Il s’établit par une déclaration de début d’activité auprès du fisc, sans frais de constitution.
- Il répond des dettes de l’activité sur son patrimoine personnel et, dans certains cas, sur les biens communs du couple.
- Il paie l’IRS sur les revenus de l’activité, au régime simplifié ou avec une comptabilité organisée.
- Adapté aux petites activités peu risquées.

## Société unipersonnelle à responsabilité limitée (sociedade unipessoal por quotas)
- Un associé unique, personne physique ou autre société.
- La responsabilité est, en règle générale, limitée au patrimoine de la société.
- Elle paie l’IRC et doit tenir une comptabilité organisée.
- Adaptée à ceux qui veulent séparer leur patrimoine personnel de l’activité sans avoir d’associés.

## Société à responsabilité limitée (Lda)
- Deux associés ou plus, chacun avec sa part.
- Responsabilité limitée, IRC et comptabilité organisée, comme la société unipersonnelle.
- Les règles entre associés figurent dans les statuts et, de préférence, dans un [pacte d’associés](/fr/guides/pacte-d-associes-au-portugal).

## Société anonyme (SA)
Conçue pour des projets plus importants : elle exige en principe cinq actionnaires et un capital minimum de 50 000 €.

## La responsabilité limitée a ses limites
- Les banques demandent souvent des cautions personnelles aux associés.
- Les gérants peuvent répondre des dettes fiscales et sociales. Voir [responsabilité du gérant](/fr/guides/responsabilite-du-gerant-au-portugal).

## Comment choisir
On tient compte du risque de l’activité, du bénéfice prévu, de la volonté d’avoir des associés ou des investisseurs et des coûts comptables. Il est souvent judicieux de commencer sous une forme et d’en changer plus tard. Voir [créer une entreprise au Portugal](/fr/guides/creer-une-entreprise-au-portugal) et, si vous ne résidez pas au Portugal, [société au Portugal pour étrangers](/fr/guides/societe-au-portugal-pour-etrangers).$t$, $t$[{"q": "Vaut-il mieux payer l’IRS ou l’IRC ?", "a": "Cela dépend du bénéfice et de la façon dont vous retirez l’argent de l’entreprise. Avec de faibles bénéfices, l’IRS au régime simplifié peut être avantageux ; avec des bénéfices plus élevés, la société est en général plus efficace. Faites le calcul avec votre comptable."}, {"q": "Puis-je passer d’entrepreneur individuel à société ?", "a": "Oui. Vous pouvez créer une société et lui transférer l’activité, y compris le fonds, les contrats et les salariés, avec quelques précautions fiscales lors du transfert."}]$t$::jsonb),
  ($t$abrir-empresa-em-portugal-estrangeiro$t$, 'fr', $t$societe-au-portugal-pour-etrangers$t$, $t$Société au Portugal pour étrangers$t$, $t$Créer une société au Portugal quand on est étranger : NIF et visas$t$, $t$Comment un étranger crée une société au Portugal : NIF, représentant fiscal, société étrangère associée, bénéficiaire effectif, compte bancaire et résidence.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Créer une société au Portugal quand on est étranger$t$, $t$Un étranger peut être associé et gérant d’une société portugaise dans les mêmes conditions qu’un Portugais. La première étape consiste à obtenir un numéro fiscal portugais (NIF) ; ceux qui résident hors de l’Union européenne ont en règle générale besoin d’un représentant fiscal. Ensuite, la société se constitue comme n’importe quelle autre. Vivre et travailler au Portugal est une autre question : pour les ressortissants hors UE, cela exige un titre de séjour spécifique.$t$, $t$## Avant la constitution
- **Un NIF** pour chaque associé et gérant, demandé au fisc, en personne ou par l’intermédiaire d’un représentant.
- **Un représentant fiscal**, en principe obligatoire pour ceux qui résident hors de l’Union européenne.
- **Des pièces d’identité** valides et, si elles sont étrangères, éventuellement traduites.

## Une société étrangère comme associée
C’est possible. Il faut un extrait du registre du commerce de la société étrangère, apostillé et traduit, et l’identification de son représentant. La société étrangère a aussi besoin d’un NIF portugais.

## Bénéficiaire effectif
Il faut déclarer la personne physique qui contrôle en dernier ressort la société, même lorsque l’associé est une structure étrangère. La déclaration se fait dans les 30 jours suivant la constitution et se confirme chaque année.

## Compte bancaire
Les banques appliquent les règles de lutte contre le blanchiment et demandent en principe la preuve de l’origine des fonds, le plan d’affaires et l’identité des bénéficiaires effectifs. Préparez ces documents à l’avance.

## Séjour et travail
- Les citoyens de l’Union européenne peuvent vivre et travailler au Portugal en enregistrant leur résidence.
- Les ressortissants d’autres pays ont besoin d’un visa et d’un titre de séjour, par exemple comme entrepreneurs ou pour une activité professionnelle indépendante. Posséder une société ne donne pas, à lui seul, un droit de séjour.

## Fiscalité
La société paie l’IRC au Portugal. Les dividendes versés à des associés à l’étranger peuvent bénéficier des conventions de non-double imposition. Planifiez cela avec un comptable avant de commencer.

## Voir aussi
[Créer une entreprise au Portugal](/fr/guides/creer-une-entreprise-au-portugal) et [Lda, unipersonnelle ou entrepreneur individuel](/fr/guides/lda-unipessoal-ou-entrepreneur-individuel-au-portugal). Nous recevons en portugais, en anglais et en français.$t$, $t$[{"q": "Dois-je vivre au Portugal pour avoir une société portugaise ?", "a": "Non. Vous pouvez être associé et gérant depuis l’étranger. Il vous faut un NIF et, si vous résidez hors de l’Union européenne, en principe un représentant fiscal."}, {"q": "Avoir une société au Portugal me donne-t-il le droit d’y vivre ?", "a": "Pas automatiquement. Les ressortissants hors UE ont besoin d’un visa et d’un titre de séjour, soumis à leurs propres conditions."}]$t$::jsonb),
  ($t$acordo-parassocial$t$, 'fr', $t$pacte-d-associes-au-portugal$t$, $t$Pacte d’associés$t$, $t$Pacte d’associés au Portugal : ce qu’il doit prévoir$t$, $t$Le pacte d’associés au Portugal et ce qu’il doit contenir : gestion, décisions importantes, entrée et sortie d’associés, préemption, blocages et non-concurrence.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Pacte d’associés : les règles entre associés$t$, $t$Les statuts sont publics et régissent la société. Le pacte d’associés (acordo parassocial) est un contrat privé entre associés qui complète les statuts : il définit qui décide quoi, comment sortir d’un blocage, ce qui se passe si un associé veut partir ou décède et combien vaut sa part. C’est le document qui prévient le mieux les conflits entre associés, et il coûte bien moins cher de le faire au départ que de se disputer ensuite.$t$, $t$## Ce qu’il prévoit habituellement
- **Gestion :** qui est gérant, comment il est choisi et remplacé.
- **Décisions exigeant l’unanimité ou une majorité renforcée**, comme vendre des actifs, s’endetter ou admettre de nouveaux associés.
- **Apports et financement :** qui apporte de l’argent, quand et à quelles conditions.
- **Distribution des bénéfices :** politique de dividendes et de réinvestissement.
- **Non-concurrence et implication** de chaque associé.

## Sortie d’un associé
- **Droit de préemption** sur la cession de parts (voir [cession de parts sociales](/fr/guides/cession-de-parts-sociales-au-portugal)).
- **Clauses de sortie forcée (drag along)** et **de sortie conjointe (tag along)**, en cas de vente de la société à un tiers.
- **Promesses d’achat et de vente** en cas de départ, d’incapacité, de divorce ou de décès d’un associé.
- **Formule d’évaluation** de la part, pour éviter les discussions sur le prix.

## Blocages
Dans une société à deux associés à 50 %, un désaccord peut paralyser l’activité. Le pacte peut prévoir une médiation, une voix prépondérante, un tiers indépendant ou un mécanisme de rachat entre associés.

## Portée du pacte
Le pacte engage les associés entre eux mais, en règle générale, ne peut pas être opposé à la société pour annuler des délibérations. Les règles les plus importantes doivent donc figurer aussi dans les statuts.

## En cas de conflit
Si le conflit existe déjà, voir [conflit entre associés](/fr/guides/conflit-entre-associes-au-portugal).

## Quand consulter une avocate
À la constitution de la société ou à l’entrée d’un nouvel associé ou investisseur. Voir le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "Le pacte d’associés doit-il être enregistré ?", "a": "Non. C’est un contrat privé entre associés, qui n’est pas public, contrairement aux statuts, déposés au registre du commerce."}, {"q": "Un pacte d’associés vaut-il la peine pour une petite société ?", "a": "Oui, surtout avec deux associés à 50 % ou entre proches et amis. C’est dans ces sociétés qu’un blocage ou le départ d’un associé paralyse le plus facilement l’activité."}]$t$::jsonb),
  ($t$trespasse-de-estabelecimento$t$, 'fr', $t$reprise-de-fonds-de-commerce-au-portugal$t$, $t$Reprise d’un fonds de commerce$t$, $t$Reprendre un restaurant ou un commerce au Portugal : le trespasse$t$, $t$La cession de fonds de commerce (trespasse) au Portugal : écrit obligatoire, information et préemption du bailleur, salariés, licences et dettes avant tout acompte.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Trespasse : acheter ou vendre un restaurant ou un commerce$t$, $t$Le trespasse est la cession d’un fonds de commerce dans son ensemble : le local loué, l’équipement, la clientèle et, en règle générale, les salariés. Il ne nécessite pas l’accord du bailleur, mais doit être fait par écrit et notifié au bailleur dans les 15 jours. S’il s’agit d’une vente, le bailleur dispose d’un droit de préemption, sauf si le bail l’exclut. En Algarve, c’est la façon la plus courante d’acheter un restaurant, un bar ou un commerce déjà en activité.$t$, $t$## Trespasse ou cession de parts ?
- **Trespasse :** vous achetez le fonds. Les dettes de la société venderesse restent, en principe, à sa charge.
- **Cession de parts :** vous achetez la société propriétaire du fonds, avec tout ce qu’elle possède et doit. Voir [cession de parts sociales](/fr/guides/cession-de-parts-sociales-au-portugal).

## Le bail
- Le bail est transmis à l’acquéreur sans l’accord du bailleur.
- Le trespasse doit être notifié au bailleur dans les 15 jours.
- En cas de vente, le bailleur a un droit de préemption : il peut reprendre le fonds au même prix, sauf convention contraire.
- Vérifiez le loyer, la durée et les conditions de renouvellement du bail.

## Salariés
Les contrats de travail passent automatiquement à l’acquéreur, avec l’ancienneté. Le cédant reste solidairement responsable, pendant un certain temps, des dettes envers les salariés échues avant la cession. Demandez la liste des salariés, des salaires et des sommes dues.

## À vérifier avant de signer
- Les autorisations : la déclaration préalable ou la licence d’utilisation du local pour cette activité.
- Les dettes de loyer, envers les fournisseurs, le fisc et la Sécurité sociale.
- L’équipement : ce qui est inclus, s’il est payé et s’il y a des contrats de location ou de crédit-bail.
- Le chiffre d’affaires réel des dernières années.

## Forme
Le trespasse doit être fait par écrit. Un contrat complet est recommandé, avec inventaire, prix, garanties du cédant et clause de non-concurrence dans la zone.

## Quand consulter une avocate
Avant de verser le moindre acompte. Voir le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes) et, pour négocier le bail et les autres contrats, [contrats commerciaux](/fr/guides/contrats-commerciaux-au-portugal).$t$, $t$[{"q": "Faut-il l’accord du bailleur pour un trespasse ?", "a": "Non. Mais le trespasse doit être notifié au bailleur dans les 15 jours et, s’il s’agit d’une vente, le bailleur a un droit de préemption sauf convention contraire."}, {"q": "Les dettes du restaurant passent-elles à l’acquéreur ?", "a": "Dans un trespasse, en règle générale, les dettes envers les fournisseurs, le fisc et la Sécurité sociale restent à la société venderesse. Les dettes envers les salariés et les contrats de travail suivent des règles propres : vérifiez-les avant."}]$t$::jsonb),
  ($t$cessao-de-quotas$t$, 'fr', $t$cession-de-parts-sociales-au-portugal$t$, $t$Cession de parts sociales$t$, $t$Cession de parts sociales d’une Lda au Portugal$t$, $t$La cession de parts (cessão de quotas) au Portugal : écrit, agrément de la société, préemption, enregistrement, droits de mutation en présence d’immeubles et audit.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Cession de parts : vendre ou acheter une partie d’une Lda$t$, $t$La cession de parts (cessão de quotas) est la vente d’une participation dans une société à responsabilité limitée portugaise. Elle se fait par acte écrit, sans acte notarié, et doit être inscrite au registre du commerce dans les deux mois. En règle générale, la cession à des tiers nécessite l’agrément de la société, sauf au profit du conjoint, des parents, des enfants ou d’autres associés. L’acquéreur d’une part achète une partie de la société avec tout ce qu’elle possède et doit.$t$, $t$## Étapes
- **Vérifier les statuts et le [pacte d’associés](/fr/guides/pacte-d-associes-au-portugal)**, qui peuvent prévoir une préemption des autres associés ou limiter la cession.
- **Agrément de la société**, si nécessaire, donné par délibération des associés.
- **Contrat de cession**, par écrit, avec le prix et les garanties.
- **Inscription au registre du commerce**, dans les deux mois, et notification à la société.
- Si l’acquéreur devient gérant, nomination et inscription.

## Acheter une société : ce qu’il faut vérifier
- Les comptes des dernières années et la situation auprès du fisc et de la Sécurité sociale.
- Les dettes envers les banques, fournisseurs et salariés, et les procès en cours.
- Les contrats importants, comme le bail du local, et les autorisations.
- Les garanties du cédant : une clause l’obligeant à payer les dettes antérieures qui n’apparaîtraient qu’ensuite.

## Fiscalité
- Le cédant peut réaliser une plus-value, imposée à l’IRS ou à l’IRC.
- Si la société possède des immeubles et que l’acquéreur détient 75 % ou plus du capital, des droits de mutation (IMT) peuvent être dus.

## Le trespasse comme alternative
Si l’objectif est d’acheter seulement l’activité, sans la société et son passé, la [reprise du fonds de commerce](/fr/guides/reprise-de-fonds-de-commerce-au-portugal) peut être plus sûre.

## Quand consulter une avocate
Avant de signer et, surtout, avant de payer. Voir le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "La cession de parts exige-t-elle un acte notarié ?", "a": "Non. Un écrit suffit, mais la cession doit être inscrite au registre du commerce dans les deux mois."}, {"q": "Les autres associés peuvent-ils empêcher la vente de ma part ?", "a": "En règle générale, la vente à des tiers nécessite l’agrément de la société, et les statuts ou le pacte peuvent prévoir une préemption des autres associés. La vente au conjoint, aux parents, aux enfants ou à d’autres associés est en principe libre."}]$t$::jsonb),
  ($t$contratos-comerciais$t$, 'fr', $t$contrats-commerciaux-au-portugal$t$, $t$Contrats commerciaux$t$, $t$Contrats commerciaux au Portugal : les clauses essentielles$t$, $t$Clauses à prévoir dans un contrat commercial au Portugal : objet, prix, délais de paiement, pénalités, responsabilité, confidentialité, résiliation, loi et tribunal.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Contrats commerciaux : ce qui ne doit pas manquer$t$, $t$La plupart des litiges entre entreprises naissent de contrats flous ou inexistants. Un bon contrat commercial précise ce qui est acheté ou fourni, le prix et les délais de paiement, ce qui se passe en cas de retard ou d’inexécution, qui répond des dommages et comment la relation prend fin. Les contrats de fourniture, de distribution, de prestation de services et les baux commerciaux sont les plus fréquents pour les petites entreprises.$t$, $t$## Clauses essentielles
- **Parties et objet :** qui contracte et ce qui est inclus, avec le détail nécessaire.
- **Prix et paiement :** montants, facturation, délais et intérêts de retard.
- **Délais de livraison ou d’exécution**, et ce qui se passe s’ils ne sont pas respectés.
- **Clause pénale :** un montant fixé à l’avance en cas d’inexécution.
- **Limitation de responsabilité**, dans les limites permises par la loi.
- **Confidentialité** et protection des données.
- **Durée, renouvellement et résiliation**, avec les préavis.
- **Loi applicable et tribunal compétent**, ou arbitrage.

## Conditions générales
Lorsque l’entreprise applique les mêmes conditions à tous ses clients, les règles sur les clauses contractuelles générales s’appliquent : elles doivent être communiquées et expliquées, et certaines clauses sont interdites. Mal communiquées, elles peuvent ne pas s’appliquer.

## Délais de paiement entre entreprises
Dans les transactions commerciales, il existe des délais de paiement maximaux et des intérêts de retard commerciaux. En cas de retard, le créancier a droit à une indemnité minimale de 40 € par facture pour frais de recouvrement. Voir [recouvrement de créances](/fr/guides/recouvrement-de-creances-au-portugal).

## Baux commerciaux
La location de commerces, restaurants et bureaux obéit à des règles propres : durée, loyer, travaux, transmission par [trespasse](/fr/guides/reprise-de-fonds-de-commerce-au-portugal) et droits du bailleur. Bien négocier le bail est souvent décisif pour l’activité.

## Quand consulter une avocate
Avant de signer des contrats de montant élevé, de longue durée ou avec exclusivité. Voir le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "Un accord par e-mail vaut-il contrat ?", "a": "Il peut valoir contrat s’il montre l’accord des deux parties sur les éléments essentiels. Mais il est plus difficile à prouver et laisse beaucoup de questions ouvertes, comme les délais, les pénalités et la responsabilité."}, {"q": "Puis-je facturer des intérêts à un client qui paie en retard ?", "a": "Oui. Entre entreprises, les intérêts de retard commerciaux s’appliquent, ainsi qu’une indemnité minimale de 40 € par facture pour frais de recouvrement, même si le contrat ne le prévoit pas."}]$t$::jsonb),
  ($t$cobrar-dividas-a-clientes$t$, 'fr', $t$recouvrement-de-creances-au-portugal$t$, $t$Recouvrement de créances$t$, $t$Recouvrement de créances au Portugal : de la relance au tribunal$t$, $t$Recouvrer des factures impayées au Portugal : mise en demeure, intérêts commerciaux, indemnité de 40 €, injonction de payer, tribunal et saisie.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Comment recouvrer les créances de vos clients$t$, $t$Une facture impayée doit être relancée tôt : plus le temps passe, moins on a de chances d’être payé. La voie habituelle est une mise en demeure écrite puis, si elle échoue, une injonction de payer (injunção), rapide et peu coûteuse, qui, sans opposition, donne au créancier un titre exécutoire pour demander une saisie. Entre entreprises, le créancier a droit aux intérêts de retard commerciaux et à une indemnité minimale de 40 € par facture pour frais de recouvrement.$t$, $t$## 1. Rassemblez vos preuves
Contrat ou devis accepté, commandes, bons de livraison, factures, e-mails et messages dans lesquels le client reconnaît la dette.

## 2. Mise en demeure écrite
Une lettre, de préférence d’avocat, indiquant le montant, les intérêts et un délai pour payer. Beaucoup de dettes se règlent à ce stade, par paiement ou échéancier.

## 3. Injonction de payer (injunção)
Pour les dettes contractuelles jusqu’à 15 000 € et, dans les transactions commerciales, de tout montant. C’est une procédure en ligne, avec des frais de justice réduits. Le débiteur a un délai pour payer ou faire opposition ; sans opposition, le créancier obtient un titre exécutoire. Voir [injonction de payer](/fr/guides/injonction-de-payer-au-portugal).

## 4. Action en justice
Lorsque la dette n’entre pas dans le champ de l’injonction ou en cas d’opposition, l’affaire va au tribunal, qui décide si la dette existe et pour quel montant.

## 5. Exécution et saisie
Avec un titre exécutoire, le créancier demande la saisie des comptes, créances, salaires ou biens du débiteur, par un agent d’exécution.

## Intérêts et frais
- Intérêts de retard commerciaux, à un taux publié chaque semestre.
- Indemnité minimale de 40 € par facture pour frais de recouvrement, entre entreprises.

## Si le débiteur est en faillite
Il faut déclarer la créance dans la procédure d’insolvabilité, dans le délai fixé par le jugement. Voir [faillite d’entreprise](/fr/guides/faillite-d-entreprise-au-portugal).

## Prévenir
Des contrats clairs, des acomptes et des garanties réduisent le risque. Voir [contrats commerciaux](/fr/guides/contrats-commerciaux-au-portugal).$t$, $t$[{"q": "De combien de temps je dispose pour recouvrer une facture ?", "a": "Cela dépend du type de créance. Certaines créances de fourniture à des consommateurs sont présumées payées au bout de deux ans, d’autres se prescrivent par des délais plus longs. Le plus sûr est d’agir dans les premiers mois de retard."}, {"q": "Vaut-il la peine de recouvrer une petite dette ?", "a": "Souvent, oui : l’injonction de payer coûte peu et, entre entreprises, le débiteur paie aussi les intérêts commerciaux et une indemnité minimale de 40 € par facture."}]$t$::jsonb),
  ($t$injuncao$t$, 'fr', $t$injonction-de-payer-au-portugal$t$, $t$Injonction de payer$t$, $t$Injonction de payer au Portugal (injunção) : recouvrer vite$t$, $t$Comment fonctionne l’injonction de payer portugaise : dettes jusqu’à 15 000 € ou transactions commerciales, délai, opposition et titre exécutoire.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Injonction de payer : recouvrer une dette sans long procès$t$, $t$L’injunção est une procédure portugaise qui permet au créancier d’obtenir rapidement un titre exécutoire pour recouvrer une somme d’argent. Elle se demande en ligne auprès du Bureau national des injonctions (Balcão Nacional de Injunções), pour les dettes contractuelles jusqu’à 15 000 € et, dans les transactions commerciales entre entreprises, de tout montant. Le débiteur est notifié pour payer ou faire opposition ; s’il ne fait ni l’un ni l’autre, la demande devient exécutoire et le créancier peut demander une saisie.$t$, $t$## Quand l’utiliser
- Dettes d’argent issues de contrats d’un montant jusqu’à 15 000 €.
- Retards de paiement dans les transactions commerciales, sans plafond.
- Elle ne sert pas à demander des dommages et intérêts ou d’autres obligations que le paiement d’une somme.

## Fonctionnement
- Le créancier dépose la demande, en général par un avocat ou un solicitador, et paie des frais de justice qui dépendent du montant.
- Le débiteur est notifié pour payer ou faire opposition dans un délai de 15 jours.
- **Sans opposition :** la demande devient exécutoire et le créancier peut passer à l’exécution et à la saisie.
- **Avec opposition :** l’affaire passe au tribunal, qui tranche sur la dette.

## Avantages
- Rapidité et faibles coûts lorsque le débiteur ne conteste pas.
- On peut demander le principal, les intérêts et, entre entreprises, l’indemnité minimale de 40 € par facture.

## Précautions
- L’adresse du débiteur doit être exacte : si la notification échoue, la procédure prend du retard.
- Réclamer des sommes non dues peut entraîner une amende.

## Créanciers ou débiteurs à l’étranger
Entre pays de l’Union européenne, il existe l’injonction de payer européenne, avec ses propres règles.

## Voir aussi
[Recouvrement de créances](/fr/guides/recouvrement-de-creances-au-portugal) et le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "J’ai reçu une injunção. Que dois-je faire ?", "a": "Lisez-la attentivement et comptez le délai de 15 jours. Si la dette est due, payez ; sinon, ou si le montant est erroné, faites opposition dans le délai. Sans réponse, le créancier peut passer à la saisie."}, {"q": "Combien coûte une injonction de payer ?", "a": "Les frais de justice sont faibles et dépendent du montant de la dette. S’y ajoutent les honoraires de celui qui dépose la demande, si le créancier ne le fait pas lui-même."}]$t$::jsonb),
  ($t$responsabilidade-dos-gerentes$t$, 'fr', $t$responsabilite-du-gerant-au-portugal$t$, $t$Responsabilité du gérant$t$, $t$Responsabilité du gérant au Portugal : dettes fiscales et risques$t$, $t$Quand le gérant d’une Lda portugaise répond personnellement : réversion fiscale, dettes sociales, dommages à la société et aux créanciers, faillite fautive et protection.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Responsabilité du gérant : quand la dette de la société devient la vôtre$t$, $t$La responsabilité limitée protège les associés, mais pas toujours les gérants. Le fisc portugais peut réclamer au gérant les dettes fiscales de la société par une procédure appelée reversão, lorsque le patrimoine de la société est insuffisant. Il peut en aller de même pour les dettes envers la Sécurité sociale. Le gérant répond aussi envers la société et les créanciers des dommages causés par une mauvaise gestion, et peut être touché si la faillite est jugée fautive.$t$, $t$## Réversion fiscale (reversão fiscal)
- Elle n’a lieu que si les biens de la société sont insuffisants pour payer la dette.
- Elle vise celui qui a effectivement géré la société, même s’il n’était pas inscrit comme gérant.
- Pour les impôts échus pendant sa gestion, le gérant doit prouver que le défaut de paiement ne lui est pas imputable.
- Le gérant est notifié et peut contester la réversion, par une audition préalable et une opposition.

## Sécurité sociale
Les cotisations impayées peuvent aussi être réclamées aux gérants. Retenir les cotisations des salariés sans les reverser peut en outre constituer une infraction pénale.

## Envers la société et les créanciers
- Le gérant doit gérer avec diligence et loyauté.
- Il répond des dommages causés à la société par la violation de ces devoirs.
- Il répond envers les créanciers lorsque, par sa faute, le patrimoine de la société devient insuffisant pour les payer.

## Faillite fautive
Si l’insolvabilité est qualifiée de fautive, par exemple en cas de dissipation d’actifs ou de demande tardive, les gérants peuvent être interdits de gérer des entreprises et condamnés à indemniser les créanciers. Voir [faillite d’entreprise](/fr/guides/faillite-d-entreprise-au-portugal).

## Comment se protéger
- Toujours séparer les comptes personnels de ceux de la société.
- Payer en priorité impôts et cotisations, ou demander des échéanciers.
- Démissionner formellement de la gérance et faire inscrire la démission au départ.
- Demander l’insolvabilité à temps lorsque la société ne peut plus payer.

## Quand consulter une avocate
Dès réception d’une notification de réversion : les délais pour réagir sont courts. Voir [faut-il un avocat d’affaires ?](/fr/guides/avocat-d-affaires-au-portugal) et le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "Je suis gérant seulement sur le papier. Puis-je être tenu responsable ?", "a": "La réversion fiscale suppose une gestion effective. Si vous n’avez jamais géré en pratique, vous pouvez vous défendre sur ce terrain, mais il faudra le prouver."}, {"q": "Je ne suis plus gérant. Suis-je encore responsable ?", "a": "Vous pouvez répondre des dettes relatives à la période où vous étiez gérant. Pour les dettes postérieures, il est important que votre démission ait été formalisée et inscrite."}]$t$::jsonb),
  ($t$conflito-entre-socios$t$, 'fr', $t$conflit-entre-associes-au-portugal$t$, $t$Conflit entre associés$t$, $t$Conflit entre associés au Portugal : droits, blocages et sortie$t$, $t$Conflit entre associés d’une Lda portugaise : droit à l’information, annulation de délibérations en 30 jours, révocation du gérant, exclusion et retrait.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Conflit entre associés : ce que vous pouvez faire$t$, $t$Les conflits entre associés sont fréquents et peuvent paralyser une entreprise. Le droit portugais donne à chaque associé des outils : le droit à l’information sur la gestion, la contestation des délibérations illégales, en principe dans un délai de 30 jours, la révocation du gérant pour juste motif et, dans certains cas, l’exclusion d’un associé ou le retrait de la société. Souvent, la meilleure solution est de négocier le rachat ou la vente de parts.$t$, $t$## Droit à l’information
Chaque associé peut demander une information exacte, complète et claire sur la gestion et consulter les livres et documents de la société. En cas de refus, il peut demander une enquête judiciaire.

## Contester les délibérations
- Les délibérations contraires à la loi ou aux statuts peuvent être annulées par le tribunal.
- Le délai pour l’action en annulation est, en règle générale, de 30 jours.
- Certaines délibérations sont nulles, et la nullité peut être invoquée à tout moment.

## Révoquer le gérant
Les associés peuvent révoquer le gérant à tout moment. Sans juste motif, la société peut devoir l’indemniser. Avec un juste motif, comme une violation grave de ses devoirs, un associé peut demander sa révocation au tribunal.

## Exclusion et sortie
- **Exclusion d’un associé :** dans les cas prévus par les statuts ou lorsque le comportement déloyal ou perturbateur d’un associé cause un préjudice important à la société.
- **Retrait :** dans les cas prévus par la loi ou les statuts, l’associé peut sortir et recevoir la valeur de sa part.
- **Vente de la part** à un autre associé ou à un tiers (voir [cession de parts sociales](/fr/guides/cession-de-parts-sociales-au-portugal)).

## Blocage total
Lorsque deux associés à 50 % ne s’entendent pas, il peut falloir négocier le départ de l’un d’eux ou, en dernier recours, la dissolution. Voir [fermer une entreprise](/fr/guides/fermer-une-entreprise-au-portugal).

## Prévenir
Un [pacte d’associés](/fr/guides/pacte-d-associes-au-portugal) prévoyant des règles de sortie et de déblocage évite la plupart de ces conflits.

## Quand consulter une avocate
Avant l’assemblée générale et juste après une délibération qui vous lèse, en raison du délai de 30 jours. Voir le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "Le gérant refuse de me donner accès aux comptes. Que faire ?", "a": "Vous pouvez demander l’information par écrit et, en cas de refus, solliciter une enquête judiciaire sur la société. Un refus injustifié peut aussi constituer un juste motif de révocation du gérant."}, {"q": "De combien de temps je dispose pour contester une délibération ?", "a": "En règle générale, 30 jours pour l’action en annulation, à compter de la date de l’assemblée ou du moment où vous avez eu connaissance de la délibération, selon les cas."}]$t$::jsonb),
  ($t$registo-de-marca$t$, 'fr', $t$depot-de-marque-au-portugal$t$, $t$Dépôt de marque$t$, $t$Dépôt de marque au Portugal : protéger le nom de votre activité$t$, $t$Déposer une marque auprès de l’INPI au Portugal : dénomination et marque, recherche préalable, classes, opposition, durée de 10 ans et marque européenne.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Dépôt de marque : protéger le nom et le logo de votre activité$t$, $t$Enregistrer la dénomination d’une société ne la protège pas comme marque. Au Portugal, la marque se dépose auprès de l’Institut national de la propriété industrielle (INPI), pour les classes de produits ou services visées, et confère un droit exclusif pendant 10 ans, renouvelable. Avant d’investir dans un nom, vérifiez qu’il n’existe pas de marque antérieure identique ou similaire, pour ne pas devoir changer de nom plus tard.$t$, $t$## Dénomination, marque et logo
- **Dénomination (firma) :** le nom de la société au registre du commerce.
- **Marque (marca) :** le signe qui distingue des produits ou services sur le marché.
- **Logo (logótipo) :** le signe qui identifie l’établissement ou l’entreprise.
Ce sont des enregistrements distincts, avec des protections différentes.

## Étapes
- **Recherche préalable** de marques identiques ou similaires, au Portugal et dans l’Union européenne.
- **Dépôt en ligne auprès de l’INPI**, en indiquant le signe (verbal, figuratif ou mixte) et les classes de produits et services.
- **Publication et opposition :** une fois la demande publiée, les tiers peuvent s’y opposer, en principe dans un délai de deux mois.
- **Décision**, et l’enregistrement vaut 10 ans, renouvelable indéfiniment.

## Marque nationale ou européenne
- La marque portugaise ne protège qu’au Portugal.
- La marque de l’Union européenne, déposée auprès de l’EUIPO, protège dans tous les États membres en une seule demande.
- Pour les autres pays, il existe l’enregistrement international.

## Si quelqu’un copie votre marque
Avec une marque enregistrée, vous pouvez exiger la cessation de l’usage, demander des dommages et intérêts et, dans les cas les plus graves, porter plainte au pénal. Sans enregistrement, la défense est bien plus difficile.

## Quand consulter une avocate
Avant de lancer le nom, de créer le logo ou d’ouvrir l’activité. Voir [créer une entreprise au Portugal](/fr/guides/creer-une-entreprise-au-portugal) et le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "Enregistrer ma société protège-t-il le nom comme marque ?", "a": "Non. La dénomination sociale et la marque sont des enregistrements distincts. Pour avoir un droit exclusif sur le nom pour vos produits ou services, vous devez déposer la marque à l’INPI."}, {"q": "Combien de temps dure l’enregistrement d’une marque ?", "a": "10 ans, renouvelables indéfiniment pour des périodes égales, tant que la marque continue d’être utilisée."}]$t$::jsonb),
  ($t$insolvencia-de-empresa$t$, 'fr', $t$faillite-d-entreprise-au-portugal$t$, $t$Faillite d’entreprise$t$, $t$Faillite d’entreprise au Portugal : obligations, PER et solutions$t$, $t$Que faire quand une entreprise ne peut plus payer au Portugal : délai de 30 jours pour déposer, PER, RERE, faillite fautive et effets pour les gérants et les créanciers.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Faillite d’entreprise : quand et comment agir$t$, $t$Une entreprise est insolvable lorsqu’elle ne peut plus faire face à ses obligations échues. Dans ce cas, la loi portugaise oblige la société à demander l’ouverture d’une procédure d’insolvabilité dans les 30 jours suivant la connaissance de cette situation. Avant d’en arriver là, il existe des outils de redressement, comme la procédure spéciale de revitalisation (PER) et le régime extrajudiciaire (RERE), qui permettent de négocier avec les créanciers. Agir trop tard peut rendre la faillite fautive, avec des conséquences personnelles pour les gérants.$t$, $t$## Signaux d’alerte
- Retards systématiques envers les fournisseurs, l’État ou les salariés.
- Saisies et procédures d’exécution qui s’accumulent.
- Capitaux propres négatifs et pertes successives.

## Se redresser avant la faillite
- **PER :** pour les entreprises en difficulté économique ou en insolvabilité imminente. Le tribunal nomme un administrateur et les actions en recouvrement sont suspendues pendant la négociation d’un plan avec les créanciers.
- **RERE :** négociation extrajudiciaire et confidentielle avec les créanciers, avec un accord déposé au registre.
- **Échéanciers** avec le fisc et la Sécurité sociale.

## Demander l’insolvabilité
- La société dispose de 30 jours pour déposer sa demande une fois qu’elle sait être insolvable.
- La procédure peut aboutir à un redressement, par un plan d’insolvabilité, ou à la liquidation des biens pour payer les créanciers.

## Faillite fautive
L’insolvabilité est fautive lorsqu’elle a été créée ou aggravée par une conduite intentionnelle ou une faute grave des gérants, par exemple par dissipation d’actifs ou demande tardive. Les gérants peuvent être interdits de gérer des entreprises et condamnés à indemniser les créanciers. Voir [responsabilité du gérant](/fr/guides/responsabilite-du-gerant-au-portugal).

## Pour les créanciers
Si un client ou un fournisseur est déclaré insolvable, déclarez votre créance dans le délai fixé par le jugement. Voir [recouvrement de créances](/fr/guides/recouvrement-de-creances-au-portugal).

## Si l’entreprise n’a pas de dettes
Pour fermer une société sans dettes impayées, la voie est la dissolution. Voir [fermer une entreprise](/fr/guides/fermer-une-entreprise-au-portugal).

## Quand consulter une avocate
Aux premiers signes de difficulté, lorsqu’il reste une marge de négociation. Voir le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "Les gérants reprennent-ils les dettes de l’entreprise en faillite ?", "a": "Pas automatiquement. Mais ils peuvent répondre des dettes fiscales et sociales par réversion et, si la faillite est fautive, devoir indemniser les créanciers."}, {"q": "Le PER empêche-t-il les créanciers de recouvrer ?", "a": "Pendant les négociations, les actions en recouvrement contre l’entreprise sont suspendues. Si le plan est approuvé et homologué, il s’impose aux créanciers, même à ceux qui ont voté contre."}]$t$::jsonb),
  ($t$encerrar-empresa$t$, 'fr', $t$fermer-une-entreprise-au-portugal$t$, $t$Fermer une entreprise$t$, $t$Fermer une entreprise au Portugal : dissolution et liquidation$t$, $t$Comment fermer une société au Portugal : dissolution et liquidation, procédure immédiate, cessation d’activité auprès du fisc, dettes, salariés et société en sommeil.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Fermer une entreprise : comment bien procéder$t$, $t$Une société ne cesse pas d’exister simplement parce qu’elle a arrêté son activité. Pour la fermer au Portugal, il faut la dissoudre, liquider son patrimoine en payant les dettes et en répartissant le solde entre les associés, puis inscrire la clôture. Lorsqu’il n’y a ni actif ni passif, tout peut se faire en une fois par une procédure de dissolution et liquidation immédiate. Laisser une société en sommeil sans la fermer maintient les obligations déclaratives et peut entraîner des amendes.$t$, $t$## Voies possibles
- **Dissolution et liquidation immédiates :** lorsque la société n’a ni actif ni passif, en un seul acte à un guichet du registre.
- **Dissolution et liquidation par délibération des associés :** avec nomination d’un liquidateur, paiement des dettes et partage du solde.
- **Insolvabilité :** lorsque la société ne peut pas payer ses dettes. Voir [faillite d’entreprise](/fr/guides/faillite-d-entreprise-au-portugal).

## Avant de fermer
- Payer ou régler les dettes envers les fournisseurs, le fisc et la Sécurité sociale.
- Mettre fin aux contrats de travail selon la procédure légale, qui donne aux salariés droit à une indemnité.
- Résilier les baux, crédits-bails et contrats de fourniture.
- Établir les derniers comptes avec l’expert-comptable certifié.

## Fisc et Sécurité sociale
- Déposer la déclaration de cessation d’activité.
- Remplir les dernières obligations déclaratives, y compris la déclaration d’IRC de la période de liquidation.

## Une société en sommeil
Laisser la société inactive sans la fermer maintient des obligations comme la comptabilité et les déclarations fiscales. À défaut, il y a des amendes, et le registre peut engager une dissolution d’office.

## En cas de conflit entre associés
Voir [conflit entre associés](/fr/guides/conflit-entre-associes-au-portugal).

## Quand consulter une avocate
Avant de décider de fermer, surtout s’il y a des dettes, des salariés ou des biens à partager. Voir le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "Puis-je simplement laisser la société en sommeil ?", "a": "Vous pouvez suspendre l’activité, mais la société conserve ses obligations comptables et fiscales. À défaut, il y a des amendes, et le registre peut engager une dissolution d’office."}, {"q": "Et si la société a des dettes qu’elle ne peut pas payer ?", "a": "Dans ce cas, la simple dissolution n’est pas la bonne voie : la société doit demander l’insolvabilité dans les 30 jours suivant la connaissance de cette situation."}]$t$::jsonb),
  ($t$advogado-de-empresas$t$, 'fr', $t$avocat-d-affaires-au-portugal$t$, $t$Faut-il un avocat d’affaires ?$t$, $t$Faut-il un avocat d’affaires au Portugal ? Quand c’est utile$t$, $t$Quand un avocat est utile pour votre entreprise au Portugal : constitution, pacte d’associés, contrats, reprise d’activité, recouvrement, conflits et faillite.$t$, $t$Guide · Droit des affaires et des sociétés$t$, $t$Ai-je besoin d’un avocat pour mon entreprise ?$t$, $t$Pas toujours. Une société simple, avec un seul associé, peut être constituée directement via Empresa na Hora ou en ligne. L’avocat est utile lorsque les décisions sont difficiles à défaire ou engagent beaucoup d’argent : sociétés à plusieurs associés, rachat d’une activité, contrats importants, recouvrement, conflits entre associés et difficultés financières. Beaucoup de petites entreprises préfèrent un abonnement mensuel, pour avoir un appui juridique quand elles en ont besoin.$t$, $t$## Ce que fait un avocat pour votre entreprise
- Il choisit la forme juridique et rédige les statuts et le [pacte d’associés](/fr/guides/pacte-d-associes-au-portugal).
- Il analyse et négocie le rachat d’une activité, par [trespasse](/fr/guides/reprise-de-fonds-de-commerce-au-portugal) ou [cession de parts](/fr/guides/cession-de-parts-sociales-au-portugal).
- Il rédige et relit les [contrats commerciaux](/fr/guides/contrats-commerciaux-au-portugal) et les baux, et protège le nom par le [dépôt de marque](/fr/guides/depot-de-marque-au-portugal).
- Il recouvre les créances, de la mise en demeure à l’[injonction de payer](/fr/guides/injonction-de-payer-au-portugal) et à la saisie.
- Il défend les gérants face aux réversions fiscales (voir [responsabilité du gérant](/fr/guides/responsabilite-du-gerant-au-portugal)).
- Il représente l’entreprise dans les conflits entre associés, les procédures de redressement et d’insolvabilité.

## Abonnement mensuel
Un abonnement donne à l’entreprise un montant fixe mensuel pour les consultations et le travail courant, avec des coûts prévisibles et des réponses rapides.

## Honoraires
Ils dépendent du travail à réaliser et de l’existence ou non d’un litige. Après la première consultation, nous envoyons une proposition d’honoraires claire, avant de commencer.

## Quand nous contacter
Avant de signer : les statuts, le rachat d’une activité, un contrat important ou un accord avec un associé. Nous recevons au cabinet à Albufeira ou par visioconférence, en portugais, en anglais et en français. Voir [créer une entreprise au Portugal](/fr/guides/creer-une-entreprise-au-portugal) et le domaine [Droit des affaires et des sociétés](/fr/services/droit-des-affaires-et-des-societes).$t$, $t$[{"q": "Faut-il un avocat pour créer une société ?", "a": "Ce n’est pas obligatoire. Mais c’est utile lorsqu’il y a plusieurs associés, un investissement étranger, des biens immobiliers ou des statuts sur mesure, car les erreurs de constitution coûtent cher par la suite."}, {"q": "Travaillez-vous avec des entreprises d’autres pays ?", "a": "Oui. Nous accompagnons des investisseurs et des entreprises étrangères qui souhaitent créer ou racheter une activité en Algarve, en portugais, en anglais et en français."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
