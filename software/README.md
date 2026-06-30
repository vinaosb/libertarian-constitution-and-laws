# Software Catalog: National Government Technology Stack

A unified technology architecture built on the Frappe product suite with deployment managed by Press, custom government modules on ERPNext, and a small number of specialized standalone tools. Every component traces to a specific provision in the constitution, annexes, or statutes.

---

## 1. Introduction

The legal framework defines what the government must do. This catalog defines how to do it with software. The approach uses the full Frappe product suite: ERPNext with custom government modules for core government functions, plus ten Frappe products covering human resources, learning, citizen services, analytics, constituent management, public knowledge, website building, document collaboration, government communications, and official document design. Press manages deployment across all Frappe applications. Three specialized tools remain standalone because they solve fundamentally different problems at the infrastructure or database level. This gives an adopting country a unified data model, single authentication, shared workflows, and one team to maintain it all.

The legal text lives in `en/`. The software guidance lives in `software/`. They are separated by design. Legal text is authoritative and changes only through constitutional amendment or legislation. Software guidance evolves as technology matures. An adopting country could use the legal framework without this software catalog, or use the software architecture without the full legal framework.

Every requirement in this catalog traces to a specific constitutional article, annex, or statute. The mapping is explicit so that software engineers understand the legal mandate and lawyers can verify the implementation matches the text.

---

## 2. Architecture Overview

The architecture has four layers. Layer one is platform infrastructure: containers, database, identity, and security monitoring. Layer two is deployment orchestration: Press manages all Frappe applications as isolated sites on shared infrastructure. Layer three is the Frappe application suite: ERPNext with custom government modules alongside ten Frappe products covering civil service management, education, citizen services, analytics, constituent relations, public knowledge, websites, document collaboration, secure communications, and official document design. Layer four is a small set of specialized tools that stay separate because their architectures operate at the database engine level or serve a purpose no Frappe product addresses.

```
Layer 1: Platform Infrastructure
  k0s (container orchestration)
  PostgreSQL (primary database, shared by ERPNext, PostGIS, and Press)
  Keycloak (identity and single sign-on)
  Wazuh (security monitoring and compliance)

Layer 2: Deployment Orchestration
  Press (manages all Frappe applications: multi-tenancy, updates, backups, monitoring)

Layer 3: Frappe Application Suite
  ERPNext with custom government modules:
    - Identity and Civil Registry
    - Tax and Revenue
    - Property and Land Administration
    - Court Case Management
    - Prison Labor Management
    - Police Records Management
    - Military Service Tracking
    - Pension Account Management
    - Healthcare Savings Administration
    - Customs and Trade
    - Procurement and Contracts
    - Beneficial Ownership Registry
    - Environmental Monitoring
    - Accreditation and Certification
    - Arbitration Body Registry
    - Business Entity Registration
    - Vehicle, Vessel, and Space Registry
    - Weapons Registry
    - Surveillance Warrant Tracking
    - Campaign Finance and Lobby Registry

  Frappe HR (civil service management, payroll, performance)
  Frappe Learning (civic education and public servant training)
  Frappe Helpdesk (citizen services, Ombudsman, information requests)
  Frappe Insights (Fiscal Council dashboards, transparency analytics)
  Frappe CRM (constituent case management)
  Frappe Wiki (public legal knowledge base, internal procedures)
  Frappe Builder (government public websites)
  Frappe Drive (internal document collaboration)
  Frappe Gameplan with end-to-end encryption module (government communications)
  Print Designer (official forms and certificates)

Layer 4: Specialized Standalone Tools
  Decidim (participatory democracy and referendums)
  PostGIS (geospatial and cadastral data, shares PostgreSQL)
  CKAN (open data publishing)
```

### Why most functions go into the enterprise resource planning system

Registries, filing systems, account management, and monitoring are all structured-data applications with workflows, permissions, and public-facing views. That is exactly what an enterprise resource planning system does. Building them as Frappe modules instead of separate applications means shared data, shared authentication, shared deployment, and one maintenance team. A tax record connects to a property record connects to a court record connects to a voter record, all through the same citizen identifier. No separate databases to synchronize. No separate authentication systems to manage. No separate deployment pipelines to maintain.

### Why a few tools stay standalone

Three tools remain standalone. Decidim is a purpose-built democracy platform with no Frappe product equivalent. It handles citizen initiatives, participatory budgeting, referendums, and assemblies. PostGIS needs spatial database extensions that operate at the database engine level, not the application level. CKAN is optimized for publishing massive datasets with metadata, search, and application programming interface access. Gameplan with an end-to-end encryption module replaces the previous standalone messaging tool, keeping all government communications on the Frappe stack. This means one communications platform, one authentication system, one database, one deployment pipeline, and one admin team, instead of maintaining two separate systems. The end-to-end encryption module integrates the same audited cryptographic library that was used in the standalone tool, so the security properties are preserved while the operational complexity is reduced. Wazuh monitors system security and must be independent of the systems it monitors to maintain its integrity. Bolting any of these remaining standalone tools onto a Frappe product would produce worse results than running them separately.

---

## 3. The National Frappe Platform

### 3.1 Why ERPNext

ERPNext runs on the Frappe Framework. Frappe is designed for rapid custom application development: developers define data structures as DocTypes, build workflows with a visual builder, expose data through a mature representational state transfer application programming interface, and manage permissions through a granular role-based access control system. This makes it possible to build a government module in days instead of months.

Four reasons ERPNext over the alternatives. First, Frappe Framework has no enterprise and community feature split. Other enterprise resource planning systems lock reporting, inventory, and manufacturing features behind a commercial license. ERPNext releases everything under one license. Second, Frappe supports multi-site architecture: different government departments run isolated instances on the same code base, sharing data where needed but maintaining operational independence. Third, Frappe is released under the GNU Affero General Public License version three, which keeps all modifications open. Fourth, a small team can maintain the entire stack because everything runs on one framework instead of a dozen unrelated applications.

