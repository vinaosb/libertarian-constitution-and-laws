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

## 11. Cross-domain event-driven workflows

### 11.1 The problem

Government functions are partitioned by domain: civil registration handles births, deaths, and marriages. Tax handles filings and assessments. Property handles titles and transfers. Pensions handle accounts and benefits. Courts handle cases and judgments. Each domain owns its data. But a single life event often requires coordinated action across many domains simultaneously.

The current architecture in `software/README.md` Section 3.3 describes shared data through the same PostgreSQL database. That solves read-time joins: any module can query any other module's tables at read time. But it does not solve write-time coordination. When a death certificate is registered, multiple downstream domains must act: the pension system must switch to survivor benefits, the property registry must flag for inheritance transfer, the tax authority must close the account and assess the estate. Without an explicit event mechanism, each downstream domain must poll or a human must manually trigger each action.

The requirement is an event-driven layer that propagates state changes across domains automatically, with an audit trail, correction mechanisms, and anti-abuse guardrails.

### 11.2 Event bus requirements

The event bus is the middleware that carries domain events from the emitting domain to all subscribed domains. Requirements:

1. **Selected technology: NATS.** NATS is a lightweight, high-performance messaging system released under the Apache License version two. It is selected over the alternatives for the following reasons. PostgreSQL native listen and notify lacks persistence, dead-letter queue support, and performance under load, making it unsuitable for production government use. Apache Kafka adds operational complexity (Zookeeper or KRaft, partition management, consumer group coordination) that is disproportionate for a government transactional workload. RabbitMQ is viable but its routing model is more complex than needed for this publish-subscribe pattern. NATS provides persistent messaging through NATS JetStream, supports at-least-once delivery, dead-letter queues, ordered delivery per subject, and schema validation through headers. It has minimal infrastructure footprint (single binary, no external dependencies), making it deployable alongside the existing k0s container orchestration layer. The next plan verifies Frappe Framework integration feasibility and produces the adapter under `software/adapters/`.

2. **At-least-once delivery with idempotent consumers.** Every event is delivered at least once. Downstream handlers are idempotent: processing the same event twice produces the same result as processing it once. This prevents duplicate actions (double-triggering a property transfer, for example) when the event bus retries delivery.

3. **Ordered delivery per entity.** Events for the same Citizen or entity are delivered in order. Events for different entities may be delivered in parallel. This prevents a name-change event from arriving after a death event for the same person, which would produce inconsistent state.

4. **Dead-letter queue.** Events that fail processing after the configured retry limit are routed to a dead-letter queue. A human administrator reviews and resolves them. The dead-letter queue is monitored and alerts the responsible team.

5. **Event schema registry.** Every event type has a versioned schema. Schema changes are backward-compatible or explicitly breaking with a migration path. The schema registry prevents a downstream handler from misinterpreting an event after the emitting domain changes its schema.

### 11.3 Vital-events trigger table

The following table specifies the cross-domain workflows that the event bus must support. Each row represents a life event registered in one domain that triggers automated actions in other domains.

