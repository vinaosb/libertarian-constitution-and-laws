# Currency Board Operations Manual

**Category**: branch-operations-manuals
**Governing provisions**: Constitution, Article 5(9)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This manual covers the operational life of the Currency Board, the five-director body that issues the national currency as the sole monetary authority under a rigid full-reserve model. It describes the daily disclosure of reserve composition, the weekly mark-to-market valuation, the quarterly formula-based rebalancing of the multi-currency basket, the annual audit, and the safeguards that prevent any discretionary monetary policy. It is critical that this manual reflect the full-reserve model from Constitution, Article 5(9) without implying any discretionary monetary policy. The board has no discretion over the rate or the base; rebalancing is formula-driven. The manual does not cover the Fiscal Council's certification of reserve adequacy when a drawdown is proposed, which is described in the fiscal-council manual. It does not cover private currencies, which are permitted under Constitution, Article 5(9)(a) but which operate outside the board's governance. It does not cover the banking resolution fund or the banking supervisor, both of which are governed by separate statutes. Cross-cutting staff procedures for reserve custodians, settlement clerks, and records live in the staff-procedures directory.

## Manual structure

### Role and responsibilities

The Currency Board is the sole monetary authority. Its responsibilities, established by Constitution, Article 5(9), are as follows.

Governance and policy-setting functions:

- Issuing the national currency fully backed by a published multi-currency basket serving as the unit of account, with quarterly formula-based rebalancing (Constitution, Article 5(9)(a)).
- Operating as a rigid board with a diversified anchor, not a managed float (Constitution, Article 5(9)(a)).
- Maintaining the prohibition on holding domestic government debt of any maturity (Constitution, Article 5(9)(b)).
- Maintaining the reserve composition rules in Constitution, Article 5(9)(d), including the cash and demand deposit limit, the foreign government bond maturity and rating limits, the physical gold limit, and the prohibition on equity, corporate debt, and derivatives.
- Maintaining the basket composition rules in Constitution, Article 5(9)(e), including the four-to-seven currency range, the per-currency weight limits, and the trade-weight derivation from the International Monetary Fund Direction of Trade Statistics.

Operational functions:

- Disclosing reserve composition daily (Constitution, Article 5(9)(a)).
- Marking reserves to market weekly, with automatic public disclosure when an unrealized loss exceeds two percent (Constitution, Article 5(9)(d)).
- Rebalancing the basket quarterly on the first business day of January, April, July, and October, by formula (Constitution, Article 5(9)(e)).
- Cooperating with the annual audit by the Audit Office under Constitution, Article 5(9)(c).
- Cooperating with periodic Fiscal Council review under Constitution, Article 4(1)(c).

The Currency Board has no authority to set monetary policy, to manage the macroeconomy, to lend to the government, to lend to banks, to hold equity or corporate debt, to issue derivatives, or to discretionarily adjust the exchange rate or the monetary base. Under Constitution, Article 5(9)(c), board operations are fully automated. Rebalancing is formula-driven with zero human discretion on rate or base decisions. The board's only human decisions are operational: custodian selection, settlement infrastructure maintenance, and disclosure publication.

### Prerequisites and access

The Currency Board consists of five directors under Constitution, Article 5(9)(c). Three directors are appointed by the National Council for staggered seven-year non-renewable terms. One director is appointed by the legislature upon two-thirds confirmation for a seven-year non-renewable term. One director is appointed by the Fiscal Council from among professional economists. Staggered terms ensure that no single National Council or legislative composition can install a majority.

Directors may not hold government debt, political office, or financial sector employment during their term and for three years after (Constitution, Article 5(9)(c)). The prohibition on financial sector employment is broader than the standard revolving door prohibition in Constitution, Article 4(5)(c)(2) and reflects the sensitivity of monetary authority.

Operational staff are recruited through the merit civil service under Constitution, Article 4(8)(d). Settlement clerks, reserve custodians, and disclosure publication staff are appointed by merit examination. Senior operational officers are subject to rotation and a three-year cooling-off period.

Facility, system, and information access for board staff:

- The board's reserve management system is read-only for all staff except the chief operating officer, who holds the only write access for operational instructions to custodians.
- The rebalancing algorithm runs on infrastructure shared with the national statistics authority. The algorithm's source code is public. Trade weight inputs are taken from the latest published International Monetary Fund Direction of Trade Statistics using the value-added trade methodology net of re-exports (Constitution, Article 5(9)(e)(4)).
- Daily disclosure is published automatically by the system at the close of each business day. No human approval is required, foreclosing any attempt to delay disclosure.
- The board's reading room for working papers is restricted to sitting directors and the chief operating officer. Draft disclosure publications are sealed until released by the automated system.

### Numbered workflow with statutory deadlines