### 3.2 Base Deployment

The base deployment consists of a single PostgreSQL database instance with the PostGIS extension enabled, ERPNext installed with its standard business modules disabled (manufacturing, retail point of sale, and similar modules are not needed for government operations), Keycloak configured as the identity provider with ERPNext authenticating through it via OpenID Connect, government-specific modules installed as Frappe custom applications, a public-facing portal enabled for citizen self-service access, the representational state transfer application programming interface enabled for machine-readable data access as required by Constitution, Article 2(7)(b), and Press deployed as the deployment orchestrator managing all Frappe applications. Each government department runs as an isolated Frappe site managed by Press, with its own data isolation but sharing the same PostgreSQL database.

### 3.3 Shared Data Model

All modules share common data structures. Every record links to a Citizen or Person record in the Identity module. Every financial transaction posts to the same accounting ledger. Every approval workflow uses the same workflow engine. Every document uses the same versioning and audit trail. Every public record publishes through the same portal.

This eliminates data silos. Tax records connect to property records connect to court records connect to voter records, all through the same citizen identifier. When a citizen updates their address in one module, every other module sees the change. When a judge issues an order in the Court module, the Police module sees it immediately. The shared data model is the primary reason for choosing a single backbone instead of separate applications.

### 3.4 Press as Deployment Orchestrator

Press manages all Frappe applications as isolated sites on shared infrastructure. Each government department (the judiciary, the tax authority, customs, the police, and so on) runs as a separate site with its own data isolation but sharing the same PostgreSQL database. Press handles version updates per site, so one department can upgrade while others remain stable on an earlier release. Press provides automated backup with offsite storage and table-level restore for large sites. Press includes a monitoring dashboard showing site health, active jobs, and resource allocation. Press is released under the GNU Affero General Public License version three and runs on the same infrastructure as the applications it manages.

---

## 4. Custom Module Specifications

### Domain A: Identity and Civil Registry

#### Module: Citizen Registry

| Item | Detail |
|---|---|
| Legal mandate | Constitution, Article 2(7)(a) (digital signatures), Article 2(7)(c) (data portability), Article 2(8)(c) (digital identity control), Article 5(11)(i) (civil registration), Article 5(8) (border registration) |
| Purpose | Single source of truth for every person in the national territory. Links to Keycloak for authentication. |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Citizen | National identifier, name, date of birth, citizenship status, biometric hash, contact details, digital signature certificate reference |
| Birth Record | Date, location, parents, registration date, certificate number |
| Death Record | Date, location, cause, registration date, certificate number |
| Marriage Record | Spouses, date, location, registration date, certificate number |
| Partnership Record | Civil partnerships registered under family law statute |
| Border Registration | Arrival date, registration date, purpose, employment authorization, property authorization |
| Voter Registration | Linked to Citizen, electoral district, registration status, automatically created at age of majority |

**Primary workflows:**

- Birth registration within the statutory deadline
- Marriage or partnership registration with a thirty-day waiting period
- Death registration with medical certification
- Voter registration automatically triggered at age of majority per Constitution, Article 3
- Data export request per Constitution, Article 2(7)(c): citizen requests a structured machine-readable file, system generates and delivers it

**Public-facing features:** Citizens view their own records, request corrections, and export their personal data.

**Integration points:** Feeds voter registration data to the Electoral Commission. Feeds identity records to every other module as the primary person reference.

---

#### Module: Business Entity Registry

| Item | Detail |
|---|---|
| Legal mandate | Organic Statute 711 (business entities), Statute 7001 (beneficial ownership), Statute 7004 (property registration) |
| Purpose | Register and track all legal entities including corporations, partnerships, and sole proprietorships |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Legal Entity | Name, registration number, type, jurisdiction, status, registered address |
| Beneficial Owner | Linked to Legal Entity, ownership percentage, identity verified, publicly disclosed |
| Annual Filing | Financial summary, ownership changes, status confirmation |

**Primary workflows:**

- Entity formation and registration
- Ownership disclosure (ten percent or greater)
- Annual filing with status confirmation
- Dissolution and deregistration

**Public-facing features:** Public search of entities and beneficial owners for ownership of ten percent or greater.

**Integration points:** Feeds procurement module for vendor eligibility checks. Feeds tax module for entity tax obligations. Feeds court module for party lookup.

---

### Domain B: Economic and Financial

#### Module: Tax and Revenue

| Item | Detail |
|---|---|
| Legal mandate | Article 6(13) (taxation), Article 6(14) (user fees), Article 6(15) (land value fee), Statute 702 (revenue) |
| Purpose | Tax filing, assessment, collection, and enforcement for all national taxes |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Tax Return | Filer, period, tax type, line items, calculations, payment status |
| Consumption Tax Receipt | Real-time transaction recording, buyer identifier, amount, statutory reference |
| Land Value Assessment | Property reference, valuation method, fee calculation, flat-rate transitional or full algorithmic |
| Tax Payment | Amount, date, method, reference, reconciliation |
| Tax Dispute | Assessment challenged, appeal status, court reference if escalated |

**Primary workflows:**

- Consumption tax: real-time receipt transmission from businesses, automated reconciliation, prefilled returns
- Land value fee: annual assessment based on cadastral data from PostGIS, flat rate during transition per Article 12(18), full algorithmic calculation after cadastral survey completion
- Income tax: territorial basis only, prefilled returns where possible, thirty-day correction window

**Public-facing features:** File returns, view assessment history, pay online, dispute assessments.

**Integration points:** Consumes property data from the Property module for land value calculations. Feeds revenue data to Fiscal Council monitoring.

---

#### Module: Currency Board Operations

