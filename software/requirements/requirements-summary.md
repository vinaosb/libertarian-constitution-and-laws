# Software Stack Requirements: Executive Summary

The scope brief for the next plan: the government software stack build. Reads the Government Documentation Suite (246 production-ready documents across 35 categories in `docs/en/`) and translates it into requirements for custom Frappe modules, Frappe product configurations, integration adapters, and deployment artifacts.

This summary frames the four companion documents. It does not replace them. Read it first, then read the others in the order recommended in `README.md`.

## 1. What the next plan delivers

The next plan reads this requirements specification and produces four categories of build artifact.

| Category | Output directory | What it contains |
|---|---|---|
| Custom Frappe modules | `software/modules/` | The twenty custom enterprise-resource-planning modules listed in `software/README.md` Section 4, extended per the inventory in this directory |
| Frappe product configurations | `software/frappe-product-configs/` | Configurations for the ten Frappe products (HR, Learning, Helpdesk, Insights, CRM, Wiki, Builder, Drive, Gameplan, Print Designer) per the inventory and the visibility system |
| Integration adapters | `software/adapters/` | The fifteen-plus adapters listed in `integration-requirements.md` Section 7 |
| Deployment configurations | `software/press-configs/` | Press site templates, Keycloak realm configurations, CKAN dataset templates, Wazuh rule sets |

## 2. Why this requirements brief exists

The existing software catalog (`software/README.md`, 940 lines) maps the technology architecture to constitutional mandates. It was written before the Government Documentation Suite existed. The suite added 246 production-ready operational documents, each with workflows, records, and deadinee constraints. The catalog needs to be extended with the documentation-driven requirements so the next plan has a complete scope brief.

This brief does three things the catalog does not.

1. It inventories every operational document and maps it to an owning module, surfacing workflow, deadline, and record requirements the catalog did not need to specify.
2. It specifies the Cross-Branch Visibility System, a situational-awareness layer above the registries that the catalog anticipated (through Frappe Insights) but did not fully specify.
3. It specifies the integration rules (single sign-on, shared database, machine-readable endpoints, open-data pipeline, inter-branch sharing) that bind the documentation suite, the registries, and the visibility system into one platform.

## 3. Constitutional mandates each requirement satisfies

The constitutional mandates the next plan must satisfy through the build. Every citation resolves against `en/national/constitution/`.

| Mandate | Citation | Requirement that satisfies it |
|---|---|---|
| Digital signatures | Constitution, Article 2(7)(a) | Citizen Registry digital-signature certificate reference; Keycloak identity; Print Designer cryptographic signing of certificates |
| Machine-readable government data | Constitution, Article 2(7)(b) | Every public view has a parallel machine-readable endpoint; CKAN publish-to-open-data pipeline; machine-readable-data-specification procedures in `docs/en/digital-government-standards/` |
| Data portability | Constitution, Article 2(7)(c) | One citizen data-export request flows across every module; data-portability-implementation and data-subject-access-request procedures in `docs/en/privacy-data-protection/` |
| Online voting | Constitution, Article 2(7)(d) | Decidim with voter-eligibility feed from the Citizen Registry; voter-registration and vote-counting-audit procedures in `docs/en/election-administration/` |
| Algorithmic accountability | Constitution, Article 2(7)(e) | Every automated decision logged; algorithmic-accountability-reporting procedure in `docs/en/privacy-data-protection/` |
| Right to encryption | Constitution, Article 2(6) | Gameplan end-to-end encryption module; Keycloak public-key distribution |
| Neural and cognitive privacy | Constitution, Article 2(8)(a) | No neural-data field in any module without specific informed consent |
| Genetic autonomy | Constitution, Article 2(8)(b) | Genetic-data-protection procedure in `docs/en/privacy-data-protection/` |
| Digital identity control | Constitution, Article 2(8)(c) | Keycloak identity is one credential among possible others; no requirement to use it for private services |
| Public by default | Constitution, Article 2(16)(a) | Module permissions start permissive; aggregate dashboards public |
| Narrow transparency exemptions | Constitution, Article 2(16)(b) | Data classification by legal reference; seven gated categories |
| Information-request response deadline | Constitution, Article 2(16)(c) | Helpdesk twenty business day escalation to the Ombudsman |
| Fee-shifting for transparency litigation | Constitution, Article 2(16)(d) | Audit trail supports court-ordered fee-shifting cases |
| Proactive publication | Constitution, Article 2(16)(e) | CKAN pipeline for budgets, contracts, salaries, audits, regulations; transparency-publication procedure in `docs/en/staff-procedures/` |
| No blanket official secrets | Constitution, Article 2(16)(f) | No general secrecy classification; only National Security content under Annex 1(9) |
| Open standards | Constitution, Article 2(17) | Open formats, protocols, and interfaces throughout |
| Civil registration | Constitution, Article 5(11)(i) | Citizen Registry birth, death, marriage, partnership records; civil-registration-toolkit procedures |
| National Council, Fiscal Council, Constitutional Court, Electoral Commission | Constitution, Article 4(1) through 4(10) | Branch-operations-manuals procedures in `docs/en/branch-operations-manuals/`; visibility-system dashboards per branch |
| Debt brake and spending cap | Constitution, Article 6(21) | Fiscal Council dashboards; debt-brake alerts in the visibility system |
| Anti-cronyism | Constitution, Article 6(16) | Procurement analytics, beneficial-ownership verification, foreign-agent registration |
| Currency board | Constitution, Article 5(9) | Currency Board Operations module; daily disclosure to CKAN |
| Property rights and regulatory takings | Constitution, Article 6(7) | Property and Land Administration module; regulatory-taking assessment workflow |
| Freedom of contract | Constitution, Article 6(9) | Arbitration Body Registry; private-arbitration-agreement templates |
| Taxation, user fees, land value fee | Constitution, Article 6(13) through 6(15) | Tax and Revenue module; Property module land-value fee assessment |
| Mandatory labor, no private prisons | Constitution, Article 2(1)(g) and 2(1)(h) | Prison Labor Management module; prison-oversight-commission procedures |
| Equal rights | Constitution, Article 2(1) | Single Citizen record for every person; no segregated registries by category of person |
| Constitutional Court fast-track during transition | Constitution, Article 12(5)(b) | Court Case Management thirty-day fast-track workflow |
| Mandatory privatization | Constitution, Article 12 | Privatization-execution-checklist and asset-valuation-methodology procedures; Procurement and Property modules |
| Cadastral transition | Constitution, Article 12(18) | Property module flat-rate transitional land value fee; full algorithmic after survey completion |