The Currency Board's core operational workflows are the daily disclosure cycle, the weekly mark-to-market cycle, the quarterly rebalancing cycle, the annual audit cycle, and the reserve protection workflow for proposed drawdowns.

Daily disclosure cycle under Constitution, Article 5(9)(a) and (d):

1. End-of-day position capture. The reserve management system captures the closing position of every reserve holding at the close of each business day. The capture is automated.
2. Composition calculation. The system calculates the composition of reserves by category: cash and demand deposits denominated in basket currencies, foreign government bonds with maturity not exceeding twelve months and rated double-A minus or higher, and physical gold not exceeding ten percent of total reserves (Constitution, Article 5(9)(d)(1) through (3)).
3. Disclosure publication. The system publishes the daily reserve composition to the public digital registry at the close of each business day. Publication is automatic. No human approval is required.

Weekly mark-to-market cycle under Constitution, Article 5(9)(d):

1. Market data ingestion. The system ingests market prices for every reserve holding from the designated price sources set by Organic Statute 704.
2. Mark-to-market calculation. The system calculates the market value of every holding and the total reserve value.
3. Unrealized loss check. If an unrealized loss exceeds two percent, the system triggers automatic public disclosure of the loss, the affected holdings, and the recovery plan (Constitution, Article 5(9)(d)).
4. Disclosure publication. The weekly mark-to-market result is published to the public registry on the same business day.

Quarterly rebalancing cycle under Constitution, Article 5(9)(e):

1. Trade weight ingestion. On the first business day of January, April, July, and October, the system ingests the latest trade weight data from the International Monetary Fund Direction of Trade Statistics using the value-added trade methodology net of re-exports (Constitution, Article 5(9)(e)(4)).
2. Basket currency selection. The system applies the basket composition rules: no fewer than four and no more than seven currencies, no single currency above thirty-five percent or below five percent (Constitution, Article 5(9)(e)(1) through (3)).
3. Weight calculation. The system calculates new currency weights by formula, with zero human discretion (Constitution, Article 5(9)(c)).
4. Rebalancing execution. The system issues instructions to custodians to adjust reserve holdings to match the new weights. Execution occurs on the same business day.
5. Rebalancing disclosure. The system publishes the new basket weights, the trade weight inputs, and the rebalancing transactions to the public registry on the same business day.

Annual audit cycle under Constitution, Article 5(9)(c):

1. Audit plan. The Audit Office prepares an annual audit plan covering reserve composition compliance, basket composition compliance, disclosure timeliness, and personal liability for unauthorized investments under Constitution, Article 5(9)(d).
2. Fieldwork. Auditors review the reserve management system, custodian confirmations, market price feeds, and disclosure records.
3. Findings. The Audit Office finalizes findings. Any unauthorized investment is referred for director personal liability under Constitution, Article 5(9)(d).
4. Publication. The audit report is published in the official gazette and on the public registry.

Reserve protection workflow for proposed drawdowns under Constitution, Article 5(9)(f):

1. Receipt of proposal. The board receives a proposal from the government to draw down, pledge, or encumber reserves.
2. Three-fifths National Council vote. The proposal must be approved by a three-fifths vote of the National Council (Constitution, Article 5(9)(f)).
3. Two-thirds legislative supermajority. The proposal must be approved by a two-thirds legislative supermajority.
4. Fiscal Council certification. The Fiscal Council must certify that reserve adequacy is maintained.
5. Execution or refusal. The board executes the proposal only after all three approvals are documented in writing. If any approval is missing, the board refuses and publishes the refusal.

### Decision points and criteria

The Currency Board exercises essentially no discretion on rate or base decisions. Constitution, Article 5(9)(c) provides that operations are fully automated and rebalancing is formula-driven with zero human discretion. The narrow points at which director judgment is permitted are operational.

Point one, custodian selection. Directors select reserve custodians from accredited institutions meeting the rating and operational standards set by Organic Statute 704. Custodians must be segregated from any institution that holds equity, corporate debt, or derivatives to avoid conflicts in custody. Documentation: custodian due diligence file and accreditation records. Review body: the Audit Office in the annual audit.

Point two, settlement infrastructure maintenance. Directors approve operational upgrades to settlement infrastructure. Upgrades may not alter the rebalancing formula, the disclosure algorithm, or the reserve composition rules. Documentation: upgrade specifications and the chief operating officer's certification that the upgrade does not alter the formula. Review body: the Audit Office.

Point three, disclosure publication timing. Publication is automated. Directors have no authority to delay or alter a disclosure. The system architecture itself enforces the constitutional rule.

Point four, response to a reserve drawdown proposal. Directors have no discretion to approve a drawdown without the three approvals in Constitution, Article 5(9)(f). The only decision is to refuse a non-conforming proposal and to publish the refusal.

