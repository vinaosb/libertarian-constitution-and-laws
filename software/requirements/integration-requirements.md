# Integration Requirements

How the documents, workflows, registries, and the Cross-Branch Visibility System connect. Requirements only, not implementation. The next plan reads these requirements and produces the adapters, schemas, and configuration under `software/adapters/` and `software/press-configs/`.

This document extends the integration architecture already specified in `software/README.md` Section 7. It does not redefine that architecture. It adds the requirements that emerge from the Government Documentation Suite (246 documents across 35 categories in `docs/en/`) and from the Cross-Branch Visibility System.

## 1. Constitutional mandates satisfied

Every integration requirement traces to a constitutional mandate or to an operational need expressed in the documentation suite.

| Mandate | Citation | How the integration satisfies it |
|---|---|---|
| Machine-readable government data | Constitution, Article 2(7)(b) | Every public surface has a parallel machine-readable endpoint |
| Data portability | Constitution, Article 2(7)(c) | Citizens export their personal data across all modules through one request |
| Algorithmic accountability | Constitution, Article 2(7)(e) | Every cross-module automated decision is logged with inputs and logic |
| Open standards | Constitution, Article 2(17) | All protocols, formats, and interfaces use open standards |
| Public by default | Constitution, Article 2(16)(a) | Aggregate data flows to CKAN by default |
| Proactive publication | Constitution, Article 2(16)(e) | Budgets, contracts, salaries, audits, regulations published on schedule |
| Right to encryption | Constitution, Article 2(6) | Internal coordination channels use end-to-end encryption |
| Single shared Citizen record | Constitution, Article 5(11)(i) (civil registration) | One Citizen identifier joins records across all modules |
| Audit trail | Constitution, Article 2(16) | Every cross-system event is logged |
| Information-request deadline | Ordinary Statute 7001, Section 8(a) | Helpdesk escalation flows to the Ombudsman |
| Whistleblower protection | Ordinary Statute 7001, Section 9(g) | Whistleblower identity flows only to the Ombudsman |
| Personal data protection | Ordinary Statute 3004 | Cross-module joins on personal data respect consent and lawful basis |
| Tax confidentiality | Ordinary Statute 7002, Section 10 | Tax data flows only to the Citizen, authorized officials, and the Fiscal Council |

## 2. Single sign-on

### 2.1 One identity provider

Keycloak is the sole identity provider for every government system, every Frappe product, every standalone tool, and every custom module. There is no second identity provider for any service. This requirement is restated from `software/README.md` Section 7 (Authentication) and made normative for the next plan.

### 2.2 Protocols

All authentication uses OpenID Connect or OAuth 2.0 through Keycloak. Multi-factor authentication is mandatory for officials and optional for citizens. Public anonymous access (the public dashboard, the public legal knowledge base, published open datasets) requires no authentication.

### 2.3 Session continuity

One login grants access to the enterprise-resource-planning portal, Decidim (referendums), CKAN (open-data downloads), the public legal knowledge base (Frappe Wiki), the public learning portal (Frappe Learning), the helpdesk (Frappe Helpdesk), the constituent case system (Frappe CRM), and the visibility system. Session logout propagates to all services within the propagation window the next plan defines.

### 2.4 Role propagation

Roles assigned by the Office of the Civil Service Commission through Frappe HR propagate to Keycloak. Keycloak propagates them to every connected service. There is no manual role assignment in any individual application. Every role change is logged.

### 2.5 Public-key distribution

Per `software/README.md` Section 6, Keycloak also serves as the public-key distribution point for the Gameplan end-to-end encryption module. Each user publishes their encryption public key to their Keycloak profile. Channels encrypt messages to all members' public keys. This integration is mandatory for internal coordination and for whistleblower intake.

## 3. Shared database

### 3.1 One PostgreSQL instance

The operational systems share a single PostgreSQL instance with the PostGIS extension enabled, as specified in `software/README.md` Section 3.2. The Cross-Branch Visibility System reads from this instance through Frappe Insights. The visibility system does not own a separate database.

### 3.2 Multi-site isolation under Press