| Item | Detail |
|---|---|
| Legal mandate | Article 5(9) (currency board), Article 6(8) (currency cross-reference), Article 12(9) (establishment) |
| Purpose | Track currency reserves, manage daily disclosure, verify full backing |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Reserve Position | Date, total reserves, total currency issued, backing ratio, daily variance |
| Currency Issuance | Batch, amount, reserve deduction, authorization |
| Reserve Composition | Asset, currency, amount, mark-to-market value, last valuation date |
| Daily Disclosure | Published report, date, reserves, issuance, backing verification |

**Primary workflows:**

- Daily mark-to-market valuation of reserve basket
- Daily disclosure publication (public, machine-readable per Article 2(7)(b))
- Rebalancing trigger when basket composition drifts beyond threshold
- Conversion rate management during transition per Article 12(9)(b)

**Public-facing features:** Daily reserve disclosure, historical backing data, conversion rates.

**Integration points:** Independent of the tax system. Feeds data to Fiscal Council and Audit Office.

---

#### Module: Customs and Trade

| Item | Detail |
|---|---|
| Legal mandate | Statute 4002 (customs), Article 6(1) (free trade), Article 6(3) (capital movement) |
| Purpose | Single-window customs documentation processing |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Customs Declaration | Type, importer, exporter, goods, origin, value, tariff classification |
| Tariff Line | Harmonized System code, description, rate, origin preference, calculated duty |
| Inspection Record | Declaration reference, inspector, result, findings |
| Single Window Submission | Consolidated submission across all agencies |

**Primary workflows:**

- Electronic submission through single portal per Statute 4002, Section 7
- Automated tariff calculation
- Risk-based inspection selection
- Coordinated response across agencies
- Release authorization

**Public-facing features:** Submit declarations, track status, view tariff schedule, calculate duties.

**Integration points:** Feeds revenue data to the Tax module. Checks beneficial ownership for restricted goods.

---

#### Module: Pension Account Management

| Item | Detail |
|---|---|
| Legal mandate | Organic Statute 704 (pension), Article 5(11)(c) (three-pillar retirement) |
| Purpose | Manage the three-pillar pension system: means-tested safety net, mandatory private savings, voluntary supplementary |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Pension Account | Citizen reference, pillar type, fund manager, balance, contribution history |
| Contribution Record | Citizen, employer, amount, date, pillar allocation |
| Benefit Calculation | Citizen, eligibility date, pillar breakdown, monthly amount |
| Fund Manager | Name, license, audit status, performance report link |

**Primary workflows:**

- Mandatory contribution processing through employer payroll integration
- Safety net eligibility assessment (means-tested)
- Benefit calculation at retirement
- Account portability between fund managers
- Annual fund manager audit publication per Statute 704, Section 15

**Public-facing features:** View account balance, contribution history, projected benefits, change fund manager.

**Integration points:** Receives contributions from the Tax module (payroll data). Publishes audit reports to CKAN.

---

#### Module: Healthcare Savings Administration

| Item | Detail |
|---|---|
| Legal mandate | Organic Statute 703 (healthcare), Article 5(11)(b) (healthcare savings) |
| Purpose | Manage mandatory healthcare savings accounts, catastrophic insurance fund, provider payments |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Health Savings Account | Citizen, balance, contribution history, approved withdrawals |
| Catastrophic Fund Contribution | Citizen, amount, date, fund balance |
| Provider Claim | Provider, patient, service code, amount, savings deduction, fund deduction |
| Provider Directory | Name, license, specialties, location, telemedicine capability |
| Advance Directive | Citizen reference, directive text, registration date, revocation status |

**Primary workflows:**

- Mandatory contribution processing through payroll or direct payment
- Provider claim submission and payment
- Catastrophic fund disbursement above threshold
- Advance directive registration and revocation

**Public-facing features:** View balance, submit claims, register advance directive, find providers.

**Integration points:** Shares citizen data with the Pension module. Publishes provider directory publicly.

---

#### Module: Procurement and Contracts

| Item | Detail |
|---|---|
| Legal mandate | Statute 7001 (procurement), Annex 2(7) (defense procurement) |
| Purpose | All government procurement above threshold published with full details |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Procurement Notice | Title, description, deadline, specifications, estimated value |
| Vendor Registration | Vendor, one-time registration, capability profile |
| Bid | Procurement reference, vendor, amount, technical proposal |
| Contract | Parties, value, duration, deliverables, public publication within five business days |
| Electronic Auction | Item, participants, rules, winning bid |

**Primary workflows:**

- Mandatory electronic auction for qualifying procurements
- One-time vendor registration (no repeat paperwork)
- Award publication within five business days
- Contract publication with full details

**Public-facing features:** Browse procurement opportunities, register as vendor, submit bids, view contracts.

**Integration points:** Checks vendor eligibility against the Beneficial Ownership and Business Entity registries.

---

#### Module: Beneficial Ownership and Lobby Registry

| Item | Detail |
|---|---|
| Legal mandate | Statute 7001 (beneficial ownership, lobby meetings), Statute 7016 (extractive revenue) |
| Purpose | Corporate ownership transparency and government meeting logging |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Beneficial Ownership Filing | Legal entity, natural person, ownership percentage, verification status |
| Lobby Meeting Log | Official, date, duration, subject, participants, documents exchanged, published |
| Foreign Agent Registration | Agent, foreign principal, relationship, compensation, activities |
| Stabilization Lock | Investor, investment description, duration, terms |

**Primary workflows:**

- Annual beneficial ownership update for ownership of ten percent or greater
- Meeting logging within statutory deadline
- Foreign agent registration within fourteen days of activity commencement
- Stabilization lock filing with thirty-day processing

**Public-facing features:** Search beneficial owners by entity or person, view lobby meetings, search foreign agents.

**Integration points:** Feeds ownership data to Procurement for vendor eligibility. Feeds related-party transaction data to the Tax module.