Point five, response to an unrealized loss exceeding two percent. Directors have no discretion to suppress disclosure. The system publishes automatically. Directors do have a non-discretionary duty to prepare a written recovery plan for publication alongside the disclosure.

### Escalation paths

Four triggers move a Currency Board matter to another body.

Trigger one, unauthorized investment. Any unauthorized investment in equity, corporate debt, domestic government debt, or derivatives triggers director personal liability under Constitution, Article 5(9)(d). The Audit Office refers the matter for criminal prosecution through the path in Constitution, Article 4(8)(a).

Trigger two, reserve drawdown proposal. A proposal to draw down, pledge, or encumber reserves escalates to the National Council (three-fifths vote), the legislature (two-thirds vote), and the Fiscal Council (reserve adequacy certification) under Constitution, Article 5(9)(f).

Trigger three, board non-compliance. The Fiscal Council reviews the board periodically under Constitution, Article 4(1)(c). Any Citizen may petition the Constitutional Court under Constitution, Article 4(5)(g) to challenge board action.

Trigger four, basket composition methodology change. Any change to basket composition methodology requires a three-fifths vote of the National Assembly and Fiscal Council certification under Constitution, Article 5(9)(e). The basket methodology itself is an organic statute subject to optional referendum.

### Records to create and retain

The Currency Board creates and retains the following records.

Daily reserve composition disclosures. Permanent retention. Public from publication.

Weekly mark-to-market results, including any unrealized loss disclosures and recovery plans. Permanent retention. Public.

Quarterly rebalancing records, including trade weight inputs, calculated weights, custodian instructions, and rebalancing transactions. Permanent retention. Public.

Annual audit reports from the Audit Office. Permanent retention. Public.

Basket composition methodology documentation, including any change records with the legislative vote and Fiscal Council certification. Permanent retention. Public.

Reserve drawdown proposals, the three required approvals (National Council vote, legislative vote, Fiscal Council certification), and any board refusals. Permanent retention. Public.

Custodian due diligence files and accreditation records. Retained for fifty years. Public, except for proprietary custodian operational details protected as trade secrets under Constitution, Article 2(16)(b)(2).

Director personal liability findings from the annual audit. Permanent retention. Public from publication.

Pre-decisional deliberation records on operational matters (custodian selection, settlement upgrades). Retained for fifty years. Sealed during the deliberation period; released after the period fixed by Organic Statute 704.

The board's records are subject to the proactive publication requirements of Constitution, Article 2(16)(e). Daily and weekly disclosures are the core proactive publications. The deliberative-work-product exception applies to operational selection decisions for the period fixed by Organic Statute 704.

### Independence and anti-capture safeguards

The Currency Board's independence rests on eight structural mechanisms.

Rigid full-reserve model. The board cannot lend to the government, lend to banks, or create money unbacked by reserves (Constitution, Article 5(9)(a) and (b)). The structural design itself eliminates the most common path of monetary capture.

Formula-driven rebalancing. Rebalancing is formula-driven with zero human discretion on rate or base decisions (Constitution, Article 5(9)(c)). Directors cannot direct the rate or the base.

Multi-actor appointment. Directors are appointed through three distinct paths (Constitution, Article 5(9)(c)): three by the National Council, one by the legislature with two-thirds confirmation, and one by the Fiscal Council from among professional economists. No single political actor controls a majority.

Staggered non-renewable seven-year terms. Directors serve seven years and cannot be reappointed (Constitution, Article 5(9)(c)). Terms are staggered. The reappointment incentive is eliminated and no single composition can install a majority at once.

Personal liability for unauthorized investments. Directors are personally liable for unauthorized investments (Constitution, Article 5(9)(d)). This is an unusually strong deterrent.

Three-key reserve protection. Reserves may not be drawn down, pledged, or encumbered without three approvals (Constitution, Article 5(9)(f)): a three-fifths National Council vote, a two-thirds legislative supermajority, and Fiscal Council certification of reserve adequacy. No single body can deplete the reserves.

Daily public disclosure. Reserve composition is published every business day (Constitution, Article 5(9)(a)). Any deviation is visible immediately.

Three-channel oversight. The board is overseen by three mechanisms (Constitution, Article 4(1)(c)): daily public disclosure, periodic Fiscal Council review, and Constitutional Court review on Citizen petition.

Prohibition on financial sector employment. Directors may not hold financial sector employment during their term and for three years after (Constitution, Article 5(9)(c)). This is broader than the standard revolving door prohibition in Constitution, Article 4(5)(c)(2), reflecting the sensitivity of monetary authority.

Compensation cap. Each director's total annual compensation may not exceed two times the median annual national income under Constitution, Article 4(8)(f).

## Incentive and loophole guardrails

