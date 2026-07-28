# Module Design Document: Tax and Revenue

## Catalog Reference

- **Catalog entry**: software/README.md, Section 4, Domain B (Tax and Revenue)
- **Legal mandates**: Constitution, Article 6(13) (taxation), Article 6(14) (user fees), Article 6(15) (land value fee), Organic Statute 702 (Revenue and Funding Act), Regulation 070201 (Tax Assessment and Audit Procedures), Regulation 070202 (Tax Collection and Credit Verification Procedures), Regulation 070203 (Land Value Assessment)
- **Build priority phase**: Phase One (day zero to day ninety), basic consumption tax

## Overview

This module collects national revenue through four channels. The first channel is the consumption tax on every retail sale of goods and services. The second is the flat income tax on natural persons and legal entities. The third is the annual land value fee on unimproved land. The fourth is user fees for specific government services. The module also tracks the consumption tax credit that reduces income tax liability.

Individual taxpayers use the module to file returns, view assessments, and pay tax due. Businesses use it to remit consumption tax and report entity distributions. Tax officials use it to run audits, issue assessments, and manage enforcement. The Fiscal Council uses the module's data to monitor the debt brake and certify the spending cap. Citizens do all of this through the public portal.

## Architecture

The Tax and Revenue module operates at three layers within the national Frappe platform.

- **Platform layer**: The module runs on the shared PostgreSQL database. Keycloak handles all user logins and maps each user to a role. Citizens, business owners, tax officials, Fiscal Council analysts, and Audit Office reviewers each get a distinct role. Wazuh watches the module for security events and configuration changes. Press runs the module as a separate Frappe site. The site has its own data isolation but shares the same database as every other government module.

- **Framework layer**: The module builds on ERPNext through custom DocTypes, server-side Python scripts, and the Frappe workflow engine. Businesses send consumption tax receipts through a standard application programming interface that connects to their point-of-sale systems. Every tax payment, refund, and penalty posts to the ERPNext accounting ledger. This is the same ledger that all other government modules use. Frappe Insights queries the data directly for Fiscal Council dashboards and public transparency reports.

- **Integration layer**: The module reads property data from the Property and Land Administration module for land value fee calculations. It takes wage and distribution reports from Frappe HR for prefilled income tax returns. It sends revenue data to the Fiscal Council through Frappe Insights and to the Audit Office through scheduled exports. It shares consumption tax receipt data with the Customs and Trade module for import checks. It reads ownership data from the Beneficial Ownership and Lobby Registry for transfer pricing reviews.

Data flows one way for most of these links. Property data flows in from the Property module. Wage data flows in from Frappe HR. Revenue data flows out to the Fiscal Council. The exception is the consumption tax credit loop. Receipts arrive from businesses. Credits build up in taxpayer accounts. Credits then reduce income tax, which lowers the revenue figures on the Fiscal Council dashboards.

## Data Model

### Tax Return

- **Purpose**: Records a taxpayer's income, deductions, consumption tax credit, and computed income tax liability for a fiscal year.
- **Key fields**: Taxpayer reference (link to Citizen or Legal Entity), fiscal year, tax type (income), gross income (currency), deductions (table of verified business expenses, depreciation, loss carryforwards), taxable income (currency, computed by the system), income tax rate (percentage, read from tax rate settings), income tax liability (currency, computed by the system), consumption tax credit applied (currency), credit carried forward (currency), net tax due or refund (currency), filing status (draft, filed, amended, assessed), payment status (unpaid, partial, paid, overdue).
- **Permissions**: The taxpayer can read, create, and update their own return. Tax officials in the assessment role can read and update any return. The Fiscal Council can read totals and trends but not individual returns. The public cannot access any return. Tax information is confidential under the software catalog classification rules.
- **Workflow states**: Draft, Filed, Under Review, Assessed, Disputed, Amended, Final. Transitions: Draft to Filed when the taxpayer submits. Filed to Under Review when the system or a tax official flags the return for audit. Under Review to Assessed when the tax official issues the final assessment. Filed or Assessed to Disputed when the taxpayer files a challenge. Disputed to Amended when a court orders a change. Any state to Final when time expires or payment completes.