Each government department runs as an isolated Frappe site managed by Press, sharing the PostgreSQL instance. Cross-site queries are native through the shared database. Cross-site writes are gated by Frappe's permission system and the legal-classification rules.

### 3.3 No batch synchronization, no eventual consistency

Records are consistent at the moment of commit. There is no nightly batch job that copies records between modules. There is no eventually consistent cache that lags the source of truth. When a property title transfers, every other module sees the change immediately.

### 3.4 Backup, restore, and retention

Press handles automated backup with offsite storage and table-level restore per `software/README.md` Section 3.4. Retention follows the records-retention schedule produced in `docs/en/records-and-standards/`. Statistical data retention is one hundred years under Ordinary Statute 7013, Section 6 (Privacy Protections). Personal data retention follows the lawful-basis test in Ordinary Statute 3004.

### 3.5 Data classification by legal reference

Every table, every field, and every record carries a legal classification that traces to a specific constitutional article, annex, or statute. The classifications are the seven defined in `software/README.md` Section 9: public by default, personal data, trade secrets, National Security classified content, court-sealed content, whistleblower identities, tax information. Statistical data is an eighth classification with its own retention rule. No new classification may be created without statutory authority.

## 4. Machine-readable data endpoints

### 4.1 Every public view has a parallel endpoint

Every public-facing view in the enterprise-resource-planning portal, in Frappe Builder websites, in the visibility system, and in the public legal knowledge base exposes a parallel machine-readable endpoint. This is the constitutional requirement of Constitution, Article 2(7)(b). The endpoint is the primary access method; the human-readable view is the secondary surface.

### 4.2 Default formats

Default output formats are JavaScript Object Notation and Comma-Separated Values. Geospatial endpoints additionally support Geographic Markup Language and GeoJSON. Document endpoints additionally support Markdown and PDF for human-readable documents.

### 4.3 No proprietary formats

No endpoint returns data in a proprietary format. No endpoint requires proprietary software to consume. This is the constitutional requirement of Constitution, Article 2(7)(b) (accessible without proprietary software).

### 4.4 Versioning

Every endpoint is versioned. A version change is recorded in an endpoint catalogue that the next plan produces. Old versions remain available for the deprecation window the next plan defines. Consumers can subscribe to change notifications.

### 4.5 Rate limits and fair use

Endpoints are rate-limited to protect service availability. Rate limits are published. Higher limits are available to researchers, journalists, and other public-interest consumers on request, with no fee under the open-standards and proactive-publication mandates.

### 4.6 Application-programming-interface catalogue

The next plan produces a complete catalogue of every endpoint. The catalogue lists the source module, the data entities exposed, the classification, the format, the version, and the rate limit. The catalogue is itself machine-readable.

## 5. Publish-to-open-data pipeline

### 5.1 CKAN as the public open-data platform

CKAN is the public open-data platform, per `software/README.md` Section 6. Every dataset proactively published under Constitution, Article 2(16)(e) lands in CKAN. CKAN authenticates through Keycloak for write access; reads are anonymous.

### 5.2 Scheduled exports

The pipeline runs scheduled exports from the shared PostgreSQL database to CKAN. Exports run on a cadence appropriate to the dataset: daily for currency-board reserves and fiscal dashboards; weekly for procurement awards and lobby logs; monthly for court judgments and environmental data; quarterly for audit reports and beneficial-ownership updates; annually for statistical aggregates.

### 5.3 Transformation and redaction

The pipeline transforms records for publication. Transformation includes aggregation (to avoid releasing personal data in violation of Constitution, Article 2(16)(b)), redaction of exempt fields, and format conversion. Every transformation step is logged. Every redaction decision is recorded with the exemption invoked.

### 5.4 Dataset manifest