---

### Domain C: Justice and Courts

#### Module: Court Case Management

| Item | Detail |
|---|---|
| Legal mandate | Article 4(5) (Constitutional Court), Article 4(6) (general judiciary), Article 2(15)(e) (judgment publication) |
| Purpose | Manage all court cases from filing to judgment to enforcement across all court levels |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Case | Case number, court level, case type, parties, filing date, status |
| Filing | Case reference, document type, filing party, date, content |
| Hearing | Case reference, date, location, participants, outcome |
| Judgment | Case reference, date, reasoning, holding, publication date |
| Appeal | Original case, appellate case, grounds, status |
| Enforcement Order | Judgment reference, enforcement type, status |

**Primary workflows:**

- Case filing and docketing
- Scheduling and notice generation
- Hearing management
- Judgment drafting and publication within statutory deadline
- Appeal tracking
- Enforcement order processing
- Constitutional Court fast-track during transition with thirty-day deadline per Article 12(5)(b)

**Public-facing features:** Case search, judgment database, daily dockets, published opinions.

**Integration points:** Feeds published judgments to CKAN for open data. Shares party data with Citizen and Business Entity registries.

---

#### Module: Arbitration Body Registry

| Item | Detail |
|---|---|
| Legal mandate | Article 6(9) (freedom of contract), Article 6(12) (competing arbitration bodies), Statute 2001 (civil procedure) |
| Purpose | Registry of competing private arbitration bodies, arbitrator accreditation, mutual recognition tracking |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Arbitration Body | Name, accreditation status, rules, arbitrator roster, specializations |
| Arbitrator | Name, qualifications, accreditation body, conflict disclosures, case history count |
| Arbitration Case | Parties, arbitration body, arbitrator, filing date, status, award |
| Enforcement Request | Arbitration award, court reference, enforcement status |

**Primary workflows:**

- Arbitration body accreditation and renewal
- Arbitrator accreditation and conflict tracking
- Randomized arbitrator assignment (anti-capture mechanism)
- Award enforcement through the court system
- Transitional public arbitration fallback tracking per Statute 2001, Section 12(h)

**Public-facing features:** Search arbitration bodies, verify arbitrator credentials, check case status.

**Integration points:** Feeds enforcement requests to the Court Case Management module.

---

#### Module: Prison Labor Management

| Item | Detail |
|---|---|
| Legal mandate | Article 2(1)(g) (mandatory labor), Article 2(1)(h) (no private prisons), Article 7(5) (sentencing) |
| Purpose | Track inmates, manage mandatory labor, calculate self-funding of incarceration costs |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Inmate | Citizen reference, facility, sentence, admission date, expected release, labor assignment |
| Labor Assignment | Inmate, work type, hours, wage rate, productivity metric |
| Incarceration Cost | Inmate, daily cost breakdown: housing, food, medical, security, operations |
| Labor Revenue | Inmate, assignment, revenue generated, cost offset, net contribution |
| Facility Audit | Facility, date, findings, population, labor participation rate, published |

**Primary workflows:**

- Inmate intake and labor assessment
- Daily labor tracking and wage calculation
- Monthly cost recovery calculation (labor revenue minus incarceration cost)
- Annual facility audit publication per Statute 701, Section 25
- Medical incapacity exemption processing

**Public-facing features:** Facility audit reports, labor program statistics, cost recovery data.

**Integration points:** Receives sentencing data from the Court module. Publishes audits to CKAN.

---

#### Module: Police Records Management

| Item | Detail |
|---|---|
| Legal mandate | Article 5(4) (police), Annex 1 (organized crime), Annex 2(11) (private investigators) |
| Purpose | Incident reporting, investigation management, evidence tracking, criminal records |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Incident Report | Type, date, location, reporting party, responding officer, narrative |
| Investigation | Case reference, lead investigator, status, evidence list, suspect links |
| Evidence Item | Description, collection date, chain of custody entries, storage location |
| Criminal Record | Citizen reference, conviction reference, offense, sentence, status |
| Surveillance Warrant | Applicant, target, scope, authorization date, expiration, review status |
| Private Investigator Report | Firm, filing type (quarterly or incident), date, content |

**Primary workflows:**

- Incident intake and triage
- Investigation case management with evidence chain of custody
- Surveillance warrant application and judicial authorization tracking per Annex 3(1)
- Emergency surveillance seventy-two-hour post-hoc review per Annex 3(1)(4)
- Criminal record creation upon conviction
- Private investigator quarterly and incident reporting

**Public-facing features:** Crime statistics, private investigator registry, non-confidential incident reports.

**Integration points:** Feeds cases to the Court module. Shares surveillance warrant data with the Intelligence Oversight module.

---

### Domain D: Infrastructure and Property

#### Module: Property and Land Administration

| Item | Detail |
|---|---|
| Legal mandate | Statute 7004 (property registration), Article 6(15) (land value fee), Article 6(7) (regulatory takings), Article 2(3) (property rights), Article 12(18) (cadastral transition) |
| Purpose | Complete property title registry, cadastral management, encumbrance tracking, takings calculation |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Parcel | Cadastral identifier, location polygon from PostGIS, area, land use category, zone |
| Title | Parcel reference, owner reference, acquisition date, acquisition method, title guarantee status |
| Encumbrance | Parcel reference, type (lien, easement, mortgage), holder, amount, registration date |
| Transaction | Parcel, buyer, seller, price, date, title transfer status |
| Regulatory Taking Assessment | Parcel, regulation, value before, value after, compensation owed, aggregation period |
| Building Permit | Parcel, inspector accreditation, plan, filing date, registration date, status |

**Primary workflows:**

- Title registration and transfer
- Encumbrance recording and release
- Building permit registration from private certified inspectors with fourteen-day registration per Annex 10(8)(f)(h)
- Regulatory taking assessment (aggregation rule: five-year rolling period, ten percent threshold)
- Flat-rate land value fee during cadastral transition, full algorithmic calculation after survey completion