### Consumption Tax Receipt

- **Purpose**: Captures every retail transaction in real time. The data supports consumption tax collection and credit tracking.
- **Key fields**: Transaction identifier (unique, generated by the system), transaction timestamp (date and time), seller identifier (link to the Business Entity Registry), seller status (active, suspended, or new), buyer identifier (link to Citizen, left blank when the buyer does not show an ID), transaction amount (currency), consumption tax charged (amount times the tax rate), transmission status (pending, received, verified, or rejected), verification hash (used to check that the receipt has not been altered), statutory reference (link to Organic Statute 702, Section 4).
- **Permissions**: The seller can read their own receipts. The taxpayer can read receipts that link to their identifier. Tax officials can read all receipts. The public cannot see individual receipts. The module publishes totals and trends through CKAN.
- **Workflow states**: Pending (created at the point of sale), Transmitted (sent to the Tax Authority), Received (the Tax Authority acknowledged it), Verified (hash matched and amounts are correct), Rejected (failed validation, the seller must resend).

### Land Value Assessment

- **Purpose**: Records the yearly assessed value of unimproved land and the computed land value fee for each parcel.
- **Key fields**: Parcel reference (link to Parcel in the Property module), assessment year, valuation method (automated model, independent appraisal, or flat-rate transitional), unimproved land value (currency), valuation inputs (comparable sales, zone class, plot size, adjustment factors), national fee rate (percent, currently one percent per Organic Statute 702(14)(d)), national fee amount (currency), local fee rate (percent, set by the local authority), local fee amount (currency), combined fee (currency), assessment status (draft, published, challenged, or final), challenge reference (link to Tax Dispute, left blank if no challenge).
- **Permissions**: The parcel owner can read their own assessment. Tax officials can read and create assessments. The five-member land valuation authority approves final assessments per Organic Statute 702(12)(a). The public can read the fee amount for any parcel but not the detailed valuation inputs. The model source code is published separately.
- **Workflow states**: Draft (the automated model computes a value), Published (sent to the parcel owner), Challenged (the owner filed a challenge with the Administrative Court), Under Review (an independent appraisal has been ordered), Final (the challenge is resolved or the time to challenge has run out).

### Tax Payment

- **Purpose**: Records every payment against a tax liability. This covers consumption tax, income tax, and land value fee.
- **Key fields**: Payment identifier (unique), taxpayer reference, tax type (consumption, income, or land value fee), liability reference (link to Tax Return or Land Value Assessment), payment amount (currency), payment date, payment method (bank transfer, online portal, or in-person), bank transaction reference, match status (pending, matched, or unreconciled), penalty interest (currency, added when the payment is late per Regulation 070201(u)).
- **Permissions**: The taxpayer can read their own payments. Tax officials can read all payments and add match entries. The Fiscal Council can read payment totals. The Audit Office can read all payments during a review.
- **Workflow states**: Initiated (the payment instruction arrived), Processing (the bank is handling the transfer), Completed (funds arrived and matched the liability), Failed (the bank returned the funds), Reconciled (matched to a specific liability).

### Tax Dispute

- **Purpose**: Tracks challenges to tax assessments from the first filing through a fix or a court order.
- **Key fields**: Dispute identifier (unique), taxpayer reference, assessment reference (link to Tax Return or Land Value Assessment), dispute type (income assessment, credit disallowance, land value, or penalty), grounds for dispute (text), supporting documents (attached files), dispute status (filed, under review, escalated to court, or resolved), court case reference (link to Court Case Management, left blank if no court case), resolution (text), relief granted (currency or percent change).
- **Permissions**: The taxpayer can read, create, and update their own dispute. Tax officials in the review role can read and update disputes. Court staff can read disputes tied to their cases. The public cannot see disputes.
- **Workflow states**: Filed (the taxpayer submits), Under Review (a tax official checks the claim), Escalated to Court (not resolved, the taxpayer appealed to the Administrative Court), Resolved (fixed by the tax official or ordered by the court).

## Workflows

### 1. Consumption Tax Collection and Credit Tracking