Every published dataset has a manifest recording source records, transformation applied, exemption decisions, publication timestamp, license (public domain under the framework CC0 dedication, or the adopting country's chosen open license), and the endpoint where the same data is available in real time.

### 5.5 Provenance

Every record in CKAN traces back to its source record in the operational system. The provenance chain is auditable. The Audit Office and the public can verify that a published dataset reflects the underlying records.

### 5.6 Withdrawal and correction

When a source record is corrected, the pipeline republishes the affected dataset within the next export window. When a published dataset is found to contain data released in error, it is withdrawn and replaced. The withdrawal is logged and announced.

## 6. Inter-branch data-sharing rules

### 6.1 Default: shared through the common database

The branches share data through the common PostgreSQL instance and the common Keycloak identity. There is no separate data-sharing agreement required between branches for routine operational data. The shared Citizen identifier joins records across branches.

### 6.2 Gated categories

The following categories are gated. Sharing across branches requires a lawful basis recorded in the audit trail.

| Category | Default branch | Cross-branch sharing rule | Citation |
|---|---|---|---|
| Whistleblower identity | Ombudsman | Not shared. Access only by the Ombudsman. | Ordinary Statute 7001, Section 9(g) |
| Sealed court records | Judiciary | Shared with the issuing judge and authorized court staff only. | Ordinary Statute 2002 and 2003 |
| Juvenile records | Judiciary | Shared only under Ordinary Statute 2004, Section 1(f). | Ordinary Statute 2004 |
| Tax information | Executive (Tax and Revenue module) | Shared with the Citizen, authorized tax officials, and the Fiscal Council for oversight. | Ordinary Statute 7002, Section 10 |
| Personal health data | Executive (Healthcare Savings Administration) | Shared only with consent or another lawful basis. | Organic Statute 703 and Ordinary Statute 5001, Section 10 |
| Surveillance warrant content | Judiciary (issuing judge) and Intelligence Oversight | Shared only with the issuing judge, intelligence oversight, and the Constitutional Court on review. | Annex 3(1) and Annex 1(9) |
| National Security classified content | Executive (National Security apparatus) | Shared only with holders of the appropriate clearance recorded in Keycloak. | Annex 1, Section 9 |

### 6.3 Cross-branch coordination channels

The branches coordinate through Frappe Gameplan with the end-to-end encryption module per `software/README.md` Section 5. End-to-end encrypted channels are used for whistleblower communications, attorney-client privileged discussions, crisis coordination, National Security deliberations, and cabinet-level policy discussions. Standard channels are used for general coordination. Every channel is keyed to Keycloak identities.

### 6.4 No back-channel sharing

There is no informal, off-system sharing of gated categories between branches. Every shared record flows through the audit-logged channels above. Sharing a gated record outside these channels is a violation of Ordinary Statute 3004 and, where applicable, the relevant statute named in the table above.

## 7. Adapter catalogue

The next plan produces adapters under `software/adapters/`. The catalogue includes, at minimum, the following. Each adapter is bidirectional where the underlying system supports it and unidirectional (read-only) where the underlying system is read-only.

| Adapter | Connects | Direction | Purpose |
|---|---|---|---|
| Keycloak authentication | Keycloak and every Frappe product, Decidim, CKAN, the visibility system | Bidirectional | Single sign-on, role propagation, public-key distribution |
| Decidim voter eligibility | Citizen Registry and Decidim | One-way feed | Voter eligibility for referendums |
| CKAN export pipeline | Operational modules and CKAN | One-way feed | Proactive publication under Constitution, Article 2(16)(e) |
| PostGIS spatial layer | Property and Environmental Monitoring modules and PostGIS | Bidirectional | Cadastral, watershed, electoral-district, environmental zones |
| Gameplan end-to-end encryption module | Gameplan and Keycloak public-key infrastructure | Bidirectional | Encrypted internal coordination |
| Frappe Insights data connector | Shared PostgreSQL and Frappe Insights | Read-only | Visibility system dashboards |
| Press deployment and monitoring | Press and every Frappe site | Bidirectional | Multi-site management, updates, backups |
| Wazuh monitoring | Wazuh and every government system | Read-only (Wazuh pulls) | Security monitoring and compliance |
| Helpdesk escalation | Frappe Helpdesk and the Ombudsman's queue | One-way feed | Twenty business day deadline breach escalation |
| Procurement publication | Procurement and Contracts module and CKAN | One-way feed | Five business day award publication |
| Judgment publication | Court Case Management module and CKAN | One-way feed | Judgment-publication deadline compliance |
| Audit-trail replication | Frappe audit-trail DocType and offsite Press backup | One-way feed | Audit-trail integrity |
| Currency board disclosure | Currency Board Operations module and CKAN | One-way feed | Daily reserve disclosure |
| Prison facility audit publication | Prison Labor Management module and CKAN | One-way feed | Annual facility audit publication |
| Surveillance warrant review | Police Records Management module and the Intelligence Oversight queue | One-way feed | Seventy-two hour emergency review tracker |

## 8. Public-facing integration

### 8.1 One citizen portal

The enterprise-resource-planning portal is the single citizen-facing entry point for transactions. A citizen files taxes, registers property, checks a pension balance, tracks a court case, registers a vehicle, submits a helpdesk ticket, and requests their personal data export through one portal.

### 8.2 Public websites through Frappe Builder

Every ministry, agency, court level, regional council, and local authority website runs on Frappe Builder per `software/README.md` Section 5. Every page includes machine-readable endpoints. Every site shares the design system, the accessibility floor, and the internationalization pipeline.

### 8.3 Public legal knowledge base

Frappe Wiki serves the public legal knowledge base, with plain-language explanations of every constitutional article, statute, and annex. The wiki links to the operational documents in `docs/en/` and to the machine-readable endpoints behind every published view.

### 8.4 Open-data portal

CKAN is the open-data portal. Every dataset has a landing page with metadata, provenance, license, format options, and an application-programming-interface endpoint. The portal supports dataset search, subscription, and download in bulk.

## 9. International-system integration

### 9.1 Treaty-compliance reporting

The system produces treaty-compliance reports due under the treaty implementation guide in `en/national/treaties/`. Each report draws data from the relevant operational module and produces a machine-readable and a human-readable version. The Ministry of Foreign Affairs submits the report through the international-relations-toolkit procedures in `docs/en/`.

### 9.2 Mutual legal assistance and extradition

Requests under the mutual-legal-assistance template and the extradition-request-response procedure flow through Frappe Helpdesk with a restricted ticket type. The Ministry of Foreign Affairs, the judiciary, and the Police Records Management module share the request through the gated channels above.

### 9.3 Cross-border data transfers

Cross-border transfers of personal data follow Ordinary Statute 3004 and any applicable treaty. The pipeline logs the destination, the legal basis, the data categories, and the audit trail reference.

## 10. Non-functional integration requirements

### 10.1 Open standards throughout

Every protocol is open. Every format is open. Every interface is documented and versioned. No proprietary middleware, proprietary message broker, or proprietary enterprise service bus is permitted.

### 10.2 Free and open-source software only

Every adapter, every connector, every pipeline component is free and open-source software. The license compatibility must be verified by the next plan, especially where GNU Affero General Public License version three components integrate with components under more permissive licenses.

### 10.3 Idempotent operations

Pipeline operations are idempotent. Re-running an export produces the same dataset. Re-running an alert evaluation produces the same alert decision. Failed operations are retried with backoff. Partial failures do not corrupt the dataset.

### 10.4 Observability

Every adapter and every pipeline emits structured logs, metrics, and traces compatible with Wazuh and with the visibility system itself. The integration layer observes itself: pipeline health, adapter throughput, error rates, and queue depths appear on the executive dashboard.

### 10.5 Test infrastructure

The next plan produces a test environment with realistic but synthetic data. No real personal data is used in testing. Tests cover happy paths, deadline-breach paths, exemption paths, and failure paths. Tests run on every change to any adapter.

## 11. Open questions for the next plan

1. Exact endpoint-versioning policy and deprecation window.
2. Exact rate limits and the public-interest escalation process.
3. Exact retention period for endpoint access logs.
4. The open-message-broker or event bus selected for cross-module events (must be free and open-source).
5. The structured-logging format adopted across all adapters.
6. The synthetic-data generation strategy for the test environment.
7. The internationalization pipeline for endpoint responses and dataset metadata.
8. The migration plan for any existing adopting-country systems the framework must absorb.