**Public-facing features:** Property search, title verification, encumbrance check, cadastral map view.

**Integration points:** Feeds valuation data to the Tax module for land value fee calculations. Shares spatial data with PostGIS.

---

#### Module: Vehicle, Vessel, and Space Registry

| Item | Detail |
|---|---|
| Legal mandate | Statute 7005 (transport), Statute 7006 (space activities) |
| Purpose | Registration of vehicles, vessels, and space objects |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Vehicle | Registration number, owner, make, model, year, safety inspection status, emissions compliance |
| Vessel | Registration number, owner, vessel type, tonnage, ownership proof, safety inspection, crew qualifications |
| Space Object | Registration number, operator, payload description, launch date, orbital parameters, debris mitigation plan |
| Registration Certificate | Item reference, owner, issue date, status |

**Primary workflows:**

- Vehicle registration with safety standards verification
- Vessel registration with continuous electronic database access (open registry)
- Space object registration within sixty days (thirty days for small satellites)
- Strict liability recording for registry errors per Statute 7005

**Public-facing features:** Vehicle, vessel, and space object search. Registration verification.

**Integration points:** Links owners to the Citizen or Business Entity registry.

---

#### Module: Environmental Monitoring

| Item | Detail |
|---|---|
| Legal mandate | Annex 11 (environmental framework), Statute 6001 (wildlife), Statute 6002 (water), Statute 6003 (forestry), Statute 6005 (chemicals), Statute 6007 (marine), Annex 11(8) (emissions fee) |
| Purpose | Track environmental permits, emissions, water rights, wildlife quotas, chemical registrations |

**Key DocTypes:**

| DocType | Description |
|---|---|
| Environmental Permit | Type (wildlife, water, forestry, chemical, marine), holder, scope, expiration |
| Emissions Record | Source, pollutant, quantity, date, fee calculation |
| Emissions Dividend | Citizen reference, per-capita amount, payment date |
| Water Right | Holder, source, volume, riparian buffer designation, trust reference |
| Wildlife Quota | Species, quota, permits issued, traceability tags |
| Chemical Registration | Substance, hazard classification, registrant, restrictions |

**Primary workflows:**

- Permit application and approval with thirty-day publication deadline
- Emissions fee calculation and per-capita dividend distribution per Annex 11(8)
- Water rights recording and riparian buffer designation
- Wildlife quota management and traceability tag issuance
- Chemical substance registration before first placement on market

**Public-facing features:** Permit search, emissions data, water rights registry, chemical registry, wildlife quotas.

**Integration points:** Shares spatial data with PostGIS for watersheds and habitats. Publishes environmental data to CKAN.

---

## 5. Frappe Product Suite

The following Frappe products complement the custom ERPNext modules. Each product serves a specific government function without requiring custom module development. Specifications follow the same format as the custom modules in Section 4.

### Frappe HR

| Item | Detail |
|---|---|
| Product | Frappe HR (also called HRMS) |
| License | GNU General Public License version three |
| Stars | eight thousand one hundred |
| Government role | Civil service management: employee lifecycle, attendance, leave, payroll, expense management, performance evaluation |
| Legal mandate | Article 5(3) (civil service structure), Statute 701 (civil service organic statute) |
| Repurposing | Standard HR vocabulary maps to government: "employees" = civil servants, "departments" = government ministries, "payroll" = civil service payroll funded by tax revenue, "performance appraisal" = civil service evaluation per Statute 701 |

**Key adaptation points:**

- Employee records link to the Citizen Registry through Keycloak identity
- Payroll integrates with the Tax and Revenue module for withholding
- Leave policies reflect statutory holidays and vacation entitlements
- Performance evaluations feed into civil service promotion decisions
- Attendance integrates with the biometric sync tool for facility access control

---

### Frappe Learning

| Item | Detail |
|---|---|
| Product | Frappe Learning (also called LMS) |
| License | GNU Affero General Public License version three |
| Stars | three thousand |
| Government role | Civic education for citizens and compliance training for public servants |
| Legal mandate | Article 2(16)(e) (proactive publication), Article 5(11) (collective functions including education standards) |

**Two distinct use cases:**

1. **Citizen civic education.** Self-paced courses on constitutional rights, how to file taxes, how to register property, how to participate in referendums, how arbitration works, and how to start a business. Certification upon completion.
2. **Public servant training.** Mandatory courses on procurement procedures, court workflows, data protection compliance (Statute 3004), transparency obligations (Article 2(16)), and whistleblower handling (Statute 7001, Section 9). Completion tracked and reported to department heads.

**Key features used:** Structured courses with chapters and lessons, quizzes (single-choice, multiple-choice, open-ended), assignments with document submission, batch enrollment for department cohorts, certification with custom templates, SCORM package support for third-party compliance content, and progress tracking per learner. Authentication through Keycloak. Roles: Moderator (training manager), Course Creator (subject matter expert), Batch Evaluator (instructor), LMS Student (citizen or civil servant).

---

### Frappe Helpdesk

| Item | Detail |
|---|---|
| Product | Frappe Helpdesk |
| License | GNU Affero General Public License version three |
| Stars | three thousand two hundred |
| Government role | Citizen service desk, Ombudsman complaint intake, and access to information request tracking |
| Legal mandate | Article 2(16) (transparency, right to request government information), Statute 7001 (access to government information, twenty business day response deadline) |

**Key adaptation:** Service level agreements mapped to statutory deadlines. An information request ticket auto-escalates to the Ombudsman if not answered within twenty business days per Statute 7001, Section 8(a). A complaint ticket routed to the Administrative Court has a separate escalation timeline per Statute 7001, Section 9. The knowledge base serves as self-service civic information, reducing ticket volume for common questions. Whistleblower intake uses a restricted-access ticket type where the reporter identity field is visible only to the Ombudsman per Statute 7001, Section 9(g).