| Trigger event | Emitting domain | Downstream domain | Triggered action | Legal basis |
|---|---|---|---|---|
| Death registered | Civil Registration | Pension Accounts | Switch individual account to survivor benefits or estate transfer. Notify named beneficiaries. | Organic Statute 704 |
| Death registered | Civil Registration | Property and Land Administration | Flag all property titles for inheritance transfer. Generate transfer workflow for executor or successor. | Ordinary Statute 7004, family-law statute |
| Death registered | Civil Registration | Tax and Revenue | Close tax account. Generate estate assessment. Notify executor of filing obligations. | Organic Statute 702 |
| Death registered | Civil Registration | Electoral Commission | Remove from voter registration. Record date of removal. | Organic Statute 700 |
| Death registered | Civil Registration | Court Case Management | Transfer pending cases to estate. Notify opposing parties of change in legal capacity. | Ordinary Statute 2001 |
| Death registered | Civil Registration | Healthcare Savings | Transfer balance to beneficiary or estate. Close active treatment authorizations. | Organic Statute 703 |
| Death registered | Civil Registration | Identity (Citizen Registry) | Mark record as deceased. Retain record for fraud prevention. Do not delete. Biometric data retained per retention schedule. | Constitution, Article 5(11)(i) |
| Death registered | Civil Registration | Weapons Registry | Revoke possession authorization. Initiate transfer or surrender procedure with next of kin. | Ordinary Statute 2007 |
| Death registered | Civil Registration | Business Entity Registry | Trigger ownership succession workflow. Notify remaining partners or shareholders. | Organic Statute 711 |
| Birth registered | Civil Registration | Healthcare Savings | Create healthcare savings account. Assign contribution schedule. | Organic Statute 703 |
| Birth registered | Civil Registration | Identity (Citizen Registry) | Assign national identifier. Link to parent records. | Constitution, Article 5(11)(i) |
| Birth registered | Civil Registration | Education Registry | Enroll in future education eligibility registry. | Constitution, Article 5(11)(f) |
| Marriage or partnership registered | Civil Registration | Tax and Revenue | Update filing status options. Enable joint filing if elected. | Organic Statute 702 |
| Marriage or partnership registered | Civil Registration | Property and Land Administration | Enable joint ownership registration option. Update default succession rules. | Ordinary Statute 7004 |
| Marriage or partnership registered | Civil Registration | Pension Accounts | Update beneficiary designations if elected by account holder. | Organic Statute 704 |
| Name change approved | Civil Registration | All domains | Propagate new name across every registry: property titles, court records, licenses, identity, electoral, tax, pension, healthcare, weapons, business entities. Each domain updates its records within the statutory deadline. | Constitution, Article 5(11)(i) |
| Naturalization completed | Immigration | Electoral Commission | Register as voter. | Constitution, Article 8(2), Organic Statute 700 |
| Naturalization completed | Immigration | Tax and Revenue | Create tax account. Assign taxpayer identifier. | Organic Statute 702 |
| Naturalization completed | Immigration | Identity (Citizen Registry) | Upgrade Person record to Citizen status. Update rights and privileges. | Constitution, Article 8(2) |
| Violent felony conviction | Court Case Management | Weapons Registry | Revoke weapons possession authorization. Initiate surrender procedure. | Ordinary Statute 2007 |
| Violent felony conviction | Court Case Management | Professional Certifications | Flag certifications for review by relevant competing certification body. | Constitution, Article 5(11)(f) |
| Conviction (any) | Court Case Management | Prison Labor Management | Initiate intake and labor assessment if sentence includes incarceration. | Constitution, Article 2(1)(g), Organic Statute 701 |
| Bankruptcy or insolvency declared | Court Case Management | Financial Sector Licensing | Freeze accounts per court order. Notify creditors. | Ordinary Statutes 4001 through 4010 |
| Bankruptcy or insolvency declared | Court Case Management | Property and Land Administration | Flag property for trustee control. Prevent transfers without court authorization. | Ordinary Statute 7004 |
| Regulatory taking assessed (ten percent threshold) | Property and Land Administration | Tax and Revenue | Adjust land value fee assessment to reflect diminished value. | Constitution, Article 6(7) |
| Emergency declared | Executive (National Council) | All domains | Activate sunset timer. All emergency-triggered actions carry mandatory expiration date. No action survives past the hard sunset without reauthorization. | Constitution, Article 9(3) |

### 11.4 Correction and rollback

Government records are not immutable in all cases. A death certificate may be issued in error. A conviction may be overturned on appeal. A name change may be rescinded by court order. The event system must support correction:

1. **Reversal events.** When a record is corrected (death certificate rescinded, conviction overturned), the emitting domain publishes a reversal event. Every downstream domain that acted on the original event receives the reversal and restores prior state.

2. **Audit trail of corrections.** Every correction event records who authorized it, the legal basis for correction, and the prior and new state. The audit trail is immutable even though the records it describes are corrected.