- Government pressures the board to fund deficit spending by purchasing domestic government debt: Constitution, Article 5(9)(b) prohibits the board from holding domestic government debt of any maturity, eliminating the most common path of monetary financing.
- Directors discretionarily alter the exchange rate to favor a particular industry or trading partner: Constitution, Article 5(9)(c) provides that rebalancing is formula-driven with zero human discretion on rate or base decisions, and the algorithm's source code is public.
- Directors tolerate reserve composition drift toward higher-yielding but riskier assets: Constitution, Article 5(9)(d) limits reserves to cash, foreign government bonds with maturity not exceeding twelve months and rated double-A minus or higher, and physical gold not exceeding ten percent, with a complete prohibition on equity, corporate debt, and derivatives; directors are personally liable for unauthorized investments.
- The board delays disclosure of an unrealized loss to avoid embarrassment: the weekly mark-to-market result and any loss exceeding two percent are published automatically by the system, with no human approval required under Constitution, Article 5(9)(a) and (d).
- Government raids the reserves during a fiscal crisis: Constitution, Article 5(9)(f) requires a three-fifths National Council vote, a two-thirds legislative supermajority, and Fiscal Council certification of reserve adequacy, making a raid extraordinarily difficult.
- The basket is quietly reweighted to favor a single currency for political reasons: Constitution, Article 5(9)(e) caps any single currency at thirty-five percent of the basket, sets a floor of five percent, requires four to seven currencies, and derives trade weights exclusively from the International Monetary Fund Direction of Trade Statistics using a fixed methodology; any methodology change requires a three-fifths legislative vote and Fiscal Council certification.
- A director takes industry employment immediately after the term to reward a friendly custodian: Constitution, Article 5(9)(c) prohibits financial sector employment for three years after departure, and the broader revolving door prohibition in Constitution, Article 4(5)(c)(2) applies for ten years to political party and covered government contractor compensation.
- A change to the basket methodology is rushed through to take effect before markets can adjust: the basket methodology is an organic statute subject to optional referendum under Constitution, Article 5(9)(e) and Article 4(4)(k)(1), and any methodology change that would increase measured gross domestic product by more than two percent must be phased in over three years (the gross domestic product methodology rule in Constitution, Article 6(21)(f) by analogy to basket methodology).
- Reserve custodian selection is steered to a politically connected institution: custodian due diligence files are public except for narrow trade-secret operational details, the Audit Office reviews custodian selection annually, and any unauthorized investment triggers director personal liability.

## Citations

- Constitution, Article 5(9)(a) (Currency Board establishment, full-reserve model, daily disclosure)
- Constitution, Article 5(9)(b) (prohibition on domestic government debt)
- Constitution, Article 5(9)(c) (governance, director appointment paths, automated operations, zero human discretion, director employment prohibitions)
- Constitution, Article 5(9)(d) (reserve composition, mark-to-market, unrealized loss disclosure, director personal liability)
- Constitution, Article 5(9)(e) (basket composition, currency range, weight limits, trade weight derivation, quarterly rebalancing, methodology change requirements)
- Constitution, Article 5(9)(f) (reserve protection, three-key drawdown approval)
- Constitution, Article 4(1)(c) (oversight pairing for the Currency Board)
- Constitution, Article 4(5)(g) (Constitutional Court standing on Citizen petition)
- Constitution, Article 4(8)(d) (merit civil service for board staff)
- Constitution, Article 4(8)(f) (civil service compensation cap)
- Constitution, Article 4(5)(c)(2) (revolving door prohibition applicable to directors)
- Constitution, Article 6(21)(f) (gross domestic product methodology, by analogy to basket methodology phase-in)
- Constitution, Article 2(16) (transparency, applied to board records)
- Organic Statute 704 (currency and reserve procedures, including custodian accreditation standards)

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction block present
- [x] Purpose and scope paragraph completed
- [x] Role and responsibilities listed with constitutional references
- [x] Prerequisites and access requirements specified with appointment procedures cited
- [x] Numbered workflow presents every step with statutory deadlines cited where applicable
- [x] Decision points identified with criteria, documentation, and review bodies named
- [x] Escalation paths named with triggers, targets, timeframes, and records
- [x] Records to create and retain listed with storage, retention, and accessibility status
- [x] Independence and anti-capture safeguards described with structural mechanisms and constitutional references
- [x] Incentive and loophole guardrails section addresses at least three risks with counter-mechanisms
- [x] Citations section lists every referenced provision by exact number
- [x] No acronyms, no country references, no Latin terms, no em dashes, no en dashes
- [x] Normal prose used throughout; no operative legal language outside quotation marks
- [x] Numbers written out as words in narrative text
- [x] Country-specific blanks marked [TO BE DETERMINED BY ADOPTING COUNTRY]