---

### Frappe Insights

| Item | Detail |
|---|---|
| Product | Frappe Insights |
| License | GNU Affero General Public License version three |
| Stars | nine hundred sixty-three |
| Government role | Fiscal Council dashboards, Audit Office analytics, court statistics, procurement analytics, and transparency dashboards |
| Legal mandate | Article 4(7) (Fiscal Council), Article 4(8) (Audit Office), Article 2(16)(e) (proactive publication of budgets, contracts, audit reports) |

**Key dashboards:** Debt-brake monitoring (revenue versus spending against constitutional limits per Article 5(12)), procurement analytics (award patterns, vendor concentration, bid competition metrics), court statistics (case throughput, disposition time, appeal rates), tax compliance metrics (filing rates, collection efficiency, dispute volume), and transparency metrics (information request response times, proactive publication compliance). Dashboards published publicly per Article 2(16)(e) through CKAN integration. Connects directly to the shared PostgreSQL database for real-time queries.

---

### Frappe CRM

| Item | Detail |
|---|---|
| Product | Frappe CRM |
| License | GNU Affero General Public License version three |
| Stars | two thousand nine hundred |
| Government role | Constituent case management for regional and local council members |
| Legal mandate | Article 4(9) (legislature constituent service), regional governance statutes |

**Key adaptation:** "Leads" become constituent issues reported by citizens. "Deals" become active cases being resolved through government departments. "Contacts" link to the Citizen Registry. Pipeline stages track issue resolution: received, assigned, in progress, resolved, and closed. Council members see their constituent case load. Cases that require statutory action (legislation or regulation change) are flagged and routed to the relevant standing committee. Authentication through Keycloak links constituent identity to their case history.

---

### Frappe Wiki

| Item | Detail |
|---|---|
| Product | Frappe Wiki |
| License | MIT License |
| Stars | four hundred twelve |
| Government role | Public legal knowledge base and internal government procedures |
| Legal mandate | Article 2(16)(e) (proactive publication) |

**Two wikis run side by side.** The public wiki contains plain-language explanations of every constitutional article, every statute, and every annex. Citizens search for "how to file a tax return" and find step-by-step guides linked to the relevant statutory sections. The internal wiki contains government procedures: how to process a procurement bid, how to seal a court record, how to handle a whistleblower report, and how to calculate a pension benefit. Versioned with full audit trail. The public wiki is anonymous-readable. The internal wiki requires Keycloak authentication with role-based access.

---

### Frappe Builder

| Item | Detail |
|---|---|
| Product | Frappe Builder |
| License | GNU Affero General Public License version three |
| Stars | two thousand one hundred |
| Government role | All government public-facing websites |
| Legal mandate | Article 2(7)(b) (machine-readable data access), Article 2(16)(e) (proactive publication) |

Builds standardized government websites with a shared design system. Every ministry, agency, court level, and regional council gets a site built on the same template. The visual editor allows non-technical government staff to update content. Every page includes machine-readable data endpoints per Article 2(7)(b). Accessibility is built into the template. Sites are responsive and mobile-friendly. Hosting managed by Press alongside the ERPNext portal.

---

### Frappe Drive

| Item | Detail |
|---|---|
| Product | Frappe Drive |
| License | GNU Affero General Public License version three |
| Stars | seven hundred twenty-nine |
| Government role | Internal government document collaboration |
| Legal mandate | No specific statute; supports general government operations |

Provides file storage and document collaboration for inter-departmental work. Drafting committees use shared workspaces for legislation. Working groups share policy documents. Role-based access tied to Keycloak clearance levels. Document classification follows the data classification by legal reference principle. Not used for citizen-facing document submission (that goes through the ERPNext portal or Helpdesk). Note: currently in beta. Monitor for a stable release before production deployment.

---

### Frappe Gameplan with End-to-End Encryption Module

| Item | Detail |
|---|---|
| Product | Frappe Gameplan with custom end-to-end encryption module |
| License | GNU Affero General Public License version three (Gameplan), MIT License (encryption library) |
| Stars | five hundred one (Gameplan base) |
| Government role | All government internal communications |
| Legal mandate | Article 2(6) (right to encryption, no compelled key disclosure, no backdoor mandates) |

Replaces standalone messaging tools. Gameplan provides team discussions, channels, direct messages, file sharing, and project coordination. The custom end-to-end encryption module integrates the Olm and Megolm cryptographic library (the same audited library used by Matrix, released under MIT License) into Gameplan's Vue frontend. Public key exchange happens through Keycloak: each user publishes their public key to their profile, and channels encrypt messages to all members' public keys.

**End-to-end encrypted channels are used for:** Whistleblower communications per Statute 7001, Section 9(g), attorney-client privileged discussions per Statute 2002, Section 9, crisis coordination per Annex 2, National Security deliberations per Annex 1, and cabinet-level policy discussions.

**Standard (server-side encrypted) channels are used for:** General government coordination, announcements, and project management.

**Benefits of consolidation:** One communications platform instead of two. Same Keycloak authentication. Same PostgreSQL database. Same Press deployment pipeline. Same admin team. The cryptographic implementation uses a proven, independently audited library rather than custom cryptography.

---

### Print Designer

| Item | Detail |
|---|---|
| Product | Print Designer |
| License | GNU Affero General Public License version three |
| Stars | four hundred thirty-one |
| Government role | Official government forms, certificates, and legal documents |
| Legal mandate | Various (birth certificates per civil registration statute, court orders per Statute 2002, procurement documents per Statute 7001, tax forms per Statute 702) |