1. **Trigger**: A registered seller completes a retail transaction.
2. **Steps**:
   1. The point-of-sale system creates a certified digital receipt. The receipt shows the transaction amount, the consumption tax, the seller identifier, and the buyer identifier (if the buyer showed one).
   2. The system sends the receipt to the Tax Authority in real time through the standard application programming interface.
   3. The module checks the cryptographic hash and stores the receipt with status "Verified."
   4. If the buyer showed a taxpayer identifier, the module links the receipt to the buyer's account and adds the tax amount to their credit total for the year.
   5. The seller files a monthly return with total sales, input credits claimed, and net liability.
   6. The module checks each input credit against the certified digital receipts. Credits that do not match a receipt are denied. The seller gets a notice explaining why.
   7. The seller pays the net liability through the payment workflow.
   8. At year end, the total credit is ready to apply against the buyer's income tax return.
3. **Legal basis**: Constitution, Article 6(13)(a) and (d); Organic Statute 702, Sections 4, 5, 7, 15; Regulation 070202.
4. **Edge cases**: A receipt transmission fails due to network outage. The point-of-sale system queues the receipt and retries. If the receipt is not transmitted within twenty-four hours, the seller receives an alert. A receipt with a mismatched hash is marked "Rejected" and the seller must reissue. A buyer who did not present an identifier at the point of sale may submit the physical or digital receipt with their income tax return to claim the credit manually.

### 2. Land Value Fee Calculation

1. **Trigger**: The annual assessment cycle starts on the first day of the fiscal year.
2. **Steps**:
   1. The Property and Land Administration module sends cadastral data to the Tax and Revenue module. This data includes parcel boundaries, zone classes, and recent sales.
   2. The automated valuation model computes the unimproved land value for each parcel. It uses comparable sales within the search radius, zone class, plot size, and published adjustment factors.
   3. In areas with fewer than five comparable sales, the model widens the search to ten kilometers. It then adjusts for distance, terrain, and road access.
   4. Before the full cadastral survey is finished (per Article 12(19)), the module uses flat-rate fees per hectare instead of the model. The rates depend on land-use category per Organic Statute 702(14)(e).
   5. The module computes the national fee (value times one percent) and the local fee (value times the local rate). If the combined rate exceeds two and one-half percent, the module cuts the local rate to meet the cap.
   6. The national land valuation authority reviews and approves the assessments. Any result that differs from the model output by more than ten percent needs a published written reason.
   7. The module sends the approved assessments to parcel owners through the public portal.
   8. Owners have sixty days to challenge an assessment in the Administrative Court.
3. **Legal basis**: Constitution, Article 6(15); Organic Statute 702, Sections 12 and 14; Regulation 070203; Article 12(18) and (19) (cadastral transition).
4. **Edge cases**: A parcel has no comparable sales even at the wider radius. The owner may hire an independent appraiser. The authority must accept the appraisal if it follows the published method. The automated model undervalues a zone by more than five percent on a consistent basis. The module triggers a recalibration within ninety days per Organic Statute 702(12)(g). A boundary dispute between two parcels changes the area used in the valuation. The module flags both parcels and holds their assessments until the Property module resolves the boundary.

### 3. Tax Return Filing and Audit

1. **Trigger**: The fiscal year ends and the filing deadline approaches.
2. **Steps**:
   1. The Tax and Revenue module builds a prefilled income tax return for each taxpayer. It uses the data on hand: certified digital receipts (for the consumption tax credit), wage reports from Frappe HR, entity distribution reports, and financial account data from international information-sharing agreements.
   2. The taxpayer gets the prefilled return through the portal. They have thirty days to confirm it or correct it.
   3. Once confirmed, the module computes the income tax. It multiplies taxable income by the flat rate, subtracts the consumption tax credit, and finds the net amount due or refund.
   4. The taxpayer pays the amount due or receives a refund.
   5. The risk-based audit algorithm scores every return. The factors are return size, related-party transactions, the ratio of deductions to income, how well the return matches industry norms, and whether the reported consumption matches the claimed credit.
   6. The algorithm picks returns for audit. Both the factors and the algorithm are published.
   7. Taxpayers who are selected get a written notice at least thirty days before the audit. The notice names the tax year, the tax type, and the items under review.
   8. After the audit, the tax official issues a proposed assessment within ninety days. The taxpayer has thirty days to respond before the final assessment.
   9. Interest on any underpayment runs from the original due date to the date of payment. The rate is two percentage points above the return on the National Prosperity Fund.