3. **Notification of affected parties.** When a correction reverses an action that affected a third party (for example, a property transfer initiated by a death certificate that was later rescinded), the system notifies all affected parties. The notification includes the correction, the reason, and the process for disputing the correction if needed.

4. **Time-bounded reversibility.** Some actions are not reversible after a statutory deadline. For example, a tax payment disbursed to the Fiscal Council cannot be reversed after the fiscal year closes. The event system respects these statutory deadlines and marks non-reversible actions accordingly.

5. **Reversal conflict resolution.** When a reversal event arrives after a human has already acted on the original event, the system creates a reversal-conflict record rather than silently overwriting state. The conflict is routed to the authority that has jurisdiction over the affected domain. For property transfers, the property registrar resolves the conflict. For court actions, the presiding judge resolves it. For financial transactions, the Fiscal Council resolves it. The authority reviews the original event, the human action taken, the reversal event, and the legal basis for correction. The authority then issues one of three resolutions: full reversal (restore prior state and undo the human action), partial reversal (undo some but not all effects, with written justification), or denial of reversal (the human action stands, with written justification and appeal rights for the affected party). The entire conflict and resolution is recorded in the audit trail. If the authority cannot resolve the conflict within the statutory correction deadline, the matter escalates to the Ombudsman for investigation.

### 11.5 Anti-abuse guardrails

The event system is a powerful automation mechanism. Power invites abuse. The following guardrails are mandatory:

1. **No automated deprivation of rights without human authorization.** The event system may flag, queue, and prepare actions, but it does not automatically deprive a person of property, liberty, or rights without human authorization at the action point. A death event queues a property transfer, but a registrar approves the transfer. A conviction queues a weapons revocation, but a clerk confirms the revocation. This prevents a false or fraudulent event from cascading into automated rights deprivation.

2. **Fraud-resistant event sources.** Only authenticated, authorized government systems may emit events. Events are cryptographically signed by the emitting system. Forged events are rejected. The identity of the emitting system is recorded in the audit trail.

3. **Rate limiting and anomaly detection.** The event system monitors event patterns. An unusual spike in death registrations, name changes, or naturalizations triggers an alert to the Audit Office. Mass events may indicate fraud, system error, or a coordinated attack.

4. **Personal data minimization in events.** Events carry references (Citizen identifiers, case numbers), not personal data payloads. Downstream domains query the emitting domain for details they need, subject to access controls. The event bus itself does not become a secondary database of personal information.

5. **No invisible automated decisions affecting individuals.** Every automated action triggered by an event is logged and visible to the affected individual through the data-subject-access-request mechanism per Constitution, Article 2(7). The individual can see what event triggered what action, when, and on what authority.

6. **Sunset on emergency-triggered event chains.** Events triggered by an emergency declaration carry the emergency's expiration date. When the emergency expires, all event chains initiated by the emergency automatically halt. No emergency-triggered action continues past the hard sunset per Constitution, Article 9(3)(d).

## 12. Database scalability strategy

### 12.1 The design principle

The existing catalog in `software/README.md` Section 3.2 specifies a single PostgreSQL database instance shared by ERPNext, PostGIS, and Press. This is correct for an initial deployment and for small to medium adopting countries. The requirement here specifies how the database layer scales as the country grows, without requiring a rip-and-replace migration.

The guiding principle is: **government workloads partition cleanly by domain.** Courts do not write to the property database. Tax filings do not modify civil registration records. Pension contributions do not touch court case records. This natural partitioning means the system scales horizontally by giving each domain its own database, not by making one database distributed.

### 12.2 Phase one: single database (day zero to year one)

A single PostgreSQL primary with streaming read replicas. All ERPNext modules, PostGIS, and Press share this instance. PgBouncer provides connection pooling. This handles countries with populations up to approximately five million without write throughput concerns. Read-heavy workloads (citizen portals, reporting, dashboards) hit read replicas.

### 12.3 Phase two: domain-partitioned databases (year one to year five)

As transaction volume grows, partition the database by government domain. Each domain gets its own PostgreSQL primary with its own read replicas:

- Identity and Civil Registry database (Citizen records, vital events, border registration)
- Tax and Revenue database (returns, payments, assessments)
- Property and Land Administration database (parcels, titles, encumbrances, PostGIS spatial data)
- Court Case Management database (cases, filings, judgments)
- Financial database (pensions, healthcare savings, currency board, customs)
- Procurement and Contracts database (notices, bids, contracts)

Cross-domain queries that previously used SQL joins now use the event bus (section 11) for write coordination and the visibility analytics layer (section 12.5) for read aggregation. Frappe multi-site architecture supports this natively: each department runs as an isolated site with its own database, sharing data through the application programming interface and event subscriptions.

### 12.4 Phase three: per-domain distributed migration (year five and beyond, only if needed)

If a specific domain outgrows single-node PostgreSQL (unlikely for most government functions, but possible for civil registration in a large country or property transactions in a high-volume real-estate market), migrate that domain to a distributed SQL database. The candidate is YugabyteDB (PostgreSQL-compatible, Apache License version two) because it preserves the existing SQL interface, Frappe Framework compatibility, and operational model. Migration is per-domain, not whole-stack: only the domain that needs it pays the complexity cost of distributed consensus.

PostGIS compatibility must be verified before migrating the Property domain. If YugabyteDB does not support the required PostGIS functions at migration time, the Property domain stays on vanilla PostgreSQL with read replicas until the gap closes.

### 12.5 Visibility analytics layer

The cross-branch visibility system specified in `cross-branch-visibility-system.md` requires heavy read queries across all government data. Running these queries against OLTP databases would degrade transactional performance. The analytics layer solves this:

1. **Separate analytics database.** A dedicated PostgreSQL instance (or cluster) that contains materialized views, summary tables, and pre-computed aggregates from all domain databases.

2. **Population via logical replication.** Each domain database publishes selected tables through PostgreSQL logical replication to the analytics database. The analytics database subscribes and maintains its materialized views in near real time.

3. **Read isolation.** The visibility system, Frappe Insights dashboards, CKAN open-data exports, and all reporting queries hit the analytics database. They never touch the OLTP databases. This eliminates the risk of an analytics query blocking a transaction.

4. **No write-back.** The analytics database is read-only relative to the OLTP databases. Corrections and updates happen in the OLTP domain, then propagate to the analytics database through replication. The analytics layer never writes back to OLTP.

5. **Personal data minimization.** The analytics database stores aggregates and summaries, not raw personal records, wherever possible. Where individual records are needed (for example, case backlog by judge), access is governed by the same role-based controls as the OLTP system, and all queries are logged.

### 12.6 Disaster recovery and geographic redundancy

1. **Streaming replication within region.** Each PostgreSQL primary has at least one synchronous standby in the same data center for zero-data-loss failover.

2. **Asynchronous replication across regions.** For countries with multiple data centers or geographic disaster-recovery requirements, an asynchronous standby in a secondary region provides disaster recovery with a small replication lag (typically under one second for government workloads).

3. **Point-in-time recovery.** All databases maintain write-ahead log archives for point-in-time recovery to any moment within the retention period (minimum thirty days).

4. **No multi-region active-active writes on day one.** Active-active multi-region write capability adds significant complexity (conflict resolution, split-brain scenarios, consensus overhead). It is not needed for a single-country deployment. If a future adopting country spans multiple continents or requires sub-millisecond write latency across regions, the per-domain distributed migration in phase three addresses that specific need.

## 13. Open questions for the next plan

1. Exact endpoint-versioning policy and deprecation window.
2. Exact rate limits and the public-interest escalation process.
3. Exact retention period for endpoint access logs.
4. The structured-logging format adopted across all adapters.
5. The synthetic-data generation strategy for the test environment.
6. The internationalization pipeline for endpoint responses and dataset metadata.
7. The migration plan for any existing adopting-country systems the framework must absorb.
8. The Frappe Framework integration approach for NATS JetStream (custom Frappe integration or webhook-based bridge).
9. The exact materialized-view refresh strategy for the visibility analytics layer (trigger-based, scheduled, or hybrid).