Visual layout tool for creating print-ready government documents. Templates include: birth, death, and marriage certificates with anti-forgery features (sequential numbering, cryptographic signing), court orders and judgments formatted per statutory requirements, procurement notices and contract templates, tax return forms, and customs declarations. Each template pulls data from the relevant ERPNext module automatically. Templates are versioned and audited.

---

## 6. Specialized Standalone Tools

### Keycloak (Identity Provider)

Manages citizen authentication across all Frappe products and all other government tools. Keycloak stays separate because identity must be independent of any application. If the enterprise resource planning system is down, citizens must still authenticate to other services. Keycloak supports OpenID Connect and OAuth 2.0, provides single sign-on across all government systems, and handles user federation, role-based access control, and multi-factor authentication. Keycloak also serves as the public key distribution point for Gameplan end-to-end encryption: each user publishes their encryption public key to their Keycloak profile, and other users retrieve it to encrypt messages.

### Decidim (Participatory Democracy)

Purpose-built for citizen initiatives, referendums, participatory budgeting, and assemblies. No Frappe product matches the specialized democratic process features Decidim provides. Used for every statutory referendum per Constitution, Article 4(9). Decidim authenticates through Keycloak and receives voter eligibility data from the Citizen Registry module.

### PostGIS (Geospatial Database)

PostgreSQL extension for spatial data. Shares the same PostgreSQL instance as ERPNext. Handles cadastral maps, watershed boundaries, electoral district maps, and environmental zones. Stays as a database extension rather than a Frappe module because spatial queries are fundamentally different from business logic. The Property module and Environmental Monitoring module query PostGIS directly for spatial operations.

### CKAN (Open Data Publishing)

Optimized for publishing massive datasets with metadata, application programming interface access, and dataset discovery. The constitutional requirement for machine-readable government data per Article 2(7)(b) means large volumes of structured data must be published. CKAN is purpose-built for this and integrates with ERPNext through scheduled representational state transfer application programming interface exports. Published datasets include court judgments, procurement contracts, beneficial ownership records, environmental data, and facility audits.

### Wazuh (Security Monitoring)

Security information and event management and compliance monitoring across all government systems. Wazuh must be independent of the systems it monitors to maintain its integrity. It monitors all Frappe applications managed by Press, Keycloak, Decidim, CKAN, and the underlying infrastructure for security events, configuration drift, and compliance violations.

---

## 7. Integration Architecture

### Authentication

Keycloak is the central identity provider. All Frappe products, Decidim, and CKAN authenticate through Keycloak via OAuth 2.0 or OpenID Connect. Citizens have one login for all government services. Officials have role-based access through the same system. When a citizen logs into the ERPNext portal, the same session credentials grant access to Decidim for referendums and CKAN for data downloads. Keycloak also stores each user's public encryption key for Gameplan end-to-end encryption, so that any user can retrieve another user's public key to encrypt messages.

### Data Sharing

All Frappe products share the PostgreSQL database through Frappe's native multi-site architecture, managed by Press. Cross-module and cross-product queries are native. The Citizen record is the primary key linking all government functions. When a property title transfers, the Court module sees the judgment, the Tax module sees the valuation change, and the Citizen module sees the updated ownership. No batch synchronization, no eventual consistency, no reconciliation scripts.

### External Integration

CKAN pulls published datasets from ERPNext through scheduled representational state transfer application programming interface exports. PostGIS queries run against the shared PostgreSQL instance. Decidim receives voter eligibility data from the Citizen Registry module through the application programming interface. Press provides the deployment pipeline for all Frappe applications, managing version updates, backups, and monitoring for each site.

### Audit Trail

Every record change across all Frappe products and modules creates an immutable audit log. The audit log itself is a Frappe DocType, making it queryable and exportable. Each entry records the timestamp, user, action, field changed, previous value, and new value. This satisfies the constitutional transparency requirements of Article 2(16). Press logging integrates with Wazuh for security monitoring across all Frappe sites.

### Public Access

The ERPNext portal provides citizen-facing access to all modules. Citizens file taxes, view property records, check pension balances, track court cases, and access government data through a single portal. Machine-readable application programming interface access is available for all public data per Article 2(7)(b). Every public view has a parallel structured data endpoint.

---

## 8. Module Build Priority

Build priority aligns with the migration phases in the Migration Roadmap.

### Phase One: Day zero to Day ninety

Deploy infrastructure: k0s, PostgreSQL, Keycloak. Deploy Press. Install ERPNext base. Build and deploy:

- Citizen Registry
- Tax and Revenue (basic consumption tax)
- Procurement and Contracts

Install Frappe Helpdesk for citizen service intake. Install Frappe Learning for initial civic education content. Install Frappe Wiki for public legal knowledge base.

These three modules cover identity, revenue collection, and spending transparency. No other government function can operate without them. The three Frappe products provide immediate citizen-facing services and public information from day one.

### Phase Two: Day ninety to Year one

Build and deploy:

- Court Case Management
- Currency Board Operations
- Pension Account Management
- Healthcare Savings Administration
- Customs and Trade
- Property and Land Administration
- Beneficial Ownership and Lobby Registry
- Business Entity Registry

Install Frappe HR for civil service management. Install Frappe Insights for Fiscal Council dashboards. Install Frappe Builder for government websites. Deploy Decidim for statutory referendums. Deploy CKAN for law and judgment publication. Deploy PostGIS for cadastral data.

### Phase Three: Year one to Year three

Build and deploy:

- Arbitration Body Registry
- Prison Labor Management
- Police Records Management
- Environmental Monitoring
- Vehicle, Vessel, and Space Registry

Install Frappe CRM for constituent services. Install Frappe Gameplan with end-to-end encryption module for government communications. Install Print Designer for official documents. Install Frappe Drive for document collaboration (once stable release available).

### Phase Four: Year three to Year ten

Build and deploy remaining custom modules:

- Military Service Tracking
- Weapons Registry
- Surveillance Warrant Tracking
- Campaign Finance and Lobby Registry
- Accreditation and Certification