3. **Legal basis**: Constitution, Article 6(13)(b), (c), (i); Organic Statute 702, Sections 3, 6, 7, 15, 22; Regulation 070201.
4. **Edge cases**: A taxpayer misses the filing deadline. The module issues a default assessment from the data on hand. The taxpayer can file late to correct it, but they lose the consumption tax credit for that year per Organic Statute 702(7)(e). A late return restores the credit but the taxpayer still owes late-filing penalties under Organic Statute 702(22). Interest runs from the original due date per Regulation 070201(u). A closely held entity has retained earnings over two hundred percent of its average annual costs with no reinvestment. The module flags it for anti-accumulation review under Organic Statute 702(9). The tax official must prove both the excess and the lack of reinvestment.

### 4. Fee Schedule Certification

1. **Trigger**: Annual review cycle for user fee schedules.
2. **Steps**:
   1. Each revolving-fund institution submits its verified reasonable cost of operations for the fiscal year, audited by the Audit Office using per-unit benchmarking against comparable institutions.
   2. The module calculates the budget floor as the lower of the prior year audited cost or ninety percent of the trailing three-year average cost per unit of service.
   3. The Fiscal Council reviews each fee schedule and certifies that no fee exceeds verified reasonable cost. The Fiscal Council may reduce any fee it finds excessive.
   4. The module checks that total user fee revenue deposited in the general fund does not exceed four percent of total government revenue per Article 6(14)(e). Revenue held in ring-fenced revolving funds is excluded from this calculation.
   5. The module checks headcount, real-estate footprint, and contracted services growth against the rate of national population growth. Any increase beyond that rate without prior legislative approval generates a flag.
   6. Certified fee schedules are published in the official gazette and through the public portal.
3. **Legal basis**: Constitution, Article 6(14); Organic Statute 702, Section 13; Article 6(14)(f)(1) through (6).
4. **Edge cases**: A revolving-fund institution runs a deficit. The module records the deficit and flags it for appropriation coverage, ensuring the service does not cease operating. An institution runs a surplus. The module records the surplus and schedules the transfer to the general fund at year end. A fee was charged for a service the user could not decline without a valid exception. The module flags the fee for Fiscal Council review.

## Integration Points

- **Property and Land Administration module**: Provides parcel boundaries, zone classes, and recent unimproved land sales for the automated valuation model. Data flows from Property to Tax once a year for assessments and in real time for new sales. The Tax module reads this data but does not change it.

- **Frappe HR**: Provides wage reports and employee pay data for prefilled income tax returns. Data flows from Frappe HR to Tax at fiscal year end and on an ongoing basis for withholding. The Tax module uses this data to prefill the income tax base for civil servants.

- **Frappe Insights (Fiscal Council dashboards)**: Receives revenue data for debt-brake monitoring, spending cap checks, revenue adequacy forecasts, and compliance metrics (filing rates, collection rates, dispute counts). Data flows from Tax to Insights through direct PostgreSQL queries. The dashboards are public per Article 2(16)(e).

- **Court Case Management module**: Receives escalated tax disputes when a taxpayer appeals to the Administrative Court. The Tax Dispute record links to the court case record so court staff can see the underlying assessment. When the court orders relief, the result flows back to Tax and the assessment is updated.

- **Customs and Trade module**: Cross-references consumption tax receipt data for import valuations. When a business imports goods and claims input credits, the Customs module confirms that the import declaration matches the receipts on file.

- **Beneficial Ownership and Lobby Registry**: Provides ownership and related-party data for transfer pricing reviews under Organic Statute 702(10). The Tax module looks up ownership structures to find related foreign entities and apply arm's-length pricing rules.

