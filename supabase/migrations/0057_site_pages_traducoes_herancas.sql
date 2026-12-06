-- Traduções EN e FR (rascunho) dos 15 guias de Família e Sucessões (heranças) que ainda não tinham tradução.
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$o-que-fazer-quando-alguem-morre$t$, 'en', $t$what-to-do-when-someone-dies-in-portugal$t$, $t$What to do when someone dies$t$, $t$What to Do When Someone Dies in Portugal: Legal Steps and Deadlines$t$, $t$The legal steps after a death in Portugal: death certificate, reporting to the Tax Office, declaration of heirs, bank accounts and dividing the estate.$t$, $t$Guide · Family and Inheritance Law$t$, $t$What to do when a family member dies in Portugal: legal steps and deadlines$t$, $t$After a death in Portugal, there is one deadline you must not miss: reporting the death to the Tax Office (Finanças) by the end of the third month after the month of death. The other steps follow a logical order: getting the death certificate, finding out whether there is a will, the declaration of heirs, identifying assets and debts and, finally, dividing the estate. This guide explains each stage and links to the detailed answers.$t$, $t$## 1. The first days
- The death is registered at the Civil Registry Office, usually by the funeral director. Ask for the death certificate: you will need it at almost every step.
- With Portuguese Social Security, the family may be entitled to a death grant, reimbursement of funeral expenses and, where applicable, a survivor’s pension.

## 2. Find out whether there is a will
You can request a certificate showing whether the person left a will or a deed of gift. A will changes who inherits and in what proportion (see [forced heirship](/en/guides/forced-heirship-portugal)).

## 3. Reporting to the Tax Office (legal deadline)
The estate administrator (cabeça de casal) must report the death and list the assets to the Tax Office by the end of the third month after the month of death, even if no one pays tax. We explain this in [reporting a death to the Tax Office](/en/guides/reporting-a-death-to-the-tax-office-portugal).

## 4. Declaration of heirs
This is the document that proves who the heirs are. Banks, registries and insurers ask for it. See [declaration of heirs](/en/guides/declaration-of-heirs-portugal).

## 5. Assets, accounts and debts
Identify properties, accounts, vehicles, insurance and debts. The Bank of Portugal tells you free of charge which banks the deceased had accounts with (see [bank accounts of a deceased person](/en/guides/bank-accounts-of-a-deceased-person-portugal)). If debts exceed assets, read [inheriting debts](/en/guides/inheriting-debts-in-portugal) before accepting.

## 6. Dividing the estate
Until the estate is divided, the assets belong to all the heirs jointly and are managed by the [estate administrator](/en/guides/estate-administrator-cabeca-de-casal-portugal). The division can be made by agreement or, without agreement, through inventory proceedings (see [dividing an inheritance](/en/guides/dividing-an-inheritance-in-portugal)).

## Heirs or assets abroad
If the deceased was a foreign national or lived abroad, see also [inheritance for foreigners in Portugal](/en/guides/inheritance-for-foreigners-in-portugal).