Complete all integrations. Migrate all government communications to Gameplan end-to-end encryption.

---

## 9. Design Principles for Custom Module Development

1. **Every DocType maps to a legal concept.** Data entities correspond to defined terms in the constitution or statutes. The module developer reads the legal text before writing code. If a statute defines "Beneficial Owner" as a natural person holding ten percent or greater ownership, the Beneficial Owner DocType reflects that definition exactly.

2. **Open by default.** All data not explicitly exempted by law is publicly accessible per Article 2(16). Module permissions start permissive and restrict only where the constitution or a statute requires. The default state of a record is public. Confidentiality requires a specific legal basis.

3. **Machine-readable first.** Every public view has a parallel structured data endpoint (JavaScript Object Notation or Comma-Separated Values) per Article 2(7)(b). The application programming interface is not an afterthought or a separate project. It is the primary access method.

4. **Audit everything.** Every create, update, and delete is logged with timestamp, user, and reason. The audit log is itself a DocType, queryable and exportable. No back doors, no unsigned changes, no administrative overrides without logging.

5. **Algorithmic accountability.** Any automated decision (risk scoring, inspection selection, benefit calculation, fee assessment) logs its inputs, logic, and output. Citizens can request an explanation per Article 2(7)(e). The system generates a human-readable description of why it reached its conclusion.

6. **GNU Affero General Public License version three for all modules.** Every custom module is released under AGPL-3.0 to keep it permanently open. No module is proprietary. No module has a commercial edition. Improvements by one adopting country benefit all adopting countries.

7. **Multi-site ready.** Modules work across ERPNext sites so different government departments can have isolated instances sharing the same code. The judiciary runs its own site. The tax authority runs its own site. They share data through the database, not through cross-site application programming interface calls.

8. **Data classification by legal reference.** The software does not create its own data classification system. Instead, it applies the existing legal classifications defined in the constitution and statutes. Each classification maps directly to a specific constitutional article, annex, or statute, and ERPNext enforces the corresponding access controls. The four primary classifications derived from existing law are as follows.

   **Public by default.** All government data is public unless a specific legal exemption applies, per Constitution, Article 2(16). ERPNext permissions start permissive. A module developer restricts access only when the constitution or a statute requires it.

   **Personal data.** Protected by Statute 3004 (Data Protection and Privacy Act). Access requires consent or another legal basis specified in that statute. Medical data is sensitive data requiring explicit consent per Statute 5001, Section 10. ERPNext restricts personal data fields to the data subject and officials with a lawful processing purpose.

   **Trade secrets.** Exempt from disclosure under Constitution, Article 2(16)(2). ERPNext restricts access to officials with a legitimate need to know, as determined by the role assigned to their Keycloak identity.

   **National Security classified content.** The three-tier classification system (Restricted, Secret, Top Secret) is defined in Annex 1, Section 9. Only officials holding the appropriate clearance level may access content at each tier. ERPNext applies field-level access control matching clearance levels recorded in the official's identity record.

   **Court-sealed content.** Records sealed under Statute 2002 (criminal procedure) and Statute 2003 (civil procedure), and juvenile records protected under Statute 2004, Section 1(f), use ERPNext role-based access control to restrict access to authorized court personnel and law enforcement.

   **Whistleblower identities.** Protected under Statute 7001, Section 9(g). The identity field in a whistleblower report is accessible only to the Ombudsman and the Administrative Court. Every access attempt, successful or failed, generates an automatic audit log entry.

   **Tax information.** Confidential under Statute 7002, Section 10. ERPNext enforces access restrictions so that a citizen's tax records are visible only to the citizen, authorized tax officials, and the Fiscal Council for oversight purposes.

   **Statistical data.** Confidential under Statute 7004, Section 13, with a retention period of one hundred years. ERPNext enforces access restrictions and automatic retention schedules that prevent deletion before the retention period expires.

---

## 10. How to Contribute

**Module development.** Pick a module from the priority list in Section 8. Read the legal references listed in the module specification. Build the DocTypes, workflows, and public views using the Frappe Framework. Join the Frappe developer community for framework support.

**Frappe product customization.** Configure and customize the Frappe products listed in Section 5. Contributors can build Frappe Learning courses for civic education and public servant training, design Frappe Helpdesk workflows mapped to statutory deadlines, create Frappe Insights dashboards for Fiscal Council and Audit Office reporting, and write Frappe Wiki content for the public legal knowledge base.

**Integration adapters.** Build connectors between Frappe products and standalone tools: the Keycloak authentication adapter (including public key distribution for Gameplan end-to-end encryption), the CKAN data export pipeline, the Decidim voter eligibility feed, the PostGIS spatial query layer, and the Gameplan end-to-end encryption module. Build Press configuration templates for multi-tenant government deployments.

**Deployment guides.** Share deployment configurations, infrastructure-as-code templates, and lessons learned from staging environments. These go in the deployment directory.

**Testing and quality assurance.** Help test modules against the legal requirements. Verify that workflows match statutory procedures, that DocTypes match defined terms, and that public-facing features match transparency requirements.

All contributions go in the `software/` directory. Legal text in `en/` is never modified for software purposes.

---

## 11. Repository Structure

```
software/
  README.md                    # This catalog
  modules/                     # Custom Frappe module source code (future)
    citizen-registry/
    tax-and-revenue/
    court-case-management/
    property-administration/
    ...
  frappe-product-configs/      # Frappe product customization (Learning courses, Helpdesk workflows, Insights dashboards, Wiki content)
  e2ee-module/                 # Gameplan end-to-end encryption module source code
  press-configs/               # Press deployment configurations and site templates
  docs/                        # Module design documents (future)
  deployment/                  # Deployment scripts and configs (future)
  adapters/                    # Integration connectors (future)
```