- **Keycloak**: All users log in through Keycloak. Citizens get the "Taxpayer" role. Business owners get "Taxpayer" plus "Registered Seller." Tax officials get roles for their function (assessment officer, audit officer, dispute reviewer, or collection officer). Fiscal Council analysts get a read-only analytics role. The module maps these roles to ERPNext permissions. A citizen's tax records are visible only to the citizen, to authorized tax officials, and to the Fiscal Council.

- **Audit log**: Every create, update, delete, and status change in the Tax module writes an audit log entry with the timestamp, user, action, old value, and new value. This is the standard Frappe audit trail, required by Article 2(16). The Audit Office reads this log during reviews. Wazuh watches for unusual access patterns.

- **CKAN**: Anonymized totals (revenue by tax type, filing rates, land value fee by region) go to CKAN for public access per Article 2(7)(b). No individual data is published.

## Security Considerations

- **Data classification**: Tax information is confidential. Organic Statute 702(10) and the software catalog both classify it this way. A citizen's tax records are visible only to the citizen, to authorized tax officials, and to the Fiscal Council for oversight. The module enforces this through ERPNext role-based access control mapped to Keycloak roles. Receipt data linked to a buyer identifier is personal data under Statute 3004 and has the same access limits. Totals and trends are public.

- **Access control**: The "Taxpayer" role lets a user read their own returns, payments, assessments, and disputes. It also lets them create and edit draft returns and file disputes. The "Registered Seller" role adds the ability to create consumption tax returns and read receipt history. The "Tax Official" role lets a user read all records and edit within their assigned area (assessment, audit, dispute review, or collection). The "Fiscal Council Analyst" role lets a user run aggregate queries and view dashboards but not see individual records. The "Audit Office" role lets a user read all records and audit logs during a compliance review. Delete access requires a separate "Tax Administrator" role and creates an enhanced audit log entry.

- **Audit requirements**: Article 2(16) and Organic Statute 702 both require full audit trails. Every record change, status transition, payment step, and assessment is logged with the timestamp, user, action, old value, and new value. This uses the standard Frappe audit trail. The Audit Office queries this log during reviews. Wazuh watches for unusual access patterns.

The automated valuation model logs its inputs, the comparable transactions it used, the adjustment factors it applied, and the output value for each parcel. This meets the algorithmic accountability rule from the software catalog. A citizen who asks for an explanation of an automated decision gets a human-readable description through the portal.

The audit selection logs record the risk scores and factor values for each return the algorithm evaluates. This ensures the algorithm is not used for political purposes, as Regulation 070201(d) requires.

## Deployment Notes

- **Database**: The module uses the shared PostgreSQL instance. No extra extensions are needed beyond the base ERPNext install. The automated valuation model queries PostGIS for spatial data (parcel shapes, zone borders, distance math) through direct SQL joins. The consumption tax receipt table has the highest volume of any table in the module. It needs partitioning by month to keep queries fast as the dataset grows. The module should use PostgreSQL range partitioning on the transaction timestamp and move data older than five years to a read-only archive.

- **Configuration**: Key settings include the consumption tax rate (fifteen percent), the flat income tax rate (fifteen percent), the national land value fee rate (one percent), the maximum combined fee cap (two and one-half percent), the credit carryforward period (five years), the audit notice period (thirty days), the assessment deadline (ninety days after the audit ends), the interest rate on late payments (two points above the National Prosperity Fund return), and the five-year rate review cycle. These values live in a Frappe configuration DocType. Only users with the "Tax Administrator" role can edit them. Tax rate changes require a new statute and are not configurable through the application.

- **Performance**: The consumption tax receipt application programming interface must accept real-time input from every point-of-sale system in the country. The module should use Frappe background jobs to verify receipts and add credits. It returns an acknowledgment to the seller within five hundred milliseconds and processes the receipt in the background. The audit selection algorithm runs as a batch job after the filing deadline. The valuation model runs as an annual batch job. The prefilled return generation runs at fiscal year end, ordered by how close each deadline is. An adopting country should load-test the module against projected transaction volumes during Phase One deployment.

## Edge Cases