## When to speak to a lawyer
When there is a will, minor heirs or heirs living abroad, property, companies, debts or disagreement within the family. See [do I need a lawyer for an inheritance?](/en/guides/inheritance-lawyer-portugal) and the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "What is the most important deadline after a death in Portugal?", "a": "Reporting the death to the Tax Office, by the end of the third month after the month of death. The declaration of heirs and the division of the estate have no fixed legal deadline, but they should not be put off."}, {"q": "Who deals with these steps?", "a": "As a rule, the estate administrator, who is normally the surviving spouse or, failing that, the closest heir. They can be represented by a lawyer."}]$t$::jsonb),
  ($t$participacao-obito-financas$t$, 'en', $t$reporting-a-death-to-the-tax-office-portugal$t$, $t$Reporting a death to the Tax Office$t$, $t$Reporting a Death to the Portuguese Tax Office: Deadline and Assets$t$, $t$How to report a death to the Portuguese Tax Office (Stamp Duty Form 1): the three-month deadline, who files it, which assets to list and what happens if you miss it.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Reporting a death to the Tax Office: deadline and how to do it$t$, $t$The estate administrator (cabeça de casal) must file the death report with the Portuguese Tax Office (Stamp Duty Form 1, Modelo 1 do Imposto do Selo) by the end of the third month after the month of death. The report identifies the heirs and lists the assets. The obligation applies even when all the heirs are exempt from tax, such as the spouse and children.$t$, $t$## Who files it and when
- The estate administrator files it (see [the estate administrator](/en/guides/estate-administrator-cabeca-de-casal-portugal)), at a Tax Office or on the Tax Portal.
- Deadline: by the end of the third month after the month of death. For example, for a death in March, the deadline is 30 June.
- With good reason, the head of the Tax Office can extend the deadline by up to 60 days.

## What is declared
- Identification of the deceased and of all heirs and legatees.
- Assets: properties, bank deposits, vehicles, shares in companies, receivables and other assets.
- Debts and charges on the estate.
- Documents: death certificate, will (if any) and, depending on the case, the declaration of heirs.

## What it is for
- It calculates the [Stamp Duty](/en/guides/inheritance-tax-in-portugal) owed by heirs who are not exempt.
- It gives the undivided estate a tax number, which then receives, for example, the municipal property tax (IMI) bills for the properties.
- It provides the document banks ask for to release the accounts.

## If you miss the deadline
Late filing leads to a fine. Even if the deadline has passed, file the report as soon as possible: without it, the accounts and properties cannot be regularised.

## Other tax obligations
The deceased’s income in the year of death must also be declared in the following year’s income tax (IRS) return.

## When to speak to a lawyer
When there are many assets, properties, companies, assets abroad or heirs who pay tax. A well-prepared list of assets avoids corrections and delays in dividing the estate. See [when a lawyer pays off](/en/guides/inheritance-lawyer-portugal).$t$, $t$[{"q": "If all the heirs are exempt, do I still have to file the report?", "a": "Yes. The exemption for the spouse, children and parents does not remove the duty to report, which is mandatory for every estate with assets."}, {"q": "Can I file the report without the declaration of heirs?", "a": "Yes, the report itself identifies the heirs. But the declaration of heirs will be needed straight afterwards for banks, registries and the division, so it is common to deal with both in parallel."}]$t$::jsonb),
  ($t$habilitacao-de-herdeiros$t$, 'en', $t$declaration-of-heirs-portugal$t$, $t$Declaration of heirs$t$, $t$Declaration of Heirs in Portugal: What It Is, Where and How Much$t$, $t$The Portuguese declaration of heirs (habilitação de herdeiros) explained: what it is for, where it is done (notary or Inheritance Desk), documents, costs and timing.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Declaration of heirs: what it is, where it is done and how much it costs$t$, $t$The declaration of heirs (habilitação de herdeiros) is the document that officially states who the heirs of a deceased person are. It can be made at a notary’s office or at the Inheritance Desk (Balcão das Heranças) of the registry offices, where the simplified procedure costs from around €150. There is no legal deadline, but banks, registries and insurers ask for it, so it is usually one of the first steps.$t$, $t$## What it is for
- Releasing and using the [bank accounts of the deceased](/en/guides/bank-accounts-of-a-deceased-person-portugal).
- Registering properties in the heirs’ names.
- Receiving insurance payouts, receivables or refunds.
- Preparing the [division of the estate](/en/guides/dividing-an-inheritance-in-portugal).

## Where it is done
- **Notary’s office**: by public deed. The price is not fixed and varies between notaries.
- **Inheritance Desk** (registry offices): a simplified procedure with set prices. It can also include registering the assets and, if there is agreement, dividing the estate.

## How it works
The estate administrator (or, at a notary, three people who know the family) declares who the heirs are and that there are no others with a better claim. The notary or registrar checks the documents and issues the declaration, which can be used with any institution.

## Usual documents
- Death certificate.
- Birth certificates of the heirs and, where relevant, marriage certificates.
- The will, or a certificate stating whether a will exists.
- Identification and tax numbers (NIF) of the heirs.
- If there are assets to register, the identification of the properties (land registry and tax references).

## When to speak to a lawyer
When there is a will, children from different relationships, heirs who have died (and are replaced by their children), heirs living abroad or doubts about who inherits. See [who inherits in Portugal](/en/guides/who-inherits-in-portugal).$t$, $t$[{"q": "Is there a deadline for the declaration of heirs?", "a": "There is no legal deadline. But without it you cannot use bank accounts or register properties, so it is best done early."}, {"q": "Does an heir living abroad have to be present?", "a": "Not necessarily. The declaration can be made by another heir or the estate administrator, and heirs abroad can be represented by a lawyer with a power of attorney."}]$t$::jsonb),
  ($t$contas-bancarias-do-falecido$t$, 'en', $t$bank-accounts-of-a-deceased-person-portugal$t$, $t$Bank accounts of a deceased person$t$, $t$Bank Accounts of a Deceased Person in Portugal: Find and Release$t$, $t$How to find the deceased’s accounts through the Bank of Portugal, which documents banks ask heirs for and why the accounts are frozen.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Bank accounts of a deceased person: how to find and release them$t$, $t$Once a Portuguese bank learns of a death, the deceased’s share of the accounts is frozen until the heirs present the documents. To find out which banks the person had accounts with, any heir can ask the Bank of Portugal for this information free of charge. To access the money, banks usually ask for the death certificate, the declaration of heirs and proof of the Stamp Duty position.$t$, $t$## Finding the accounts
The Bank of Portugal keeps a database of accounts opened in Portugal. With the death certificate, the declaration of heirs and their own identification, an heir can request the list of banks where the deceased held accounts. The request is free and can be made online.

## What the bank asks for
- Death certificate.
- [Declaration of heirs](/en/guides/declaration-of-heirs-portugal).
- Proof of the [death report to the Tax Office](/en/guides/reporting-a-death-to-the-tax-office-portugal) and of payment of, or exemption from, Stamp Duty.
- Identification of all heirs and, normally, the signature of all of them to withdraw or transfer the money.

## Joint accounts
If the account had other holders, only the deceased’s share forms part of the estate. The bank may freeze that share until the heirs have provided the declaration of heirs.

## Funeral expenses
Banks usually allow funeral expenses to be paid from the deceased’s account, on presentation of the invoices.

## Points of care
- Do not use the deceased’s account with cards or online access after the death: it may be treated as accepting the inheritance and cause conflict with the other heirs.
- If you suspect the estate has debts, first read [inheriting debts](/en/guides/inheriting-debts-in-portugal).

## When to speak to a lawyer
When the bank refuses or delays releasing the funds, when there are heirs abroad or when the heirs disagree. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Can the spouse keep using the joint account?", "a": "They can use their own share, but the deceased’s share belongs to the estate. Using the full balance without the heirs’ agreement can cause conflict and liability in the division."}, {"q": "How long does it take to release an account?", "a": "It depends mainly on the documents being complete, especially the declaration of heirs and the Stamp Duty position. With everything in order, banks usually resolve it within a few weeks."}]$t$::jsonb),
  ($t$cabeca-de-casal$t$, 'en', $t$estate-administrator-cabeca-de-casal-portugal$t$, $t$Estate administrator (cabeça de casal)$t$, $t$Estate Administrator (Cabeça de Casal) in Portugal: Role and Duties$t$, $t$Who the estate administrator (cabeça de casal) is in a Portuguese inheritance, their powers and duties, when they account to the other heirs and how they can be replaced.$t$, $t$Guide · Family and Inheritance Law$t$, $t$The estate administrator (cabeça de casal): who they are and what they must do$t$, $t$The cabeça de casal is the person who administers the estate until it is divided. As a rule, it is the surviving spouse; failing that, the executor or the closest heir. They file the death report with the Tax Office, manage the assets, collect rents and pay running expenses, and must account to the other heirs every year.$t$, $t$## Who it is
The law sets an order:
1. The surviving spouse, not judicially separated, if they are an heir or have a half share in the assets.
2. The executor, if the will names one.
3. Relatives who are heirs, preferring those of the closest degree and, among them, those who lived with the deceased.

The heirs can agree to choose someone else.

## What they do
- File the [death report with the Tax Office](/en/guides/reporting-a-death-to-the-tax-office-portugal).
- Manage the assets: maintain the properties, collect rents and pay expenses such as municipal property tax (IMI), condominium fees and insurance.
- Collect debts owed to the estate and sell produce or assets that would deteriorate.
- They cannot sell properties or make major decisions without the other heirs’ agreement.

## Accounting to the heirs
The estate administrator must account to the other heirs every year: what was received, what was paid and the balance. If they do not, the heirs can demand accounts in court.

## Replacement
They can be removed, for example, for hiding assets, mismanagement or failing in their duties. They can also ask to be excused in certain cases, such as old age or illness.

## When to speak to a lawyer
When there is distrust about how the assets are managed, accounts not rendered or a property occupied by only one heir. These disputes are best resolved early, before the division (see [heirs disagree](/en/guides/heirs-disagree-inventory-proceedings-portugal)).$t$, $t$[{"q": "Can the estate administrator sell the house in the estate?", "a": "Not alone. Selling estate property before the division requires the agreement of all the heirs."}, {"q": "Is the estate administrator paid for the role?", "a": "As a rule, the role is unpaid, but the estate administrator is entitled to be reimbursed for expenses incurred in administering the estate."}]$t$::jsonb),
  ($t$quem-sao-os-herdeiros$t$, 'en', $t$who-inherits-in-portugal$t$, $t$Who inherits in Portugal$t$, $t$Who Inherits in Portugal Without a Will: The Order of Heirs$t$, $t$Who inherits in Portugal when there is no will: spouse and children, parents, siblings and nephews and nieces, other relatives and the State. With examples.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Who inherits when there is no will$t$, $t$Without a will, Portuguese law calls the heirs in this order: first the spouse and children (or grandchildren); if there are no children, the spouse and parents (or grandparents); then siblings and nephews and nieces; then other relatives up to the fourth degree; and, failing all of them, the State. Each group only inherits if there is no one in the previous group.$t$, $t$## The legal order
1. **Spouse and descendants** (children and, in place of a child who has died, grandchildren).
2. **Spouse and ascendants** (parents and, failing them, grandparents), when there are no descendants.
3. **Siblings and their descendants** (nephews and nieces).
4. **Other relatives** up to the fourth degree, such as uncles, aunts and first cousins.
5. **The State**.

## How it is divided: examples
- **Spouse and children**: equal shares, but the spouse receives at least a quarter. With two children, each receives a third; with five children, the spouse receives a quarter and the children share the rest.
- **Spouse and parents**: the spouse receives two thirds and the parents one third.
- **Children only**: equal shares among them.

## Before dividing: the spouse’s half share
If the deceased was married under a community property regime, half of the joint assets already belongs to the surviving spouse. Only the other half, plus the deceased’s personal assets, forms the estate. See [surviving spouse’s rights](/en/guides/surviving-spouse-inheritance-rights-portugal).

## Common situations
- **Children from different relationships** all inherit equally.
- **Former spouse**: after divorce, they are no longer an heir.
- **De facto partner**: not a legal heir (see [de facto partners and inheritance](/en/guides/de-facto-partner-inheritance-rights-portugal)).
- **A child who has died**: their children take their place.

## With a will
A will can change this order, but only within the disposable portion: the spouse, children and parents are always entitled to a minimum share (see [forced heirship](/en/guides/forced-heirship-portugal)).

## Foreign nationals
If the deceased was a foreign national or lived abroad, another country’s law may apply. See [inheritance for foreigners](/en/guides/inheritance-for-foreigners-in-portugal).

## When to speak to a lawyer
When there are doubts about who inherits, unrecognised children, adoptions, marriages abroad or unknown heirs. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Do stepchildren inherit?", "a": "Not by law. Stepchildren only inherit if they are adopted or if the step-parent leaves them assets in a will, within the disposable portion."}, {"q": "Do siblings inherit if there is a spouse?", "a": "No. Where there is a spouse, children or parents, siblings are not called to inherit, unless by will."}]$t$::jsonb),
  ($t$legitima-e-quota-disponivel$t$, 'en', $t$forced-heirship-portugal$t$, $t$Forced heirship$t$, $t$Forced Heirship in Portugal: How Much You Can Leave to Anyone$t$, $t$Portuguese forced heirship (legítima) explained: who the protected heirs are and the disposable portion in each case for spouse, children and parents, with examples.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Forced heirship and the disposable portion: how much you can leave to anyone$t$, $t$In Portugal, the spouse, children and parents are forced heirs: they are entitled to a minimum share of the estate, the legítima, which they cannot be deprived of except by disinheritance. What remains is the disposable portion, which can be left by will or given to anyone. With a spouse and children, the reserved share is two thirds and the disposable portion one third.$t$, $t$## How much is reserved
- **Spouse and children**: reserved 2/3; disposable 1/3.
- **Spouse only**: reserved 1/2; disposable 1/2.
- **One child only**: reserved 1/2; disposable 1/2.
- **Two or more children, no spouse**: reserved 2/3; disposable 1/3.
- **Spouse and parents**: reserved 2/3; disposable 1/3.
- **Parents only**: reserved 1/2. **Grandparents only**: reserved 1/3.
- **No spouse, children or parents**: nothing is reserved; you can leave everything to anyone.

## How it is calculated
The assets existing at the date of death are added to the gifts made during life, and debts are deducted. The reserved share is calculated on that total. So a lifetime gift may have to be reduced if it exceeds the disposable portion (see [lifetime gifts and inheritance](/en/guides/lifetime-gifts-and-inheritance-portugal)).

## What you can do with the disposable portion
- Leave it by [will](/en/guides/making-a-will-in-portugal) to any person or institution: a de facto partner, stepchildren, friends, a charity.
- Give it to one of the heirs, who thus receives more than the others.

## Exceptions
- The reserved share is only lost through disinheritance, in very limited cases (see [can you disinherit a child?](/en/guides/disinheriting-a-child-in-portugal)).
- Since 2018, couples marrying under separation of property can mutually waive their status as forced heirs in the prenuptial agreement.
- Foreigners with assets in Portugal can, in some cases, choose another law to govern their succession (see [inheritance for foreigners](/en/guides/inheritance-for-foreigners-in-portugal)).

## When to speak to a lawyer
Before making a will or significant gifts, to make sure your wishes are carried out without being challenged later. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Can I leave the house to just one child?", "a": "Yes, provided its value does not exceed the disposable portion plus that child’s reserved share, or the other heirs receive the equivalent in other assets. Otherwise, the other children can ask for a reduction."}, {"q": "Can a will remove the spouse’s reserved share?", "a": "No. The spouse is a forced heir. They only lose that right through disinheritance, divorce or judicial separation, or by waiving it in the prenuptial agreement in marriages under separation of property."}]$t$::jsonb),
  ($t$direitos-do-conjuge-na-heranca$t$, 'en', $t$surviving-spouse-inheritance-rights-portugal$t$, $t$Surviving spouse’s rights$t$, $t$Surviving Spouse’s Inheritance Rights in Portugal: Share and Home$t$, $t$The surviving spouse’s rights in Portugal: half share of joint assets, inheritance share, forced heirship and the right to live in the family home.$t$, $t$Guide · Family and Inheritance Law$t$, $t$What the surviving spouse inherits: half share, inheritance share and the family home$t$, $t$The surviving spouse has rights on two levels. First, if they were married under a community property regime, they already own half of the joint assets (the meação). Then, they inherit from the other half, together with the children or the parents, and receive at least a quarter when inheriting alongside children. They also have a preferential right to keep the family home and its contents in the division.$t$, $t$## 1. Half share (meação)
- **Community of acquired property** (the most common regime): half of the assets acquired during the marriage belongs to the surviving spouse.
- **General community of property**: half of all the couple’s assets.
- **Separation of property**: there is no half share; the spouse only inherits.

## 2. Inheritance share
- With children: equal shares, but the spouse receives at least a quarter.
- With the deceased’s parents: two thirds.
- With no children or parents: everything.

The spouse is a forced heir, so they cannot be excluded from the estate by will (see [forced heirship](/en/guides/forced-heirship-portugal)).

## 3. The family home
In the division, the spouse has a preferential right to be allocated the right to live in the home they shared with the deceased and the right to use its contents. If the value of these rights exceeds their share, they may have to compensate the other heirs.

## When the spouse does not inherit
- If they were divorced or judicially separated at the date of death.
- If, married under separation of property, they mutually waived their status as heirs in the prenuptial agreement.

## Example
A couple married under community of acquired property, with two children and a jointly owned house worth €300,000. Half (€150,000) belongs to the spouse as their half share. The other half is the estate and is divided into three equal parts: €50,000 for the spouse and €50,000 for each child.

## When to speak to a lawyer
When there are children from another relationship, companies, property abroad or when the spouse wants to be sure of staying in the home. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Does the spouse pay Stamp Duty on what they inherit?", "a": "No. The spouse is exempt from the 10% inheritance Stamp Duty, as are children and parents. But they must be included in the report to the Tax Office."}, {"q": "Does the spouse get a life interest in everything?", "a": "Not by law. The spouse inherits full ownership of their share. A life interest in all the assets only exists if the deceased left it by will, within the limits of the law."}]$t$::jsonb),
  ($t$uniao-de-facto-e-heranca$t$, 'en', $t$de-facto-partner-inheritance-rights-portugal$t$, $t$De facto partners and inheritance$t$, $t$De Facto Partners and Inheritance in Portugal: What Rights Exist$t$, $t$A de facto partner is not a legal heir in Portugal, but has rights to the family home, a survivor’s pension and can inherit by will. Here is what applies.$t$, $t$Guide · Family and Inheritance Law$t$, $t$De facto partners and inheritance: what rights the surviving partner has$t$, $t$In Portugal, someone living in a de facto union (união de facto) is not their partner’s heir, even after many years. They can, however, stay in the family home for at least five years, receive a survivor’s pension and inherit assets by will, within the disposable portion. To protect a partner, a will is the main tool.$t$, $t$## The family home
- If the home belonged to the deceased, the surviving partner can continue living there for five years, with the right to use its contents. If the union had lasted more than five years, the period equals the length of the union.
- If the home belonged to both, the survivor has these rights exclusively over the whole.
- The right does not exist if the survivor owns a home in the same municipality, and lapses if they do not live in the home for more than a year.
- If the home was rented, the partner can, as a rule, continue the tenancy.

## Other rights
- Survivor’s pension and death grant from Social Security.
- Exemption from Stamp Duty on what they receive by will.

## Protecting your partner
- **A will**: you can leave them the disposable portion (see [forced heirship](/en/guides/forced-heirship-portugal)). With no children or parents, you can leave them everything.
- **Marriage**: makes the partner a forced heir.
- **Joint ownership of the home** and life insurance naming the partner as beneficiary.

## Proving the de facto union
Usually with a certificate from the parish council (junta de freguesia), together with a statement from both (or, after the death, from the survivor) that they had lived together for more than two years. If in doubt, it can be proven in court.

## When to speak to a lawyer
When the deceased’s children claim the home, when the union needs to be proven or when you want to plan your partner’s protection. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Can my partner’s children make me leave the house?", "a": "Not during the period of the right of residence provided by law, if the requirements are met. After that period, the survivor may still be entitled to stay as a tenant, under certain conditions."}, {"q": "How many years of de facto union are needed?", "a": "More than two years of living together in conditions similar to those of spouses for the de facto union to have legal effects."}]$t$::jsonb),
  ($t$heranca-com-dividas$t$, 'en', $t$inheriting-debts-in-portugal$t$, $t$Inheriting debts$t$, $t$Inheriting Debts in Portugal: Accept, Renounce or Use an Inventory$t$, $t$What to do when a Portuguese estate has debts: are heirs liable with their own assets? Renunciation, acceptance with the benefit of inventory and deadlines.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Inheriting debts: accept, renounce or accept with the benefit of inventory$t$, $t$In Portugal, heirs are not liable for the deceased’s debts with their own assets: debts are paid from the estate and only up to the value of those assets. The difference lies in the burden of proof. Those who accept with the benefit of inventory are protected by an official list of the assets; those who accept outright may have to prove that the estate is not enough. If debts exceed assets, you can renounce.$t$, $t$## The three options
- **Accept outright**: you receive the assets and the debts. You are liable for debts only up to the value of what you inherit but, if a creditor demands it, it is up to you to prove the estate does not have enough assets.
- **Accept with the benefit of inventory**: an inventory of the assets is made, and creditors can only be paid from the assets listed. This is the safest option when you are unsure what there is.
- **Renounce**: you give up the whole inheritance, with its assets and debts.

## How to renounce
- Renunciation must be express. If the estate includes property, it is done by public deed or authenticated private document.
- It is irrevocable and cannot be partial: you cannot keep the house and refuse the debts.
- On behalf of minor heirs, renunciation needs the Public Prosecutor’s authorisation.

## What happens to the renounced share
If a child renounces, their own children (the deceased’s grandchildren) may be called in their place and decide, in turn, whether to accept or renounce. If there is no one to represent them, the share goes to the other heirs.

## Points of care before deciding
- Do not use assets or money from the estate before deciding: it may be treated as acceptance.
- Ask the Bank of Portugal for the deceased’s credit report and check with the Tax Office and Social Security for any debts.
- The right to accept expires ten years after the heir learns they have been called to inherit, but a creditor or other interested party can ask the court to make the heir decide sooner.

## When to speak to a lawyer
Before accepting or renouncing an estate with debts, companies or personal guarantees, or where there are minor heirs. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area and [what to do when someone dies](/en/guides/what-to-do-when-someone-dies-in-portugal).$t$, $t$[{"q": "Does the spouse take on the deceased’s debts?", "a": "They are liable for the couple’s joint debts, under the rules of their property regime. The deceased’s own debts are paid by the estate, up to the value of the assets."}, {"q": "Can I renounce the inheritance and keep the house?", "a": "No. Renunciation covers the whole inheritance. Whoever renounces receives no assets at all."}]$t$::jsonb),
  ($t$partilha-de-heranca$t$, 'en', $t$dividing-an-inheritance-in-portugal$t$, $t$Dividing an inheritance$t$, $t$Dividing an Inheritance in Portugal: How It Works, Cost and Time$t$, $t$Dividing an estate in Portugal by agreement (notary, Inheritance Desk or authenticated document) or through inventory: steps, equalisation payments, taxes and costs.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Dividing an inheritance: how it is done, how much it costs and how long it takes$t$, $t$The division (partilha) is the act that splits the estate’s assets among the heirs. With everyone’s agreement, it is done by deed at a notary, at the Inheritance Desk or by an authenticated private document, within a few weeks. Without agreement, inventory proceedings are used, at a notary or in court, which can take years. Whoever receives more than their share pays the others the difference (tornas).$t$, $t$## Before the division
- [Declaration of heirs](/en/guides/declaration-of-heirs-portugal) and [death report to the Tax Office](/en/guides/reporting-a-death-to-the-tax-office-portugal).
- A list of assets and debts, with values agreed between the heirs.
- If the deceased was married, the spouse’s half share is separated first (see [surviving spouse’s rights](/en/guides/surviving-spouse-inheritance-rights-portugal)).

## Division by agreement
- **Notary**: by public deed; the price is not fixed.
- **Inheritance Desk**: a simplified procedure at the registry offices, with set prices, which can include the declaration of heirs, the division and registering the assets.
- **Authenticated private document**: prepared and authenticated by a lawyer, with registration of the properties.

## Equalisation payments (tornas)
If an heir receives assets worth more than their share, they pay the others the difference in cash: these are the tornas. If the excess relates to property, they also pay property transfer tax (IMT) and Stamp Duty on it.

## Without agreement: inventory
When the heirs cannot agree, or when the Public Prosecutor requires it to protect minor or incapacitated heirs, the division is made through inventory proceedings. We explain this in [heirs disagree](/en/guides/heirs-disagree-inventory-proceedings-portugal).

## What if the estate is never divided?
The estate can remain undivided for years, but this has costs: assets can only be sold with everyone’s agreement, decisions get harder with each generation and the undivided estate may be subject to the additional municipal property tax (AIMI). If the heirs just want to sell, see [selling an inherited house](/en/guides/selling-an-inherited-house-in-portugal).

## When to speak to a lawyer
When there are properties, companies, lifetime gifts to take into account, minor heirs or heirs abroad, or when values and equalisation payments need to be negotiated. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "How long does dividing an inheritance take?", "a": "With agreement and the documents in order, a few weeks. Through inventory proceedings, especially with opposition or appeals, it can take several years."}, {"q": "Is there a deadline to divide an inheritance?", "a": "There is no legal deadline to divide. But the death report to the Tax Office has a deadline, and keeping the estate undivided for a long time usually complicates matters."}]$t$::jsonb),
  ($t$herdeiros-nao-se-entendem-inventario$t$, 'en', $t$heirs-disagree-inventory-proceedings-portugal$t$, $t$Heirs disagree$t$, $t$Heirs Disagree in Portugal: Inventory Proceedings at a Notary or Court$t$, $t$What to do when heirs cannot agree in Portugal: inventory proceedings at a notary or in court, stages, bidding between heirs, costs and alternatives.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Heirs disagree: inventory proceedings at a notary or in court$t$, $t$When the heirs cannot agree, any of them can ask for the estate to be divided through inventory proceedings (inventário), at a notary’s office or in court. In the inventory, the assets are listed, objections are resolved and the assets are allocated by agreement or by bidding between the heirs. Since 2020, if proceedings begin at a notary, heirs representing more than half of the estate can ask for them to be moved to court.$t$, $t$## Notary or court
- Inventory proceedings can be requested at a notary’s office or at the district court.
- They must take place in court in certain cases, for example when they arise from other court proceedings or when there are minor, incapacitated or absent heirs and the Public Prosecutor requests it.
- Complex questions, such as the validity of a will or whether someone is an heir, may have to be decided in court.

## Main stages
1. Application for inventory and appointment of the [estate administrator](/en/guides/estate-administrator-cabeca-de-casal-portugal).
2. List of assets, submitted by the estate administrator.
3. Objections and claims from the other heirs: missing assets, values, debts, gifts.
4. A meeting of the interested parties, where agreement is sought.
5. Bidding: without agreement, the assets go to whoever bids most, and whoever receives more than their share pays equalisation payments.
6. The division map and the judge’s final decision.

## How long and how much
It depends heavily on the number of assets and the level of conflict. An inventory with objections and appeals can take years. There are court costs (or notary fees) and lawyer’s fees. When points of law are argued, or on appeal, representation by a lawyer is mandatory.

## Alternatives
- **Negotiation or mediation**: often resolves the essentials in weeks.
- **Selling an inheritance share**: an heir can sell their right to the estate, but the other heirs have a right of pre-emption.
- **Selling the property by agreement** and splitting the money (see [selling an inherited house](/en/guides/selling-an-inherited-house-in-portugal)).

## When to speak to a lawyer
As soon as the conflict arises: an heir occupying the house, hidden assets, accounts not rendered or lifetime gifts to take into account. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area and [dividing an inheritance](/en/guides/dividing-an-inheritance-in-portugal).$t$, $t$[{"q": "Can one heir block the sale of the estate house?", "a": "Before the division, yes: selling requires everyone’s agreement. Without agreement, the route is inventory proceedings, where the property is allocated to one heir or, in some cases, sold."}, {"q": "Does the heir living in the estate house have to pay rent?", "a": "Not automatically. But the other heirs may, in some cases, claim compensation for exclusive use of the property. It is a point to raise in the division."}]$t$::jsonb),
  ($t$doacoes-em-vida-e-heranca$t$, 'en', $t$lifetime-gifts-and-inheritance-portugal$t$, $t$Lifetime gifts and inheritance$t$, $t$Lifetime Gifts and Inheritance in Portugal: Collation and Tax$t$, $t$Gifts to children and others in Portugal: when they count towards the inheritance (collation), when they can be reduced to protect forced heirs, and which taxes apply.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Lifetime gifts: do they count towards the inheritance?$t$, $t$Yes, as a rule. Under Portuguese law, gifts to children are presumed to be an advance on their inheritance: in the division, the value given is taken into account to equalise the heirs (collation), unless the donor waived it. In addition, no gift may infringe the forced heirs’ reserved share: if it does, it can be reduced after the death.$t$, $t$## Collation: equalising the children
- What a child received as a gift is set against their share of the inheritance, so that everyone is on an equal footing.
- The donor can waive collation in the gift or in a will. In that case, the gift is charged to the disposable portion and the child keeps the advantage, as long as it does not exceed that limit.

## Reduction to protect forced heirs
If the gifts together exceed the disposable portion, the forced heirs can ask for them to be reduced as far as needed to make up their reserved share (see [forced heirship](/en/guides/forced-heirship-portugal)).

## Taxes
- **To a spouse, de facto partner, children, grandchildren, parents or grandparents**: exempt from the 10% Stamp Duty; if the gift is a property, 0.8% Stamp Duty is paid on its tax value.
- **To anyone else**: 10% Stamp Duty and, for property, also 0.8%.

## Common forms
- Gift of property by public deed or authenticated private document.
- Gift with a reserved life interest: parents give the house to their children but keep living in it and receiving rents until they die.
- Once accepted, a gift can only be revoked in exceptional cases, such as serious ingratitude.

## When to speak to a lawyer
Before giving away a property or a company, especially when there are several children, children from different relationships or a child who should be compensated for caring for the parents. See also [making a will](/en/guides/making-a-will-in-portugal) and the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Does giving the house to one child harm the others?", "a": "Not necessarily: as a rule, the value given is deducted from that child’s share of the inheritance. That is not the case only if collation was waived, and even then within the limit of the disposable portion."}, {"q": "Does giving during my lifetime save tax?", "a": "Between parents and children, both gifts and inheritance are exempt from the 10% rate, but gifts of property pay 0.8%. The decision should mainly consider the family and the donor’s own protection, not just tax."}]$t$::jsonb),
  ($t$deserdar-um-filho$t$, 'en', $t$disinheriting-a-child-in-portugal$t$, $t$Disinheriting a child$t$, $t$Can You Disinherit a Child in Portugal? Grounds, Form and Alternatives$t$, $t$When Portuguese law allows disinheriting a child or another forced heir: the grounds, how it is done in a will, how it can be challenged and the alternatives.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Can you disinherit a child in Portugal?$t$, $t$Only in very limited cases. Portuguese law allows a child (or the spouse or parents) to be disinherited only on serious grounds listed in the law, such as a conviction for an intentional crime against the person leaving the estate or their family, or an unjustified refusal to provide maintenance. Disinheritance must be made in a will, expressly stating the ground. Estrangement or lack of contact is not enough.$t$, $t$## Accepted grounds
- A conviction for an intentional crime against the person, property or honour of the person leaving the estate, their spouse, descendants, ascendants, adoptive parent or adopted child, where the sentence exceeds six months’ imprisonment.
- A conviction for malicious accusation or perjury against those persons.
- Refusal, without just cause, to provide the maintenance owed to the person leaving the estate or their spouse.

## How it is done
In a [will](/en/guides/making-a-will-in-portugal), expressly stating the ground. The disinherited person can challenge the disinheritance in court, arguing that the ground does not exist, within two years of the will being opened.

## Effects
The disinherited person loses their reserved share, but their own children (the grandchildren of the person leaving the estate) may be called in their place.

## Alternatives when there is no legal ground
- Leave the disposable portion to other heirs or people (see [forced heirship](/en/guides/forced-heirship-portugal)), reducing the child’s share to the legal minimum.
- Plan lifetime gifts, within the limits of the law (see [lifetime gifts](/en/guides/lifetime-gifts-and-inheritance-portugal)).

## Unworthiness
Different from disinheritance, unworthiness excludes from the inheritance someone who, for example, killed or tried to kill the person leaving the estate or prevented them from making a will. It can be declared by the court even without a will.

## When to speak to a lawyer
Before drafting a disinheritance: a poorly grounded clause almost always leads to litigation and can be annulled. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Can I disinherit a child who has not spoken to me for years?", "a": "No. Estrangement or a poor relationship are not grounds for disinheritance. You can, however, leave the disposable portion to other people."}, {"q": "Can I disinherit my spouse?", "a": "A spouse can be disinherited on the same serious grounds set out in the law. Otherwise, they only stop being an heir through divorce or judicial separation."}]$t$::jsonb),
  ($t$advogado-de-herancas$t$, 'en', $t$inheritance-lawyer-portugal$t$, $t$Do I need an inheritance lawyer?$t$, $t$Do I Need a Lawyer for an Inheritance in Portugal? When It Pays$t$, $t$When a lawyer is useful (or mandatory) for an inheritance in Portugal: declaration of heirs, division, inventory, wills and heirs abroad. How fees are set.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Do I need a lawyer to deal with an inheritance in Portugal?$t$, $t$Not always. A simple estate, with few assets, heirs in agreement and no will, can be handled directly at the Inheritance Desk. A lawyer pays off when there are properties or companies, a will, lifetime gifts, debts, minor heirs or heirs abroad, or disagreement. In inventory proceedings, when points of law are argued, representation by a lawyer is mandatory.$t$, $t$## What a lawyer does in an inheritance
- Organises the steps and deadlines, including the [death report to the Tax Office](/en/guides/reporting-a-death-to-the-tax-office-portugal) and the [declaration of heirs](/en/guides/declaration-of-heirs-portugal).
- Identifies assets, accounts and debts, and advises on accepting or renouncing (see [inheriting debts](/en/guides/inheriting-debts-in-portugal)).
- Calculates the reserved shares, the gifts to take into account and the equalisation payments, and negotiates the division.
- Prepares and authenticates the division and registers the properties.
- Represents heirs in [inventory proceedings](/en/guides/heirs-disagree-inventory-proceedings-portugal) and in court.
- Represents heirs abroad under a power of attorney.

## When it pays most
- Heirs who disagree or an heir occupying the house.
- A will, lifetime gifts or children from different relationships.
- Minor or incapacitated heirs, or heirs abroad.
- Companies, properties with registration problems or estates with debts.
- Planning: a [will](/en/guides/making-a-will-in-portugal) and gifts before death.

## Fees
These depend on the work involved, the value and complexity of the estate and whether there is a dispute. After the first consultation, we send a clear fee proposal before starting.

## When to contact us
As early as possible, ideally before the death report to the Tax Office: that is when the assets are organised and mistakes that delay the division are avoided. We advise in Portuguese, English and French. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Can one lawyer represent all the heirs?", "a": "Yes, when the heirs agree and there are no conflicting interests. If a conflict arises between them, each heir should have their own lawyer."}, {"q": "Do you help heirs who live outside Portugal?", "a": "Yes. Consultations can take place by video call and, with a power of attorney, the lawyer handles every step in Portugal."}]$t$::jsonb),
  ($t$o-que-fazer-quando-alguem-morre$t$, 'fr', $t$que-faire-apres-un-deces-au-portugal$t$, $t$Que faire après un décès$t$, $t$Que faire après un décès au Portugal : démarches et délais$t$, $t$Les démarches après un décès au Portugal : acte de décès, déclaration aux impôts, habilitation d’héritiers, comptes bancaires et partage de la succession.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Que faire après le décès d’un proche au Portugal : démarches et délais$t$, $t$Après un décès au Portugal, un délai ne doit pas être manqué : la déclaration du décès aux impôts (Finanças), au plus tard à la fin du troisième mois suivant celui du décès. Les autres étapes suivent un ordre logique : obtenir l’acte de décès, savoir s’il existe un testament, faire l’habilitation d’héritiers, identifier les biens et les dettes et, enfin, partager la succession. Ce guide explique chaque étape et renvoie aux réponses détaillées.$t$, $t$## 1. Les premiers jours
- Le décès est enregistré à l’état civil (Conservatória do Registo Civil), en général par les pompes funèbres. Demandez l’acte de décès : il sera nécessaire à presque toutes les étapes.
- Auprès de la Sécurité sociale portugaise, la famille peut avoir droit à une allocation décès, au remboursement des frais d’obsèques et, le cas échéant, à une pension de réversion.

## 2. Savoir s’il existe un testament
Vous pouvez demander un certificat indiquant si la personne a laissé un testament ou un acte de donation. Le testament change qui hérite et dans quelle proportion (voir [réserve héréditaire](/fr/guides/reserve-hereditaire-au-portugal)).

## 3. Déclaration aux impôts (délai légal)
L’administrateur de la succession (cabeça de casal) doit déclarer le décès et lister les biens aux impôts au plus tard à la fin du troisième mois suivant celui du décès, même si personne ne paie d’impôt. Nous l’expliquons dans [déclaration de décès aux impôts](/fr/guides/declaration-de-deces-aux-impots-au-portugal).

## 4. Habilitation d’héritiers
C’est le document qui prouve qui sont les héritiers. Les banques, registres et assureurs le demandent. Voir [habilitation d’héritiers](/fr/guides/habilitation-d-heritiers-au-portugal).

## 5. Biens, comptes et dettes
Identifiez les immeubles, comptes, véhicules, assurances et dettes. La Banque du Portugal indique gratuitement dans quelles banques le défunt avait des comptes (voir [comptes bancaires du défunt](/fr/guides/comptes-bancaires-du-defunt-au-portugal)). Si les dettes dépassent les biens, lisez [succession avec dettes](/fr/guides/succession-avec-dettes-au-portugal) avant d’accepter.

## 6. Le partage
Tant que le partage n’est pas fait, les biens appartiennent à tous les héritiers en indivision et sont gérés par l’[administrateur de la succession](/fr/guides/administrateur-de-la-succession-cabeca-de-casal). Le partage peut se faire à l’amiable ou, faute d’accord, par une procédure d’inventaire (voir [partage de succession](/fr/guides/partage-de-succession-au-portugal)).

## Héritiers ou biens à l’étranger
Si le défunt était étranger ou résidait à l’étranger, voir aussi [succession des étrangers au Portugal](/fr/guides/succession-des-etrangers-au-portugal).

## Quand consulter une avocate
En présence d’un testament, d’héritiers mineurs ou vivant à l’étranger, d’immeubles, de sociétés, de dettes ou d’un désaccord familial. Voir [faut-il un avocat pour une succession ?](/fr/guides/avocat-succession-au-portugal) et le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Quel est le délai le plus important après un décès au Portugal ?", "a": "La déclaration du décès aux impôts, au plus tard à la fin du troisième mois suivant celui du décès. L’habilitation d’héritiers et le partage n’ont pas de délai légal fixe, mais il vaut mieux ne pas les repousser."}, {"q": "Qui s’occupe de ces démarches ?", "a": "En règle générale, l’administrateur de la succession, qui est normalement le conjoint survivant ou, à défaut, l’héritier le plus proche. Il peut être représenté par un avocat."}]$t$::jsonb),
  ($t$participacao-obito-financas$t$, 'fr', $t$declaration-de-deces-aux-impots-au-portugal$t$, $t$Déclaration de décès aux impôts$t$, $t$Déclaration de décès aux impôts au Portugal : délai et biens$t$, $t$Comment déclarer un décès aux impôts portugais (formulaire Modelo 1 du droit de timbre) : délai de trois mois, déclarant, biens à lister et conséquences d’un retard.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Déclaration de décès aux impôts : délai et démarche$t$, $t$L’administrateur de la succession (cabeça de casal) doit déposer aux impôts portugais la déclaration de décès (Modelo 1 do Imposto do Selo) au plus tard à la fin du troisième mois suivant celui du décès. Elle identifie les héritiers et liste les biens. L’obligation existe même lorsque tous les héritiers sont exonérés, comme le conjoint et les enfants.$t$, $t$## Qui déclare et quand
- C’est l’administrateur de la succession qui déclare (voir [l’administrateur de la succession](/fr/guides/administrateur-de-la-succession-cabeca-de-casal)), dans un bureau des impôts ou sur le portail fiscal.
- Délai : jusqu’à la fin du troisième mois suivant celui du décès. Par exemple, pour un décès en mars, le délai expire le 30 juin.
- Pour un motif justifié, le chef du bureau des impôts peut prolonger le délai jusqu’à 60 jours.

## Ce qu’on déclare
- L’identité du défunt et de tous les héritiers et légataires.
- Les biens : immeubles, dépôts bancaires, véhicules, participations dans des sociétés, créances et autres valeurs.
- Les dettes et charges de la succession.
- Les documents : acte de décès, testament (le cas échéant) et, selon les cas, l’habilitation d’héritiers.

## À quoi elle sert
- Elle calcule le [droit de timbre](/fr/guides/droits-de-succession-au-portugal) dû par les héritiers non exonérés.
- Elle attribue un numéro fiscal à la succession indivise, qui reçoit ensuite, par exemple, les avis de taxe foncière (IMI) des immeubles.
- Elle permet d’obtenir le document que les banques demandent pour débloquer les comptes.

## En cas de retard
Le dépôt hors délai entraîne une amende. Même si le délai est dépassé, déposez la déclaration au plus vite : sans elle, les comptes et les immeubles ne peuvent pas être régularisés.

## Autres obligations fiscales
Les revenus du défunt de l’année du décès doivent aussi être déclarés dans la déclaration d’impôt sur le revenu (IRS) de l’année suivante.

## Quand consulter une avocate
En présence de nombreux biens, d’immeubles, de sociétés, de biens à l’étranger ou d’héritiers imposables. Une liste de biens bien faite évite les rectifications et les retards dans le partage. Voir [quand un avocat est utile](/fr/guides/avocat-succession-au-portugal).$t$, $t$[{"q": "Si tous les héritiers sont exonérés, faut-il faire la déclaration ?", "a": "Oui. L’exonération du conjoint, des enfants et des parents ne dispense pas de la déclaration, obligatoire pour toute succession comportant des biens."}, {"q": "Puis-je faire la déclaration sans l’habilitation d’héritiers ?", "a": "Oui, la déclaration identifie elle-même les héritiers. Mais l’habilitation sera nécessaire juste après pour les banques, les registres et le partage : on traite souvent les deux en parallèle."}]$t$::jsonb),
  ($t$habilitacao-de-herdeiros$t$, 'fr', $t$habilitation-d-heritiers-au-portugal$t$, $t$Habilitation d’héritiers$t$, $t$Habilitation d’héritiers au Portugal : définition, démarche et coût$t$, $t$L’habilitation d’héritiers portugaise expliquée : à quoi elle sert, où la faire (notaire ou guichet des successions), documents, coûts et délais.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Habilitation d’héritiers : ce que c’est, où la faire et combien elle coûte$t$, $t$L’habilitation d’héritiers (habilitação de herdeiros), l’équivalent de l’acte de notoriété, est le document qui établit officiellement qui sont les héritiers d’une personne décédée. Elle peut être faite chez un notaire ou au guichet des successions (Balcão das Heranças) des bureaux d’état civil, où la procédure simplifiée coûte à partir d’environ 150 €. Elle n’a pas de délai légal, mais les banques, registres et assureurs la demandent : c’est donc en général l’une des premières démarches.$t$, $t$## À quoi elle sert
- Débloquer et utiliser les [comptes bancaires du défunt](/fr/guides/comptes-bancaires-du-defunt-au-portugal).
- Inscrire les immeubles au nom des héritiers.
- Percevoir des assurances, des créances ou des remboursements.
- Préparer le [partage de la succession](/fr/guides/partage-de-succession-au-portugal).

## Où la faire
- **Notaire** : par acte authentique. Le prix est libre et varie d’un notaire à l’autre.
- **Guichet des successions** (bureaux du registre) : procédure simplifiée à prix fixés. Elle peut inclure l’inscription des biens et, en cas d’accord, le partage.

## Comment ça marche
L’administrateur de la succession (ou, chez le notaire, trois personnes connaissant la famille) déclare qui sont les héritiers et qu’il n’en existe pas d’autres ayant un meilleur droit. Le notaire ou le conservateur vérifie les documents et établit l’habilitation, utilisable auprès de n’importe quel organisme.

## Documents habituels
- Acte de décès.
- Actes de naissance des héritiers et, le cas échéant, de mariage.
- Testament, ou certificat indiquant s’il existe un testament.
- Pièces d’identité et numéros fiscaux (NIF) des héritiers.
- S’il y a des biens à inscrire, l’identification des immeubles (références cadastrales et foncières).

## Quand consulter une avocate
En présence d’un testament, d’enfants de différentes unions, d’héritiers décédés (remplacés par leurs enfants), d’héritiers vivant à l’étranger ou de doutes sur qui hérite. Voir [qui hérite au Portugal](/fr/guides/qui-herite-au-portugal).$t$, $t$[{"q": "L’habilitation d’héritiers a-t-elle un délai ?", "a": "Pas de délai légal. Mais sans elle, on ne peut ni utiliser les comptes ni inscrire les immeubles : mieux vaut la faire tôt."}, {"q": "Un héritier vivant à l’étranger doit-il être présent ?", "a": "Pas nécessairement. L’habilitation peut être faite par un autre héritier ou par l’administrateur de la succession, et les héritiers à l’étranger peuvent être représentés par un avocat muni d’une procuration."}]$t$::jsonb),
  ($t$contas-bancarias-do-falecido$t$, 'fr', $t$comptes-bancaires-du-defunt-au-portugal$t$, $t$Comptes bancaires du défunt$t$, $t$Comptes bancaires du défunt au Portugal : les trouver et les débloquer$t$, $t$Comment retrouver les comptes du défunt via la Banque du Portugal, quels documents la banque demande aux héritiers et pourquoi les comptes sont bloqués.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Comptes bancaires du défunt : comment les retrouver et les débloquer$t$, $t$Dès qu’une banque portugaise apprend le décès, la part du défunt dans les comptes est bloquée jusqu’à ce que les héritiers présentent les documents. Pour savoir dans quelles banques la personne avait des comptes, tout héritier peut demander gratuitement cette information à la Banque du Portugal. Pour accéder à l’argent, les banques demandent en général l’acte de décès, l’habilitation d’héritiers et la justification de la situation au droit de timbre.$t$, $t$## Retrouver les comptes
La Banque du Portugal tient une base de données des comptes ouverts au Portugal. Avec l’acte de décès, l’habilitation d’héritiers et sa pièce d’identité, un héritier peut demander la liste des banques où le défunt avait des comptes. La demande est gratuite et peut se faire en ligne.

## Ce que demande la banque
- L’acte de décès.
- L’[habilitation d’héritiers](/fr/guides/habilitation-d-heritiers-au-portugal).
- La preuve de la [déclaration aux impôts](/fr/guides/declaration-de-deces-aux-impots-au-portugal) et du paiement ou de l’exonération du droit de timbre.
- L’identité de tous les héritiers et, en général, la signature de tous pour retirer ou virer l’argent.

## Comptes joints
Si le compte avait d’autres titulaires, seule la part du défunt entre dans la succession. La banque peut bloquer cette part jusqu’à l’habilitation des héritiers.

## Frais d’obsèques
Les banques acceptent en général le paiement des frais d’obsèques depuis le compte du défunt, sur présentation des factures.

## Précautions
- N’utilisez pas le compte du défunt par carte ou accès en ligne après le décès : cela peut valoir acceptation de la succession et créer des conflits avec les autres héritiers.
- Si vous soupçonnez des dettes, lisez d’abord [succession avec dettes](/fr/guides/succession-avec-dettes-au-portugal).

## Quand consulter une avocate
Lorsque la banque refuse ou retarde le déblocage des fonds, lorsqu’il y a des héritiers à l’étranger ou que les héritiers ne s’entendent pas. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Le conjoint peut-il continuer à utiliser le compte joint ?", "a": "Il peut utiliser sa propre part, mais la part du défunt appartient à la succession. Utiliser la totalité sans l’accord des héritiers peut créer des conflits et engager sa responsabilité lors du partage."}, {"q": "Combien de temps faut-il pour débloquer un compte ?", "a": "Cela dépend surtout de la complétude des documents, en particulier l’habilitation et la situation au droit de timbre. Avec un dossier complet, la banque règle en général la question en quelques semaines."}]$t$::jsonb),
  ($t$cabeca-de-casal$t$, 'fr', $t$administrateur-de-la-succession-cabeca-de-casal$t$, $t$Administrateur de la succession$t$, $t$Administrateur de la succession (cabeça de casal) au Portugal$t$, $t$Qui est l’administrateur de la succession (cabeça de casal) au Portugal, ses pouvoirs et devoirs, la reddition des comptes aux héritiers et son remplacement.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$L’administrateur de la succession (cabeça de casal) : qui il est et ce qu’il doit faire$t$, $t$Le cabeça de casal est la personne qui administre la succession jusqu’au partage. En règle générale, c’est le conjoint survivant ; à défaut, l’exécuteur testamentaire ou l’héritier le plus proche. Il dépose la déclaration de décès aux impôts, gère les biens, encaisse les loyers et paie les dépenses courantes, et doit rendre des comptes aux autres héritiers chaque année.$t$, $t$## Qui c’est
La loi fixe un ordre :
1. Le conjoint survivant, non séparé judiciairement, s’il est héritier ou a une moitié des biens communs.
2. L’exécuteur testamentaire, si le testament le désigne.
3. Les parents héritiers, en préférant les plus proches en degré et, parmi eux, ceux qui vivaient avec le défunt.

Les héritiers peuvent, d’un commun accord, choisir une autre personne.

## Ce qu’il fait
- Il dépose la [déclaration de décès aux impôts](/fr/guides/declaration-de-deces-aux-impots-au-portugal).
- Il administre les biens : entretien des immeubles, encaissement des loyers, paiement de la taxe foncière (IMI), des charges de copropriété ou des assurances.
- Il peut recouvrer les créances de la succession et vendre les fruits ou les biens périssables.
- Il ne peut ni vendre des immeubles ni prendre de décisions importantes sans l’accord des autres héritiers.

## Reddition des comptes
L’administrateur doit rendre des comptes chaque année aux autres héritiers : ce qu’il a reçu, ce qu’il a payé et le solde. À défaut, les héritiers peuvent les exiger en justice.

## Remplacement
Il peut être révoqué, par exemple s’il dissimule des biens, gère mal ou manque à ses devoirs. Il peut aussi demander à être déchargé dans certains cas, comme le grand âge ou la maladie.

## Quand consulter une avocate
En cas de méfiance sur la gestion des biens, de comptes non rendus ou d’un immeuble occupé par un seul héritier. Ces conflits se règlent mieux tôt, avant le partage (voir [héritiers en désaccord](/fr/guides/heritiers-en-desaccord-inventaire-au-portugal)).$t$, $t$[{"q": "L’administrateur de la succession peut-il vendre la maison ?", "a": "Pas seul. La vente d’un immeuble de la succession avant le partage exige l’accord de tous les héritiers."}, {"q": "L’administrateur est-il rémunéré ?", "a": "En règle générale, la fonction est gratuite, mais l’administrateur a droit au remboursement des dépenses engagées pour administrer la succession."}]$t$::jsonb),
  ($t$quem-sao-os-herdeiros$t$, 'fr', $t$qui-herite-au-portugal$t$, $t$Qui hérite au Portugal$t$, $t$Qui hérite au Portugal sans testament : l’ordre des héritiers$t$, $t$Qui hérite au Portugal sans testament : conjoint et enfants, parents, frères et sœurs et neveux, autres parents et l’État. Avec des exemples de répartition.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Qui hérite quand il n’y a pas de testament$t$, $t$Sans testament, la loi portugaise appelle les héritiers dans cet ordre : d’abord le conjoint et les enfants (ou petits-enfants) ; à défaut d’enfants, le conjoint et les parents (ou grands-parents) ; puis les frères et sœurs et les neveux ; puis les autres parents jusqu’au quatrième degré ; et, à défaut de tous, l’État. Chaque groupe n’hérite que s’il n’y a personne dans le groupe précédent.$t$, $t$## L’ordre légal
1. **Conjoint et descendants** (enfants et, à la place d’un enfant prédécédé, petits-enfants).
2. **Conjoint et ascendants** (parents et, à défaut, grands-parents), en l’absence de descendants.
3. **Frères et sœurs et leurs descendants** (neveux et nièces).
4. **Autres parents** jusqu’au quatrième degré, comme les oncles, tantes et cousins germains.
5. **L’État**.

## Répartition : exemples
- **Conjoint et enfants** : parts égales, mais le conjoint reçoit au moins un quart. Avec deux enfants, chacun reçoit un tiers ; avec cinq enfants, le conjoint reçoit un quart et les enfants se partagent le reste.
- **Conjoint et parents** : le conjoint reçoit deux tiers et les parents un tiers.
- **Enfants seuls** : parts égales entre eux.

## Avant le partage : la moitié du conjoint
Si le défunt était marié sous un régime de communauté, la moitié des biens communs appartient déjà au conjoint survivant. Seule l’autre moitié, plus les biens propres du défunt, forme la succession. Voir [droits du conjoint survivant](/fr/guides/droits-du-conjoint-survivant-au-portugal).

## Cas fréquents
- **Enfants de différentes unions** : ils héritent tous à égalité.
- **Ex-conjoint** : après le divorce, il n’est plus héritier.
- **Partenaire en union de fait** : il n’est pas héritier légal (voir [union de fait et succession](/fr/guides/union-de-fait-et-succession-au-portugal)).
- **Enfant prédécédé** : ses enfants prennent sa place.

## Avec un testament
Un testament peut modifier cet ordre, mais seulement dans la limite de la quotité disponible : le conjoint, les enfants et les parents ont toujours droit à une part minimale (voir [réserve héréditaire](/fr/guides/reserve-hereditaire-au-portugal)).

## Ressortissants étrangers
Si le défunt était étranger ou résidait à l’étranger, la loi d’un autre pays peut s’appliquer. Voir [succession des étrangers](/fr/guides/succession-des-etrangers-au-portugal).

## Quand consulter une avocate
En cas de doute sur qui hérite, d’enfants non reconnus, d’adoptions, de mariages à l’étranger ou d’héritiers inconnus. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Les beaux-enfants héritent-ils ?", "a": "Pas selon la loi. Les beaux-enfants n’héritent que s’ils ont été adoptés ou si le beau-parent leur lègue des biens par testament, dans la quotité disponible."}, {"q": "Les frères et sœurs héritent-ils s’il y a un conjoint ?", "a": "Non. En présence d’un conjoint, d’enfants ou de parents, les frères et sœurs ne sont pas appelés à la succession, sauf par testament."}]$t$::jsonb),
  ($t$legitima-e-quota-disponivel$t$, 'fr', $t$reserve-hereditaire-au-portugal$t$, $t$Réserve héréditaire$t$, $t$Réserve héréditaire au Portugal : ce que l’on peut léguer librement$t$, $t$La réserve héréditaire portugaise (legítima) : qui sont les héritiers réservataires et quelle est la quotité disponible selon le conjoint, les enfants et les parents.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Réserve héréditaire et quotité disponible : ce que l’on peut léguer librement$t$, $t$Au Portugal, le conjoint, les enfants et les parents sont des héritiers réservataires : ils ont droit à une part minimale de la succession, la legítima, dont ils ne peuvent être privés, sauf exhérédation. Le reste est la quotité disponible, qui peut être léguée par testament ou donnée à qui l’on veut. Avec un conjoint et des enfants, la réserve est de deux tiers et la quotité disponible d’un tiers.$t$, $t$## Montant de la réserve
- **Conjoint et enfants** : réserve de 2/3 ; quotité disponible de 1/3.
- **Conjoint seul** : réserve de 1/2 ; quotité disponible de 1/2.
- **Un seul enfant** : réserve de 1/2 ; quotité disponible de 1/2.
- **Deux enfants ou plus, sans conjoint** : réserve de 2/3 ; quotité disponible de 1/3.
- **Conjoint et parents** : réserve de 2/3 ; quotité disponible de 1/3.
- **Parents seuls** : réserve de 1/2. **Grands-parents seuls** : réserve de 1/3.
- **Ni conjoint, ni enfants, ni parents** : pas de réserve ; vous pouvez tout léguer à qui vous voulez.

## Comment la calculer
On additionne les biens existant au décès et les donations faites de son vivant, puis on déduit les dettes. La réserve se calcule sur ce total. Une donation peut donc devoir être réduite si elle dépasse la quotité disponible (voir [donations et succession](/fr/guides/donations-et-succession-au-portugal)).

## Que faire de la quotité disponible
- La léguer par [testament](/fr/guides/faire-un-testament-au-portugal) à toute personne ou institution : partenaire en union de fait, beaux-enfants, amis, association.
- L’attribuer à l’un des héritiers, qui reçoit ainsi plus que les autres.

## Exceptions
- La réserve ne se perd que par exhérédation, dans des cas très limités (voir [peut-on déshériter un enfant ?](/fr/guides/desheriter-un-enfant-au-portugal)).
- Depuis 2018, les futurs époux qui se marient sous séparation de biens peuvent renoncer réciproquement à leur qualité d’héritier réservataire dans le contrat de mariage.
- Les étrangers ayant des biens au Portugal peuvent, dans certains cas, choisir une autre loi pour leur succession (voir [succession des étrangers](/fr/guides/succession-des-etrangers-au-portugal)).

## Quand consulter une avocate
Avant de rédiger un testament ou de faire des donations importantes, pour que votre volonté soit respectée sans contestation ultérieure. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Puis-je léguer la maison à un seul enfant ?", "a": "Oui, si sa valeur ne dépasse pas la quotité disponible plus la réserve de cet enfant, ou si les autres héritiers reçoivent l’équivalent en d’autres biens. Sinon, les autres enfants peuvent demander la réduction."}, {"q": "Un testament peut-il priver le conjoint de sa réserve ?", "a": "Non. Le conjoint est héritier réservataire. Il ne perd ce droit que par exhérédation, divorce ou séparation judiciaire, ou par renonciation dans le contrat de mariage en cas de séparation de biens."}]$t$::jsonb),
  ($t$direitos-do-conjuge-na-heranca$t$, 'fr', $t$droits-du-conjoint-survivant-au-portugal$t$, $t$Droits du conjoint survivant$t$, $t$Droits du conjoint survivant au Portugal : part et logement familial$t$, $t$Les droits du conjoint survivant au Portugal : moitié des biens communs, part successorale, réserve héréditaire et droit d’habitation du logement familial.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Ce dont hérite le conjoint : moitié des biens communs, part et logement familial$t$, $t$Le conjoint survivant a des droits à deux niveaux. D’abord, s’il était marié sous un régime de communauté, il est déjà propriétaire de la moitié des biens communs (la meação). Ensuite, il hérite de l’autre moitié, avec les enfants ou les parents, et reçoit au moins un quart en concours avec des enfants. Il a en outre un droit préférentiel à conserver le logement familial et son mobilier lors du partage.$t$, $t$## 1. Moitié des biens communs (meação)
- **Communauté d’acquêts** (le régime le plus courant) : la moitié des biens acquis pendant le mariage appartient au conjoint survivant.
- **Communauté universelle** : la moitié de tous les biens du couple.
- **Séparation de biens** : pas de moitié ; le conjoint hérite seulement.

## 2. Part successorale
- Avec des enfants : parts égales, mais le conjoint reçoit au minimum un quart.
- Avec les parents du défunt : deux tiers.
- Sans enfants ni parents : la totalité.

Le conjoint est héritier réservataire : il ne peut pas être écarté de la succession par testament (voir [réserve héréditaire](/fr/guides/reserve-hereditaire-au-portugal)).

## 3. Le logement familial
Lors du partage, le conjoint a un droit préférentiel à se voir attribuer le droit d’habitation du logement où il vivait avec le défunt et le droit d’usage du mobilier. Si la valeur de ces droits dépasse sa part, il peut devoir indemniser les autres héritiers.

## Quand le conjoint n’hérite pas
- S’il était divorcé ou séparé judiciairement au moment du décès.
- Si, mariés sous séparation de biens, les époux ont renoncé réciproquement à leur qualité d’héritier dans le contrat de mariage.

## Exemple
Un couple marié sous la communauté d’acquêts, avec deux enfants et une maison commune de 300 000 €. La moitié (150 000 €) appartient au conjoint au titre de sa meação. L’autre moitié forme la succession et se divise en trois parts égales : 50 000 € pour le conjoint et 50 000 € pour chaque enfant.

## Quand consulter une avocate
En présence d’enfants d’une autre union, de sociétés, de biens à l’étranger ou lorsque le conjoint veut s’assurer de rester dans le logement. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Le conjoint paie-t-il le droit de timbre sur ce dont il hérite ?", "a": "Non. Le conjoint est exonéré du droit de timbre de 10 % sur les successions, comme les enfants et les parents. Mais il doit figurer dans la déclaration aux impôts."}, {"q": "Le conjoint a-t-il l’usufruit de tous les biens ?", "a": "Pas selon la loi. Le conjoint hérite en pleine propriété de sa part. L’usufruit de tous les biens n’existe que si le défunt l’a prévu par testament, dans les limites légales."}]$t$::jsonb),
  ($t$uniao-de-facto-e-heranca$t$, 'fr', $t$union-de-fait-et-succession-au-portugal$t$, $t$Union de fait et succession$t$, $t$Union de fait et succession au Portugal : droits du partenaire$t$, $t$Le partenaire en union de fait n’est pas héritier légal au Portugal, mais il a droit au logement familial, à une pension de réversion et peut hériter par testament.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Union de fait et succession : les droits du partenaire survivant$t$, $t$Au Portugal, la personne qui vit en union de fait (união de facto) n’est pas l’héritière de son partenaire, même après de nombreuses années. Elle peut toutefois rester dans le logement familial pendant au moins cinq ans, percevoir une pension de réversion et recevoir des biens par testament, dans la limite de la quotité disponible. Pour protéger son partenaire, le testament est l’outil principal.$t$, $t$## Le logement familial
- Si le logement appartenait au défunt, le partenaire survivant peut y rester cinq ans, avec le droit d’usage du mobilier. Si l’union durait depuis plus de cinq ans, la durée est égale à celle de l’union.
- Si le logement appartenait aux deux, le survivant a ces droits de façon exclusive sur la totalité.
- Le droit n’existe pas si le survivant possède un logement dans la même commune, et il s’éteint s’il n’habite pas le logement pendant plus d’un an.
- Si le logement était loué, le partenaire peut, en principe, poursuivre le bail.

## Autres droits
- Pension de réversion et allocation décès de la Sécurité sociale.
- Exonération du droit de timbre sur ce qu’il reçoit par testament.

## Protéger son partenaire
- **Testament** : vous pouvez lui léguer la quotité disponible (voir [réserve héréditaire](/fr/guides/reserve-hereditaire-au-portugal)). Sans enfants ni parents, vous pouvez tout lui léguer.
- **Mariage** : il fait du partenaire un héritier réservataire.
- **Copropriété du logement** et assurance-vie désignant le partenaire comme bénéficiaire.

## Prouver l’union de fait
En général par une attestation de la junta de freguesia (mairie de quartier), accompagnée d’une déclaration des deux partenaires (ou, après le décès, du survivant) attestant qu’ils vivaient ensemble depuis plus de deux ans. En cas de doute, la preuve peut être faite en justice.

## Quand consulter une avocate
Lorsque les enfants du défunt réclament le logement, lorsqu’il faut prouver l’union ou pour organiser la protection de votre partenaire. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Les enfants de mon partenaire peuvent-ils me faire quitter la maison ?", "a": "Pas pendant la durée du droit d’habitation prévu par la loi, si les conditions sont remplies. Ensuite, le survivant peut encore avoir le droit de rester comme locataire, sous certaines conditions."}, {"q": "Combien d’années d’union de fait faut-il ?", "a": "Plus de deux ans de vie commune, dans des conditions analogues à celles des époux, pour que l’union de fait produise des effets juridiques."}]$t$::jsonb),
  ($t$heranca-com-dividas$t$, 'fr', $t$succession-avec-dettes-au-portugal$t$, $t$Succession avec dettes$t$, $t$Succession avec dettes au Portugal : accepter, renoncer ou inventaire$t$, $t$Que faire quand une succession portugaise a des dettes : les héritiers paient-ils sur leurs biens ? Renonciation, acceptation sous bénéfice d’inventaire et délais.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Succession avec dettes : accepter, renoncer ou accepter sous bénéfice d’inventaire$t$, $t$Au Portugal, les héritiers ne répondent pas des dettes du défunt sur leur propre patrimoine : les dettes sont payées par les biens de la succession et seulement jusqu’à leur valeur. La différence tient à la preuve. Celui qui accepte sous bénéfice d’inventaire est protégé par une liste officielle des biens ; celui qui accepte purement et simplement peut devoir prouver que la succession ne suffit pas. Si les dettes dépassent les biens, vous pouvez renoncer.$t$, $t$## Les trois options
- **Accepter purement et simplement** : vous recevez les biens et les dettes. Vous ne répondez des dettes que jusqu’à la valeur des biens hérités mais, si un créancier l’exige, c’est à vous de prouver que la succession n’a pas assez de biens.
- **Accepter sous bénéfice d’inventaire** : un inventaire des biens est établi, et les créanciers ne peuvent être payés que sur les biens qui y figurent. C’est l’option la plus sûre quand on ne sait pas bien ce qu’il y a.
- **Renoncer** : vous renoncez à toute la succession, biens et dettes.

## Comment renoncer
- La renonciation doit être expresse. Si la succession comprend des immeubles, elle se fait par acte authentique ou acte sous seing privé authentifié.
- Elle est irrévocable et ne peut être partielle : on ne peut pas garder la maison et refuser les dettes.
- Au nom d’héritiers mineurs, la renonciation nécessite l’autorisation du ministère public.

## Ce que devient la part de celui qui renonce
Si un enfant renonce, ses propres enfants (petits-enfants du défunt) peuvent être appelés à sa place et décider à leur tour d’accepter ou de renoncer. S’il n’y a personne pour le représenter, la part revient aux autres héritiers.

## Précautions avant de décider
- N’utilisez ni les biens ni l’argent de la succession avant de décider : cela peut valoir acceptation.
- Demandez à la Banque du Portugal le relevé des crédits du défunt et renseignez-vous auprès des impôts et de la Sécurité sociale sur les dettes éventuelles.
- Le droit d’accepter s’éteint dix ans après que l’héritier a su qu’il était appelé à la succession, mais un créancier ou un autre intéressé peut demander au tribunal de l’obliger à décider plus tôt.

## Quand consulter une avocate
Avant d’accepter ou de renoncer à une succession avec dettes, sociétés ou cautions, ou en présence d’héritiers mineurs. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions) et [que faire après un décès](/fr/guides/que-faire-apres-un-deces-au-portugal).$t$, $t$[{"q": "Le conjoint reprend-il les dettes du défunt ?", "a": "Il répond des dettes communes du couple, selon les règles du régime matrimonial. Les dettes propres du défunt sont payées par la succession, jusqu’à la valeur des biens."}, {"q": "Puis-je renoncer à la succession et garder la maison ?", "a": "Non. La renonciation porte sur toute la succession. Celui qui renonce ne reçoit aucun bien."}]$t$::jsonb),
  ($t$partilha-de-heranca$t$, 'fr', $t$partage-de-succession-au-portugal$t$, $t$Partage de succession$t$, $t$Partage de succession au Portugal : démarche, coût et durée$t$, $t$Le partage d’une succession au Portugal à l’amiable (notaire, guichet des successions ou acte authentifié) ou par inventaire : étapes, soultes, impôts et coûts.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Partage de succession : comment le faire, combien il coûte et combien de temps il prend$t$, $t$Le partage (partilha) est l’acte qui répartit les biens de la succession entre les héritiers. Avec l’accord de tous, il se fait par acte chez un notaire, au guichet des successions ou par acte sous seing privé authentifié, en quelques semaines. Sans accord, on recourt à l’inventaire, chez un notaire ou au tribunal, ce qui peut prendre des années. Celui qui reçoit plus que sa part verse une soulte aux autres.$t$, $t$## Avant le partage
- [Habilitation d’héritiers](/fr/guides/habilitation-d-heritiers-au-portugal) et [déclaration aux impôts](/fr/guides/declaration-de-deces-aux-impots-au-portugal).
- La liste des biens et des dettes, avec les valeurs convenues entre héritiers.
- Si le défunt était marié, on sépare d’abord la moitié du conjoint (voir [droits du conjoint survivant](/fr/guides/droits-du-conjoint-survivant-au-portugal)).

## Partage à l’amiable
- **Notaire** : par acte authentique ; prix libre.
- **Guichet des successions** : procédure simplifiée dans les bureaux du registre, à prix fixés, qui peut inclure l’habilitation, le partage et l’inscription des biens.
- **Acte sous seing privé authentifié** : préparé et authentifié par un avocat, avec inscription des immeubles.

## Soultes (tornas)
Si un héritier reçoit des biens d’une valeur supérieure à sa part, il verse aux autres la différence en argent : c’est la soulte. Si cet excédent porte sur des immeubles, il paie aussi les droits de mutation (IMT) et le droit de timbre sur celui-ci.

## Sans accord : l’inventaire
Lorsque les héritiers ne s’entendent pas, ou lorsque le ministère public l’exige pour protéger des héritiers mineurs ou incapables, le partage se fait par inventaire. Nous l’expliquons dans [héritiers en désaccord](/fr/guides/heritiers-en-desaccord-inventaire-au-portugal).

## Et si on ne fait pas le partage ?
La succession peut rester en indivision pendant des années, mais cela a un coût : les biens ne peuvent être vendus qu’avec l’accord de tous, les décisions se compliquent à chaque génération et la succession indivise peut être soumise à la taxe foncière additionnelle (AIMI). Si les héritiers veulent simplement vendre, voir [vendre une maison héritée](/fr/guides/vendre-une-maison-heritee-au-portugal).

## Quand consulter une avocate
En présence d’immeubles, de sociétés, de donations à prendre en compte, d’héritiers mineurs ou à l’étranger, ou lorsqu’il faut négocier les valeurs et les soultes. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Combien de temps dure un partage de succession ?", "a": "Avec un accord et des documents en ordre, quelques semaines. Par inventaire, surtout avec oppositions ou recours, cela peut prendre plusieurs années."}, {"q": "Y a-t-il un délai pour faire le partage ?", "a": "Il n’y a pas de délai légal pour partager. Mais la déclaration aux impôts a un délai, et laisser longtemps la succession en indivision complique en général la situation."}]$t$::jsonb),
  ($t$herdeiros-nao-se-entendem-inventario$t$, 'fr', $t$heritiers-en-desaccord-inventaire-au-portugal$t$, $t$Héritiers en désaccord$t$, $t$Héritiers en désaccord au Portugal : l’inventaire$t$, $t$Que faire quand les héritiers ne s’entendent pas au Portugal : procédure d’inventaire chez le notaire ou au tribunal, étapes, enchères, coûts et alternatives.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Héritiers en désaccord : l’inventaire chez le notaire ou au tribunal$t$, $t$Lorsque les héritiers ne parviennent pas à un accord, chacun peut demander le partage par une procédure d’inventaire (inventário), chez un notaire ou au tribunal. L’inventaire permet de lister les biens, de trancher les contestations et d’attribuer les biens d’un commun accord ou par enchères entre héritiers. Depuis 2020, si la procédure commence chez le notaire, les héritiers représentant plus de la moitié de la succession peuvent demander son transfert au tribunal.$t$, $t$## Notaire ou tribunal
- L’inventaire peut être demandé chez un notaire ou au tribunal de l’arrondissement.
- Il se déroule obligatoirement au tribunal dans certains cas, par exemple lorsqu’il découle d’une autre procédure judiciaire ou lorsqu’il y a des héritiers mineurs, incapables ou absents et que le ministère public le demande.
- Les questions complexes, comme la validité d’un testament ou la qualité d’héritier, peuvent devoir être tranchées par le tribunal.

## Principales étapes
1. Demande d’inventaire et désignation de l’[administrateur de la succession](/fr/guides/administrateur-de-la-succession-cabeca-de-casal).
2. Liste des biens, présentée par l’administrateur.
3. Oppositions et réclamations des autres héritiers : biens manquants, valeurs, dettes, donations.
4. Conférence des intéressés, où l’on recherche un accord.
5. Enchères : faute d’accord, les biens sont attribués au plus offrant, et celui qui reçoit plus que sa part verse une soulte.
6. État de partage et décision finale du juge.

## Durée et coût
Tout dépend du nombre de biens et du degré de conflit. Un inventaire avec oppositions et recours peut durer des années. Il y a des frais de procédure (ou honoraires notariaux) et des honoraires d’avocat. Lorsque des questions de droit sont débattues, ou en appel, la représentation par avocat est obligatoire.

## Alternatives
- **Négociation ou médiation** : elle règle souvent l’essentiel en quelques semaines.
- **Vente de la part successorale** : un héritier peut vendre son droit dans la succession, mais les autres héritiers ont un droit de préemption.
- **Vente de l’immeuble d’un commun accord** et partage du prix (voir [vendre une maison héritée](/fr/guides/vendre-une-maison-heritee-au-portugal)).

## Quand consulter une avocate
Dès l’apparition du conflit : un héritier qui occupe la maison, des biens dissimulés, des comptes non rendus ou des donations à prendre en compte. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions) et [partage de succession](/fr/guides/partage-de-succession-au-portugal).$t$, $t$[{"q": "Un héritier peut-il bloquer la vente de la maison de la succession ?", "a": "Avant le partage, oui : la vente exige l’accord de tous. Sans accord, la voie est l’inventaire, où l’immeuble est attribué à un héritier ou, dans certains cas, vendu."}, {"q": "L’héritier qui habite la maison doit-il payer un loyer ?", "a": "Pas automatiquement. Mais les autres héritiers peuvent, dans certains cas, réclamer une indemnité pour l’usage exclusif du bien. C’est une question à discuter lors du partage."}]$t$::jsonb),
  ($t$doacoes-em-vida-e-heranca$t$, 'fr', $t$donations-et-succession-au-portugal$t$, $t$Donations et succession$t$, $t$Donations et succession au Portugal : rapport, réserve et impôts$t$, $t$Donations aux enfants et à des tiers au Portugal : quand elles comptent dans la succession (rapport), quand elles peuvent être réduites et quels impôts s’appliquent.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Les donations de son vivant comptent-elles dans la succession ?$t$, $t$Oui, en règle générale. En droit portugais, les donations faites aux enfants sont présumées être une avance sur leur part d’héritage : lors du partage, la valeur donnée est prise en compte pour égaliser les héritiers (le rapport, ou colação), sauf dispense du donateur. En outre, aucune donation ne peut porter atteinte à la réserve des héritiers réservataires : si c’est le cas, elle peut être réduite après le décès.$t$, $t$## Le rapport : égaliser les enfants
- Ce qu’un enfant a reçu par donation s’impute sur sa part de succession, pour que tous soient à égalité.
- Le donateur peut dispenser du rapport dans la donation ou par testament. La donation s’impute alors sur la quotité disponible et l’enfant conserve l’avantage, dans cette limite.

## Réduction pour atteinte à la réserve
Si les donations, additionnées, dépassent la quotité disponible, les héritiers réservataires peuvent en demander la réduction à hauteur de ce qui est nécessaire pour compléter leur réserve (voir [réserve héréditaire](/fr/guides/reserve-hereditaire-au-portugal)).

## Impôts
- **Au conjoint, au partenaire en union de fait, aux enfants, petits-enfants, parents ou grands-parents** : exonération du droit de timbre de 10 % ; si le bien donné est un immeuble, on paie 0,8 % de droit de timbre sur la valeur fiscale.
- **À d’autres personnes** : droit de timbre de 10 % et, pour les immeubles, aussi 0,8 %.

## Formes habituelles
- Donation d’immeuble par acte authentique ou acte sous seing privé authentifié.
- Donation avec réserve d’usufruit : les parents donnent la maison aux enfants mais continuent d’y vivre et d’en percevoir les loyers jusqu’à leur décès.
- Une fois acceptée, une donation ne peut être révoquée que dans des cas exceptionnels, comme une ingratitude grave.

## Quand consulter une avocate
Avant de donner un immeuble ou une société, surtout lorsqu’il y a plusieurs enfants, des enfants de différentes unions ou un enfant qui doit être récompensé pour s’être occupé de ses parents. Voir aussi [faire un testament](/fr/guides/faire-un-testament-au-portugal) et le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Donner la maison à un enfant lèse-t-il les autres ?", "a": "Pas nécessairement : en règle générale, la valeur donnée est déduite de la part de cet enfant dans la succession. Ce n’est pas le cas seulement en cas de dispense de rapport, et même alors dans la limite de la quotité disponible."}, {"q": "Donner de son vivant permet-il d’économiser des impôts ?", "a": "Entre parents et enfants, donation et succession sont toutes deux exonérées du taux de 10 %, mais la donation d’un immeuble paie 0,8 %. La décision doit surtout tenir compte de la famille et de la protection du donateur, pas seulement de l’impôt."}]$t$::jsonb),
  ($t$deserdar-um-filho$t$, 'fr', $t$desheriter-un-enfant-au-portugal$t$, $t$Déshériter un enfant$t$, $t$Peut-on déshériter un enfant au Portugal ? Causes, forme, alternatives$t$, $t$Quand la loi portugaise permet de déshériter un enfant ou un autre héritier réservataire : les causes, la forme testamentaire, la contestation et les alternatives.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Peut-on déshériter un enfant au Portugal ?$t$, $t$Seulement dans des cas très limités. La loi portugaise ne permet d’exhéréder un enfant (ou le conjoint ou les parents) que pour des causes graves et limitativement prévues, comme une condamnation pour un crime intentionnel contre le défunt ou sa famille, ou le refus injustifié de lui verser des aliments. L’exhérédation doit être faite par testament, en indiquant expressément la cause. L’éloignement ou l’absence de contact ne suffisent pas.$t$, $t$## Causes admises
- Une condamnation pour un crime intentionnel contre la personne, les biens ou l’honneur du défunt, de son conjoint, de ses descendants, ascendants, adoptant ou adopté, lorsque la peine dépasse six mois d’emprisonnement.
- Une condamnation pour dénonciation calomnieuse ou faux témoignage contre ces personnes.
- Le refus, sans juste cause, de fournir les aliments dus au défunt ou à son conjoint.

## Comment procéder
Par [testament](/fr/guides/faire-un-testament-au-portugal), avec la déclaration expresse de la cause. L’héritier exhérédé peut contester l’exhérédation en justice, en soutenant que la cause n’existe pas, dans les deux ans suivant l’ouverture du testament.

## Effets
L’exhérédé perd sa réserve, mais ses propres enfants (petits-enfants du défunt) peuvent être appelés à sa place.

## Alternatives en l’absence de cause légale
- Léguer la quotité disponible à d’autres héritiers ou personnes (voir [réserve héréditaire](/fr/guides/reserve-hereditaire-au-portugal)), en réduisant la part de l’enfant au minimum légal.
- Prévoir des donations de son vivant, dans les limites de la loi (voir [donations et succession](/fr/guides/donations-et-succession-au-portugal)).

## Indignité
Différente de l’exhérédation, l’indignité écarte de la succession celui qui, par exemple, a tué ou tenté de tuer le défunt ou l’a empêché de faire un testament. Elle peut être déclarée par le tribunal même sans testament.

## Quand consulter une avocate
Avant de rédiger une exhérédation : une cause mal fondée conduit presque toujours à un litige et peut être annulée. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Puis-je déshériter un enfant qui ne me parle plus depuis des années ?", "a": "Non. L’éloignement ou une mauvaise relation ne sont pas des causes d’exhérédation. Vous pouvez toutefois léguer la quotité disponible à d’autres personnes."}, {"q": "Puis-je déshériter mon conjoint ?", "a": "Le conjoint peut être exhérédé pour les mêmes causes graves prévues par la loi. En dehors de cela, il ne cesse d’être héritier qu’en cas de divorce ou de séparation judiciaire."}]$t$::jsonb),
  ($t$advogado-de-herancas$t$, 'fr', $t$avocat-succession-au-portugal$t$, $t$Faut-il un avocat pour une succession ?$t$, $t$Faut-il un avocat pour une succession au Portugal ? Quand c’est utile$t$, $t$Quand un avocat est utile (ou obligatoire) pour une succession au Portugal : habilitation, partage, inventaire, testament et héritiers à l’étranger. Les honoraires.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Faut-il un avocat pour régler une succession au Portugal ?$t$, $t$Pas toujours. Une succession simple, avec peu de biens, des héritiers d’accord et sans testament, peut être réglée directement au guichet des successions. L’avocat est utile en présence d’immeubles ou de sociétés, d’un testament, de donations, de dettes, d’héritiers mineurs ou à l’étranger, ou d’un désaccord. Dans l’inventaire, lorsque des questions de droit sont débattues, la représentation par avocat est obligatoire.$t$, $t$## Ce que fait un avocat dans une succession
- Il organise les étapes et les délais, dont la [déclaration aux impôts](/fr/guides/declaration-de-deces-aux-impots-au-portugal) et l’[habilitation d’héritiers](/fr/guides/habilitation-d-heritiers-au-portugal).
- Il identifie les biens, comptes et dettes, et conseille sur l’acceptation ou la renonciation (voir [succession avec dettes](/fr/guides/succession-avec-dettes-au-portugal)).
- Il calcule la réserve, les donations à prendre en compte et les soultes, et négocie le partage.
- Il prépare et authentifie le partage et fait inscrire les immeubles.
- Il représente les héritiers dans l’[inventaire](/fr/guides/heritiers-en-desaccord-inventaire-au-portugal) et en justice.
- Il représente les héritiers à l’étranger par procuration.

## Quand c’est le plus utile
- Héritiers en désaccord ou héritier qui occupe la maison.
- Testament, donations ou enfants de différentes unions.
- Héritiers mineurs, incapables ou à l’étranger.
- Sociétés, immeubles mal inscrits ou successions avec dettes.
- Planification : [testament](/fr/guides/faire-un-testament-au-portugal) et donations avant le décès.

## Honoraires
Ils dépendent du travail à réaliser, de la valeur et de la complexité de la succession et de l’existence ou non d’un litige. Après la première consultation, nous envoyons une proposition d’honoraires claire, avant de commencer.

## Quand nous contacter
Le plus tôt possible, idéalement avant la déclaration aux impôts : c’est à ce stade qu’on organise les biens et qu’on évite les erreurs qui retardent le partage. Nous recevons en portugais, en anglais et en français. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Un seul avocat peut-il représenter tous les héritiers ?", "a": "Oui, lorsque les héritiers sont d’accord et qu’il n’y a pas d’intérêts opposés. En cas de conflit entre eux, chaque héritier doit avoir son propre avocat."}, {"q": "Recevez-vous des héritiers qui vivent hors du Portugal ?", "a": "Oui. Les consultations peuvent se faire par visioconférence et, avec une procuration, l’avocate s’occupe de toutes les démarches au Portugal."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