## 4. Priority order

The next plan delivers in priority order. The order aligns with the four-phase build priority in `software/README.md` Section 8 and extends it to include the visibility system and the documentation-suite-driven requirements.

### Priority one: identity, revenue, and spending transparency

No other government function operates without these. They are the foundation.

- Citizen Registry (Constitution, Article 5(11)(i))
- Tax and Revenue, basic consumption tax (Constitution, Article 6(13))
- Procurement and Contracts (Constitution, Article 2(16)(e))
- Frappe Helpdesk for citizen service intake (Ordinary Statute 7001, Section 8(a))
- Frappe Learning for civic education (Constitution, Article 2(16)(e))
- Frappe Wiki for the public legal knowledge base (Constitution, Article 2(16)(e))
- Keycloak for single sign-on across all of the above
- Press for deployment of all of the above

### Priority two: justice, finance, property, and elections

These cover the operational core. Without them the government cannot resolve disputes, manage money, register property, or hold referendums.

- Court Case Management (Constitution, Article 4(5) and 4(6))
- Currency Board Operations (Constitution, Article 5(9))
- Pension Account Management (Organic Statute 704)
- Healthcare Savings Administration (Organic Statute 703)
- Customs and Trade (Ordinary Statute 4002)
- Property and Land Administration (Ordinary Statute 7004)
- Beneficial Ownership and Lobby Registry (Ordinary Statute 7001)
- Business Entity Registry (Organic Statute 711)
- Frappe HR for civil service management (Constitution, Article 4(8)(d) merit civil service; Organic Statute 715 Civil Service Act)
- Frappe Insights for Fiscal Council dashboards (Constitution, Article 4(7))
- Frappe Builder for government websites (Constitution, Article 2(7)(b))
- Decidim for statutory referendums (Constitution, Article 4(9))
- CKAN for law and judgment publication (Constitution, Article 2(15)(e))
- PostGIS for cadastral data (Constitution, Article 12(18))

### Priority three: oversight, environment, and specialized registries

These complete the operational picture and unlock the visibility system.

- Arbitration Body Registry (Constitution, Article 6(12))
- Prison Labor Management (Constitution, Article 2(1)(g))
- Police Records Management (Constitution, Article 5(4))
- Environmental Monitoring (Annex 11)
- Vehicle, Vessel, and Space Registry (Ordinary Statutes 7005 and 7006)
- Frappe CRM for constituent services (Constitution, Article 4(9))
- Frappe Gameplan with end-to-end encryption module (Constitution, Article 2(6))
- Print Designer for official documents
- Frappe Drive for document collaboration (after stable release)