1. **Late filing**: A taxpayer misses the filing deadline. The module issues a default assessment based on available information (wage reports, financial institution data, prior year returns). The taxpayer can still file a late return to correct the assessment, but the consumption tax credit for that year is forfeited per Organic Statute 702(7)(e). A late-filed return restores credit eligibility but is subject to penalties under Organic Statute 702(22). Interest on any underpayment accrues from the original due date per Regulation 070201(u).

2. **Disputed assessment**: A taxpayer challenges a tax assessment. The Tax Dispute record captures the grounds and the evidence. The dispute enters "Under Review" status. If the tax official resolves it, the assessment changes and the dispute moves to "Resolved." If not, the taxpayer can appeal to the Administrative Court. The module then links the dispute to a court case record. While the dispute is open, collection of the disputed amount is paused. If the court upholds the assessment, interest keeps accruing from the original due date.

3. **False certified digital receipt**: A seller issues a receipt that misrepresents the transaction amount or the parties. The module detects the inconsistency when the receipt hash fails verification or when the amounts do not reconcile with the seller's consumption tax return. The receipt is marked "Rejected." Issuance of a false receipt constitutes fraud under Article 7(1)(a), and the module generates an alert to the investigation function. The seller's compliance bond may be forfeited under Organic Statute 702(20)(a).

4. **Missing-trader fraud in high-risk sectors**: In sectors designated as high risk by the Tax Authority, the module applies reverse charge procedures per Organic Statute 702(20)(b). The buyer self-assesses the consumption tax directly, bypassing the seller in the collection chain. This eliminates the risk that a seller collects consumption tax and disappears before remitting it.

5. **Beneficial owner liability for carousel fraud**: The module detects a pattern of circular trades among related entities. This is called carousel fraud. It flags the trades and finds the beneficial owners. Each owner is liable for the full unpaid tax under Organic Statute 702(20)(c). The module creates an assessment against each owner for the full amount.

6. **Anti-accumulation rule for closely held entities**: A closely held entity holds retained earnings that exceed two hundred percent of its average annual costs. The money is not reinvested in the business. The module spots this during the annual audit. It treats the excess earnings as distributed profits and computes the added tax. The tax official must prove two things: that the earnings exceed the threshold and that the money was not reinvested. Entities in their first five years are exempt.

7. **Consumption tax credit expiration**: A taxpayer has unused consumption tax credit carried forward from prior years. The module tracks the carryforward balance and applies credits in order: current-year credit first, then oldest carryforward first. Credits older than five years expire automatically at the fiscal year end. The module notifies the taxpayer of expiring credits before the deadline.

8. **Land value fee combined rate cap**: National and local land value fee rates would combine to exceed two and one-half percent for a parcel. The module computes the combined rate, detects the excess, and proportionally reduces the local rate to meet the cap. The national rate remains unchanged. The module logs the rate reduction and notifies the local authority.

9. **Entity distribution classification dispute**: A legal entity transfers value to shareholders. It calls the transfer a return of capital (no tax) rather than a distribution (tax on distributed profits). The module flags transfers where the label changes the tax bill. The tax official reviews it using the substance-over-form rule in Organic Statute 702(10)(a). When the parties are related, the taxpayer must prove the label is correct.

10. **Tax stabilization lock monitoring**: An investor holds a lock that fixes the tax rate for up to ten years per Organic Statute 702(11). The module tracks the lock, the investment, and who owns the entity. If ownership changes by more than fifty percent, the module ends the lock and tells the investor. The module also enforces the limit on active locks: fifty total, or one-tenth of one percent of all registered entities, whichever is greater.

## Legal Mandate Traceability

| Feature | Legal Provision | Description |
|---|---|---|
| Consumption tax on every retail sale | Constitution, Article 6(13)(a); Organic Statute 702, Sections 3 and 4 | Module levies the consumption tax at the configured rate on every retail transaction with no exemptions, reduced rates, or zero rates |
| Flat income tax at uniform rate | Constitution, Article 6(13)(b) and (c); Organic Statute 702, Sections 3 and 6 | Module computes income tax at the flat rate for natural persons and legal entities, with no graduated brackets or preferential rates |
| Consumption tax credit against income tax | Constitution, Article 6(13)(d); Organic Statute 702, Section 7 | Module accumulates consumption tax paid per taxpayer and applies it as a credit against income tax liability, with no refund for excess credit and five-year carryforward |
| Land value fee assessment | Constitution, Article 6(15); Organic Statute 702, Sections 12 and 14; Regulation 070203 | Module assesses the fee on unimproved land value using the automated valuation model, with flat-rate transitional rates before cadastral survey completion |
| User fee administration | Constitution, Article 6(14); Organic Statute 702, Section 13 | Module manages fee schedules, enforces the cost-recovery cap, tracks revolving-fund institution surpluses and deficits, and supports fee waiver for persons demonstrating indigence |
| Certified digital receipts | Organic Statute 702, Section 15; Regulation 070202 | Module receives real-time receipt transmissions, verifies cryptographic hashes, links receipts to buyer accounts for credit tracking, and flags discrepancies |
| Prefilled returns | Constitution, Article 6(13)(i); Organic Statute 702, Section 15 | Module generates prefilled income tax returns from available data (wage reports, digital receipts, entity distributions) and delivers them to taxpayers for confirmation or correction |
| Risk-based audit selection | Regulation 070201 | Module runs the published algorithm against all filed returns using published factors (return size, related-party transactions, deduction ratio, industry benchmarks, consumption consistency) |
| Assessment and appeal procedure | Regulation 070201(s) and (t); Organic Statute 702, Section 22 | Module issues proposed assessments within ninety days of audit end, provides thirty-day response window, and tracks disputes through administrative resolution or court escalation |
| Interest on underpayment | Regulation 070201(u) | Module accrues interest at two percentage points above the National Prosperity Fund rate from the original due date to the date of actual payment |
| Anti-accumulation rule | Organic Statute 702, Section 9 | Module flags closely held entities with retained earnings exceeding two hundred percent of average annual operating expenses without demonstrable reinvestment |
| Transfer pricing enforcement | Organic Statute 702, Section 10; Constitution, Article 6(13)(j) | Module reviews related-party transactions between resident and foreign entities, applies arm's-length pricing, and treats shifted profits as distributed |
| Tax information confidentiality | Software catalog data classification (tax information) | Module enforces access restrictions so that individual tax records are visible only to the taxpayer, authorized tax officials, and the Fiscal Council |
| Algorithmic accountability | Software catalog design principles | Module logs inputs, logic, and output for the automated valuation model and the audit selection algorithm, enabling citizens to request explanations per Article 2(7)(e) |
| Fiscal Council monitoring | Constitution, Article 4(7); Article 6(21) | Module feeds revenue, collection, and compliance data to Frappe Insights dashboards for debt-brake monitoring, spending cap certification, and revenue adequacy projections |
| Five-year rate reconfirmation | Constitution, Article 6(13)(h); Organic Statute 702, Section 14 | Module tracks the reconfirmation cycle and alerts the Fiscal Council when a rate cycle approaches its reconfirmation deadline |
| Fee schedule certification by Fiscal Council | Constitution, Article 6(14)(f)(5); Organic Statute 702, Section 13 | Module supports the Fiscal Council's annual review of fee schedules against verified reasonable cost and records any fee reductions ordered by the Council |
| Revolving-fund surplus and deficit handling | Constitution, Article 6(14)(f)(3) and (4) | Module tracks surpluses (transferred to general fund) and deficits (covered by appropriation) for each revolving-fund institution |
| Tax stabilization locks | Organic Statute 702, Section 11 | Module administers lock applications, tracks the ten-year maximum duration, monitors beneficial ownership changes that trigger termination, and enforces the cap on active locks |
| Consumption tax anti-fraud measures | Organic Statute 702, Section 20 | Module enforces compliance bonds for new entities, applies reverse charge procedures in high-risk sectors, detects false receipts, and flags carousel fraud patterns |
| Land value fee revenue use restriction | Constitution, Article 6(15)(c) | Module tags land value fee revenue separately from general tax revenue to prevent improper transfer to the national treasury or use for unrelated purposes |