### Priority four: long-tail modules and full visibility

These extend coverage and complete the cross-branch visibility layer.

- Military Service Tracking (Constitution, Article 5(2))
- Weapons Registry (Annex 2)
- Surveillance Warrant Tracking (Annex 3(1))
- Campaign Finance and Lobby Registry (Constitution, Article 4(10))
- Accreditation and Certification (Constitution, Article 6(12))
- Cross-Branch Visibility System (Constitution, Article 2(16)(e), Article 4(7), Article 4(8))
- All adapters and integration components from `integration-requirements.md` Section 7

## 5. Scope at a glance

| Surface | Count | Source |
|---|---|---|
| Custom Frappe modules | twenty | `software/README.md` Section 4 |
| Frappe products configured | ten | `software/README.md` Section 5 |
| Specialized standalone tools | five (Keycloak, Decidim, PostGIS, CKAN, Wazuh) | `software/README.md` Section 6 |
| Operational documents supported | two hundred forty-six across thirty-five categories | `docs/en/` |
| Cross-branch dashboards | three branches plus two oversight institutions plus the public | `cross-branch-visibility-system.md` Section 3 |
| Integration adapters | fifteen-plus | `integration-requirements.md` Section 7 |
| Constitutional mandates satisfied | twenty-eight listed in this summary, Section 3 | `en/national/constitution/` |

## 6. Hard constraints (non-negotiable)

The next plan must satisfy every hard constraint below. These are not preferences; they are constitutional, statutory, or design-floor requirements.

1. Free and open-source software only. No proprietary component anywhere in the stack.
2. Open standards for every format, protocol, and interface.
3. Machine-readable parallel to every public view.
4. Public by default with narrowly tailored exemptions.
5. Single Citizen identifier joining records across all modules.
6. Single identity provider (Keycloak) for all services.
7. Single shared PostgreSQL instance (with PostGIS extension) for all operational data.
8. End-to-end encryption for sensitive internal coordination.
9. Audit trail for every read, every write, every export, every alert.
10. Anti-surveillance-state guardrails: the visibility system observes government operations, not private citizens.
11. Accessibility at the Web Content Accessibility Guidelines double-A conformance level as the floor for public surfaces.
12. Internationalization through the language-prefix model used by `docs/en/`.
13. Constitutional Court review for every expansion of the visibility system's data sources, alert triggers, or role catalogue.
14. No new surveillance powers, no risk scores on individuals, no watchlists, no facial-recognition indexes.

## 7. Open questions for the next plan

The next plan must resolve at minimum the following. Each companion document carries a longer list in its own open-questions section.

1. Performance, availability, and alert-latency targets for the visibility system.
2. Retention periods for endpoint access logs and audit-trail entries.
3. The data-classification rulebook that operationalizes Constitution, Article 2(16)(b) for every aggregate published.
4. The open message broker or event bus selected for cross-module events.
5. The structured-logging format adopted across all adapters.
6. The synthetic-data generation strategy for the test environment.
7. The migration plan for any existing adopting-country systems.
8. The localization pipeline for citizen-facing surfaces.
9. The accessibility conformance level and the audit cadence.
10. The license-compatibility verification for components under different free and open-source licenses.

## 8. What this brief does not authorize

- It does not authorize modifying legal text in `en/`.
- It does not authorize contradicting the existing software catalog in `software/README.md`. Where the catalog has a gap, the brief proposes an extension; where the catalog has an error, the brief uses the correct citation and notes the discrepancy.
- It does not authorize building, scaffolding, or configuring software. It is a requirements specification only.
- It does not authorize any new surveillance power or any expansion of personal-data collection.
- It does not authorize any proprietary component anywhere in the stack.
- It does not authorize scope creep into legal-text drafting, into operational-document revision, or into the documentation suite itself.

## 9. Companion documents

| Document | Section count | Primary audience |
|---|---|---|
| `document-workflow-inventory.md` | thirty-five categories, two hundred forty-six documents | Module owners, workflow designers, the build team |
| `foss-software-options.md` | thirty-five categories plus cross-cutting tools | Tool selection, license review, the build team |
| `cross-branch-visibility-system.md` | twelve sections | The visibility-system build team, the oversight institutions |
| `integration-requirements.md` | eleven sections | The adapter team, the deployment team, the security team |

Read in the order recommended in `README.md` Section (How to read these requirements).
