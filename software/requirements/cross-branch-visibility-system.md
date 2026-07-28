# Cross-Branch Visibility System Requirements

A national situational-awareness capability giving the executive, legislative, and judicial branches real-time visibility into government operations, fiscal position, statutory-deadline compliance, and cross-branch dependencies. Designed for peak operating efficiency with the least possible bureaucracy.

This document specifies requirements only. It does not specify implementation, schema, vendor, or deployment topology. The next plan reads these requirements and produces the build.

## 1. Purpose and scope

The Cross-Branch Visibility System is a read-mostly analytics and alerting layer that sits above the registries, workflow engines, and document stores described in `software/README.md` and the `document-workflow-inventory.md` in this directory. It consumes data the operational systems already produce. It does not own registries, approve transactions, or write legal records.

The system serves three audiences:

1. The executive branch (the National Council, its committees, and senior civil servants) needs to see service-delivery status, fiscal position, procurement pipeline, incidents, and personnel readiness.
2. The legislative branch (the National Council in its legislative role, standing committees, and individual council members) needs to see pending referendums, the statute sunset calendar, constituent caseload, Fiscal Council alerts, and budget execution.
3. The judicial branch (the Constitutional Court, the general judiciary, and the court administration office) needs to see case backlog, judgment-publication deadlines, the enforcement queue, and arbitrator availability.

The system also serves two oversight institutions that span branches:

4. The Fiscal Council (Constitution, Article 4(7)) needs revenue, spending, debt-brake, and escape-clause visibility.
5. The Audit Office and the Ombudsman (Constitution, Article 4(8)) need cross-government audit-trail, complaint, and breach visibility.

The public is a sixth audience. Most of what the branches see is also publishable in aggregate under the transparency default of Constitution, Article 2(16)(a) and the proactive-publication mandate of Constitution, Article 2(16)(e).

## 2. Constitutional and statutory mandates satisfied

The system satisfies the following mandates. Every citation resolves against the legal text in `en/national/`.

| Mandate | Citation | How the system satisfies it |
|---|---|---|
| Machine-readable government data | Constitution, Article 2(7)(b) | Every dashboard has a parallel machine-readable data endpoint |
| Data portability | Constitution, Article 2(7)(c) | Every personal-data view supports structured export to the data subject |
| Algorithmic accountability | Constitution, Article 2(7)(e) | Every automated alert logs inputs, logic, and output; affected persons receive a human-readable explanation on request |
| Digital identity control | Constitution, Article 2(8)(c) | No official is required to use the visibility system to exercise any constitutional right; access is role-gated, not identity-conditioned beyond employment status |
| Public by default | Constitution, Article 2(16)(a) | Aggregate dashboards are public unless a specific exemption applies |
| Narrow exemptions | Constitution, Article 2(16)(b) | Personal data, trade secrets, and National Security classified content are gated; everything else is public |
| Response deadline | Constitution, Article 2(16)(c) | Underlying information requests feed a deadline-breach alert |
| Proactive publication | Constitution, Article 2(16)(e) | Budgets, contracts, salaries of government officials, audit reports, and regulations are proactively published through the system |
| Open standards | Constitution, Article 2(17) | All data formats, protocols, and interfaces use open standards |
| Fiscal Council authority | Constitution, Article 4(7) | The Fiscal Council has unrestricted read access to fiscal dashboards and the escape-clause certification queue |
| Independent institutions | Constitution, Article 4(8) | The Audit Office and the Ombudsman have unrestricted read access to cross-government audit trails |
| Debt brake and spending cap | Constitution, Article 6(21) | Debt-brake and spending-cap thresholds trigger alerts to the Fiscal Council, the National Council, and the public dashboard |
| Anti-cronyism | Constitution, Article 6(16) | Procurement analytics surface vendor concentration, bid competition, and related-party flags |
| Right to encryption | Constitution, Article 2(6) | Internal coordination channels use end-to-end encryption via the Gameplan encryption module |
| Audit trail | Constitution, Article 2(16) (overall) | Every read of a record, every dashboard view, every export is logged |
| Information-request deadline | Ordinary Statute 7001, Section 8(a) | Twenty business day deadline breaches auto-escalate to the Ombudsman |
| Whistleblower protection | Ordinary Statute 7001, Section 9(g) | Whistleblower identity fields are visible only to the Ombudsman; every access is logged |
| Data protection | Ordinary Statute 3004 | Personal data is minimized, gated by consent or another lawful basis, and auditable |
| Court judgment publication | Constitution, Article 2(15)(e) | Judgment-publication deadlines appear on the judicial dashboard |

## 3. What each branch needs to see

### 3.1 Executive branch

The executive sees operational status across every collective function listed in Constitution, Article 5(1). The executive view aggregates by ministry, by region, by program, and by fiscal period.

**Service delivery.** Status of citizen-service tickets from Frappe Helpdesk, including open volume, median resolution time, deadline-breach count under Ordinary Statute 7001, Section 8(a), and escalations to the Ombudsman. Status of court case throughput from the Court Case Management module.

**Fiscal position.** Real-time revenue from the Tax and Revenue module, real-time spending from the procurement and payroll pipelines, debt-brake threshold proximity under Constitution, Article 6(21), escape-clause status certified by the Fiscal Council, and reserve position from the Currency Board Operations module.

**Procurement pipeline.** Open tenders from the Procurement and Contracts module, electronic auctions in progress, awards pending publication within the five business day deadline, vendor concentration analytics, and related-party flags from the Beneficial Ownership and Lobby Registry.

**Incidents.** Police incident counts from the Police Records Management module (aggregate, non-confidential only), environmental exceedances from the Environmental Monitoring module, cybersecurity incidents from the cybersecurity incident response procedures, and infrastructure outages.

**Personnel readiness.** Civil service strength by ministry from Frappe HR, security-service readiness from the Military Service Tracking module, and unfilled critical roles.

**Border and customs.** Border registrations from the Citizen Registry, customs declarations cleared and pending from the Customs and Trade module, and inspection outcomes.

**Continuity.** Emergency declarations active under Constitution, Article 9, mutual-aid activations, and continuity-of-government exercise status.

### 3.2 Legislative branch

The legislature sees anything that affects its calendar, its constituents, and its oversight duties under Constitution, Article 4(4) (Legislature) and Article 4(9) (Direct Democracy).

**Pending referendums.** Active referendum questions from Decidim, signature-verification status from the initiative-signature-verification procedures, balanced-summary publication status under Article 4(9), and scheduled vote dates.

**Statute sunset calendar.** Every statute and regulation has a mandatory sunset under the legal hierarchy in `docs/LEGAL-NUMBERING.md`. The visibility system surfaces sunsets due within the next twelve months, twenty-four months, and thirty-six months, grouped by organic statute, ordinary statute, and regulation.

**Constituent caseload.** Per-member case load from Frappe CRM, cases pending statutory action routed to the relevant standing committee, and cases breaching the service standard.

**Fiscal Council alerts.** Debt-brake proximity, spending-cap proximity, escape-clause certifications pending, and audit findings unresolved.

**Budget execution.** Approved budget versus actual spending by program, by ministry, and by quarter. Variances beyond threshold trigger an alert.

**Lobby and ethics.** Lobby meeting log volume from the Beneficial Ownership and Lobby Registry, foreign-agent registrations pending, conflict-of-interest disclosures filed and overdue, and revolving-door restriction enforcement actions.

**International obligations.** Treaty compliance reports due under the treaty implementation guide, extradition requests pending, and mutual-legal-assistance requests open.

**Constitutional review queue.** Pending Constitutional Court cases that may invalidate statutes, fast-track transition cases under Constitution, Article 12(5)(b), and advisory opinions requested.

### 3.3 Judicial branch

The judiciary sees anything that affects case flow, publication deadlines, and enforcement under Constitution, Article 4(5) (Constitutional Court) and Article 4(6) (General Judiciary).

**Case backlog.** Open cases by court level, by case type, by age band, and by judge. Backlog thresholds trigger alerts to the court administration office.

**Judgment-publication deadlines.** Cases with judgments pending publication within the statutory deadline. Breaches trigger an alert to the Chief Judge and the Audit Office under Constitution, Article 2(15)(e).

**Enforcement queue.** Unpaid restitution, unexecuted warrants, and unresolved enforcement orders from the Court Case Management module. Aged items trigger alerts.

**Arbitration oversight.** Active arbitration bodies, arbitrator availability, randomized assignment integrity metrics, and enforcement requests bridging to the court system.

**Prison population and labor program.** Facility population from the Prison Labor Management module, labor participation rate, cost-recovery ratio, and any facility audit findings.

**Surveillance warrants.** Active surveillance warrants by issuing authority, expiration date, and seventy-two-hour post-hoc review status under Annex 3(1)(4). The intelligence-oversight institution sees the full warrant inventory; the judiciary sees warrants it issued.

**Juvenile records access.** Every access to a sealed juvenile record under Ordinary Statute 2004, Section 1(f) is logged. The Chief Judge sees aggregate access counts and any unauthorized access attempts.

## 4. Shared data spine

### 4.1 One Citizen and Person identifier

Every record in every operational system carries the same Citizen identifier from the Citizen Registry module. Every Legal Entity carries the same Legal Entity identifier from the Business Entity Registry. The visibility system uses these identifiers to join records across modules without building a parallel identity system.

The Citizen identifier is the spine of the system. A tax payment, a court case, a property title, a pension contribution, a vehicle registration, and a voter record all reference the same Citizen. This is the architecture already specified in `software/README.md` Section 3.3 (Shared Data Model). The visibility system inherits it.

### 4.2 Master data entities

The visibility system consumes but does not own the following master data entities. Each has a canonical owning module.

| Entity | Owning module | Used by the visibility system for |
|---|---|---|
| Citizen | Citizen Registry | Joining records across all modules |
| Legal Entity | Business Entity Registry | Procurement concentration, ownership graphs |
| Parcel | Property and Land Administration | Spatial aggregations, land-value fee analytics |
| Case | Court Case Management | Judicial backlog and publication analytics |
| Contract | Procurement and Contracts | Spending analytics, vendor concentration |
| Tax Return | Tax and Revenue | Revenue analytics |
| Permit | Environmental Monitoring | Compliance analytics |
| Inmate | Prison Labor Management | Facility population analytics |
| Surveillance Warrant | Police Records Management | Oversight analytics |
| Voter Registration | Citizen Registry (sub-record) | Referendum eligibility analytics |
| Statute and Regulation | Frappe Wiki (legal knowledge base) | Sunset calendar |
| Lobby Meeting | Beneficial Ownership and Lobby Registry | Ethics analytics |

### 4.3 No new identifiers

The visibility system introduces no new identifiers. It does not assign tracking numbers, surveillance IDs, or risk scores that follow a person across the system. It uses the identifiers the operational systems already produce.

## 5. Transparency-by-default publishing layer

### 5.1 Machine-readable parallel to every view

Every dashboard, every report, and every aggregate view has a parallel machine-readable endpoint under Constitution, Article 2(7)(b). The default output formats are JavaScript Object Notation and Comma-Separated Values. The endpoints follow the open-standards mandate of Constitution, Article 2(17) and use no proprietary formats.

The publishing pipeline writes public aggregates to CKAN under the existing catalog integration described in `software/README.md` Section 6 (Specialized Standalone Tools). The visibility system adds public scheduled exports for: revenue, spending, procurement awards, court judgments published, environmental exceedances, prison population aggregates, surveillance warrant counts, lobby meeting logs, and statute sunset calendar.

### 5.2 Proactive publication

The system proactively publishes the categories named in Constitution, Article 2(16)(e): budgets, contracts, salaries of government officials, audit reports, and regulations. Publication occurs within the deadlines established by Ordinary Statute 7001. The visibility system surfaces compliance with those deadlines as a metric on the executive and legislative dashboards.

### 5.3 Public dashboard

A public dashboard, built with Frappe Builder, presents the same aggregates the branches see, minus the items gated by Constitution, Article 2(16)(b) (personal data, trade secrets, National Security classified content). The public dashboard is anonymous-readable and requires no login.

### 5.4 Open-data pipeline

The publish-to-open-data pipeline runs on a schedule. It pulls aggregates from the shared PostgreSQL database, applies the data classification rules from `software/README.md` Section 9 (Data classification by legal reference), redacts or suppresses records that fall under an exemption, and writes the result to CKAN. The pipeline is itself audited: every dataset published has a manifest recording source records, transformation applied, exemption decisions, and publication timestamp.

## 6. Role-based access tied to a single identity provider

### 6.1 Single identity provider

Access is controlled through Keycloak, the single identity provider specified in `software/README.md` Section 6. There is no second identity system for the visibility layer. Every official authenticates through Keycloak. Every role is a Keycloak role.

### 6.2 Role catalogue

The visibility system uses a defined role catalogue. Each role grants access to a specific set of dashboards, machine-readable endpoints, and exports. The catalogue is intentionally small.

| Role | Who holds it | What it can see |
|---|---|---|
| Citizen (self) | Any authenticated Citizen | Own records only, across all modules, per Constitution, Article 2(7)(c) |
| Council Member | National Council member | Executive and legislative dashboards, plus own constituent caseload |
| Council Chair | The rotating chair of the National Council | All executive and legislative dashboards |
| Standing Committee Member | Member of a named standing committee | The committee's subject dashboards only |
| Fiscal Council Member | Member of the Fiscal Council | All fiscal dashboards, escape-clause certification queue, audit findings |
| Audit Office Member | Member of the Audit Office | Cross-government audit trail, all branch dashboards, breach alerts |
| Ombudsman | The Ombudsman and authorized staff | Whistleblower identities, complaint intake, information-request breach queue |
| Chief Judge | The Chief Judge of the Constitutional Court | Judicial dashboards, sealed-record access logs, surveillance warrant inventory |
| Judge | A sitting judge | Own docket, own case backlog, own publication deadlines |
| Court Administration | Court administrative staff | Aggregate judicial dashboards, enforcement queue |
| Minister | A senior civil servant heading a ministry | The ministry's dashboards only |
| Senior Civil Servant | A civil servant with a defined portfolio | The portfolio's dashboards only |
| Public (anonymous) | Any person, no login | Public dashboard only |

Roles are assigned by the Office of the Civil Service Commission through Frappe HR. Role changes propagate to Keycloak and then to the visibility system within the propagation window the next plan defines. There is no manual access provisioning in the visibility system itself.

### 6.3 Least privilege

Access follows least privilege. A role grants the minimum set of views and endpoints the holder needs. A judge sees their own docket, not every judge's docket. A council member sees their own constituent caseload, not every member's. The Chief Judge sees the aggregate sealed-record access log, but individual sealed records remain gated by Ordinary Statute 2004, Section 1(f).

## 7. Alerting layer

### 7.1 Statutory-deadline breaches

The alerting layer fires on every statutory deadline the operational systems track. Each alert names the statute, the deadline, the record at risk, the responsible official, and the escalation path. Alerts are themselves records, audited and exportable.

| Trigger | Source | Statutory reference | Escalation path |
|---|---|---|---|
| Information request not answered in twenty business days | Frappe Helpdesk ticket age | Ordinary Statute 7001, Section 8(a) | Ombudsman, then Administrative Court |
| Procurement award not published within five business days | Procurement and Contracts module | Ordinary Statute 7001 | Audit Office, then Fiscal Council |
| Court judgment not published within statutory deadline | Court Case Management module | Constitution, Article 2(15)(e) | Chief Judge, then Audit Office |
| Surveillance warrant emergency review overdue at seventy-two hours | Police Records Management module | Annex 3(1)(4) | Intelligence Oversight, then Constitutional Court |
| Conflict-of-interest disclosure not filed by deadline | Beneficial Ownership and Lobby Registry | Ordinary Statute 7001 | Audit Office |
| Annual facility audit not published | Prison Labor Management module | Organic Statute 701 (criminal procedure, confinement provisions) and Organic Statute 718 (Prison Oversight Commission Act) | Audit Office |
| Daily reserve disclosure not published | Currency Board Operations module | Constitution, Article 5(9) | Fiscal Council |
| Statute sunset falling due within twelve months | Frappe Wiki (statute register) | Constitution, Article 11 (Amendment) and the legal hierarchy | National Council committee of jurisdiction |
| Beneficial ownership filing not renewed annually | Beneficial Ownership and Lobby Registry | Ordinary Statute 7001 | Business Entity Registry, then Audit Office |
| Foreign agent registration not filed within fourteen days | Beneficial Ownership and Lobby Registry | Ordinary Statute 7001 | Audit Office |

### 7.2 Fiscal-rule breaches

The alerting layer fires on every fiscal-rule threshold. Each alert is published simultaneously to the Fiscal Council, the National Council, and the public dashboard. The constitutional design requires public fiscal transparency, so fiscal alerts are public by default.

| Trigger | Threshold | Citation | Escalation |
|---|---|---|---|
| Spending cap proximity | Fifteen percent of gross domestic product peacetime ceiling approached | Constitution, Article 6(21) and Article 5(11)(e) | Fiscal Council certifies; National Council must act |
| Debt brake breach | Borrowing exceeds the defined exceptions | Constitution, Article 6(21) | Fiscal Council suspends spending; Constitutional Court review |
| Escape-clause activation | Gross domestic product contraction more than one percent, or declared emergency | Constitution, Article 6(21)(e) | Fiscal Council certifies; mandatory amortization schedule five to ten years |
| Two-year fiscal sunset | War-emergency fiscal suspension exceeds two cumulative years | Constitution, Article 9(7)(g) | Fresh referendum required to extend |
| Reserve backing shortfall | Currency board reserve ratio falls below full backing | Constitution, Article 5(9) | Currency Board must rebalance; Fiscal Council notification |
| Safety-net spending cap | Two percent of gross domestic product ceiling approached | Constitution, Article 5(11)(h) | Fiscal Council notification |
| Healthcare spending cap | One percent of gross domestic product ceiling approached | Constitution, Article 5(11)(h) | Fiscal Council notification |

### 7.3 Operational risk alerts

The alerting layer also fires on operational risks: case backlog threshold breach, vendor concentration above a threshold, bid competition falling below a threshold, system outage, security incident detected by Wazuh, and continuity-of-government exercise failure. These alerts route to the relevant executive owner and, where relevant, the Audit Office.

### 7.4 No personal-data alerts

The alerting layer never fires on personal data about a Citizen that is not already the subject of a public proceeding. It does not generate "risk scores" on individuals. It does not flag persons of interest. It does not aggregate personal behavior. The system observes government operations and aggregate outcomes, not the population.

## 8. Audit-trail requirement

### 8.1 Every access is logged

Every dashboard view, every record read, every export, and every alert fired creates an immutable audit-log entry under the existing audit-trail architecture in `software/README.md` Section 7. Each entry records the timestamp, the authenticated user, the role, the action, the records touched, and the legal basis for access.

The audit log is itself a Frappe DocType. It is queryable and exportable. The Audit Office has unrestricted read access to it. The Ombudsman has read access to entries touching complaints and whistleblower reports.

### 8.2 Special audit requirements for sensitive data

The following categories of access receive enhanced audit treatment.

| Data category | Additional audit requirement | Citation |
|---|---|---|
| Whistleblower identity | Every access attempt (successful or failed) logged; only the Ombudsman may read | Ordinary Statute 7001, Section 9(g) |
| Sealed court records | Every access logged; only authorized court personnel may read | Ordinary Statute 2002 (criminal procedure) and 2003 (civil procedure) |
| Juvenile records | Every access logged; aggregate access counts visible to the Chief Judge | Ordinary Statute 2004, Section 1(f) |
| Tax information | Every access logged; access limited to the Citizen, authorized tax officials, and the Fiscal Council for oversight | Ordinary Statute 7002, Section 10 |
| Personal health data | Every access logged; access requires explicit consent or another lawful basis | Organic Statute 703 and Ordinary Statute 5001, Section 10 |
| Statistical data | Access restricted; retention enforced for one hundred years | Ordinary Statute 7013, Section 6 |
| Surveillance warrant content | Every access logged; access limited to the issuing judge and intelligence oversight | Annex 3(1) and Annex 1(9) |
| National Security classified content | Access limited by clearance tier recorded in Keycloak | Annex 1, Section 9 |

### 8.3 Audit-trail integrity

The audit trail is append-only. No official, no administrator, and no automated process may modify or delete an entry. The trail is replicated offsite by Press under the existing backup architecture in `software/README.md` Section 3.4. Wazuh monitors the trail itself for tampering attempts.

## 9. Anti-surveillance-state guardrails

This section states guardrails that override any efficiency or feature argument. The visibility system observes government operations, not private citizens. It is a transparency and oversight tool, not a population-monitoring tool.

### 9.1 Observe government operations, not private citizens

The system surfaces what the government is doing: which contracts it signs, which deadlines it meets or misses, which fiscal thresholds it approaches, which cases it processes, which warrants it issues. It does not surface what private citizens are doing. It does not track location, association, speech, purchases, travel, or behavior of Citizens except where a Citizen is the subject of a public government action (a filed case, a registered contract, a submitted tax return).

### 9.2 Aggregate over individual

Where the system reports on Citizens, it reports in aggregate. Vendor counts, taxpayer counts, case party counts, and beneficiary counts are aggregate by default. Drill-down to an individual record is permitted only to the official with a lawful basis for that specific record (a judge on their own docket, a tax official on a specific return, the Citizen on their own records), and every drill-down is logged.

### 9.3 Access is logged

Every read is logged. Every export is logged. Every alert subscription is logged. The Audit Office reviews access patterns periodically. Unusual access patterns (bulk reads, reads outside the holder's portfolio, reads of sensitive categories) trigger an automated notice to the Audit Office.

### 9.4 Personal data is minimized and legally gated

The system collects no new personal data. It surfaces only what the operational systems already produce. Personal data fields are gated by Constitution, Article 2(16)(b) and Ordinary Statute 3004. The default state of any field touching a Citizen is suppressed. Releasing it requires consent or another lawful basis, and the basis is recorded.

### 9.5 No new surveillance powers

The system creates no new surveillance authority. It does not authorize wiretaps, location tracking, biometric collection, social-graph analysis, predictive policing, behavioral scoring, or any power not already granted to the operating agency by the constitution or a statute. Every power used by the underlying operational systems must trace to an existing warrant, statute, or consent.

### 9.6 No anonymous tips or watchlists

The system maintains no anonymous tip lines, no watchlists, no risk scores on individuals, no facial-recognition indexes, no automated suspicion generators. Whistleblower intake exists through Frappe Helpdesk and routes to the Ombudsman only under Ordinary Statute 7001, Section 9(g). It is not a general surveillance channel.

### 9.7 Public audit of the audit system

The audit trail's own metadata (volume of accesses by role, volume of breaches, volume of unauthorized access attempts) is published quarterly in aggregate. The public can see how often each category of sensitive data was accessed, even though the public cannot see who accessed what. This makes the oversight system itself overseen.

### 9.8 Sunset and review

The Cross-Branch Visibility System is itself subject to a statutory sunset under the legal hierarchy in `docs/LEGAL-NUMBERING.md`. The implementing statute must include a periodic review by the Constitutional Court to confirm the system has not become a population-surveillance tool. If the court finds a violation, it must order the offending capability removed.

### 9.9 Constitutional review of every expansion

Any expansion of the system's data sources, alert triggers, or role catalogue requires Constitutional Court review before deployment. The court applies the test in Constitution, Article 2(16)(b) (narrow exemptions, government bears the burden) and the algorithmic-accountability test in Constitution, Article 2(7)(e).

### 9.10 Right to explanation

Any person affected by an automated alert or automated decision in the system has the right to a meaningful explanation and human review under Constitution, Article 2(7)(e). The system must produce a human-readable description of the inputs and logic that produced the alert.

## 10. Non-functional requirements

### 10.1 Performance

Dashboards render within the response-time target the next plan defines. Machine-readable endpoints respond within the target window. Alerts fire within the target detection window after the threshold is crossed. Real-time means near real-time (within minutes), not microsecond latency. The system is read-mostly and need not be transactional.

### 10.2 Availability

The system follows the availability profile of the shared PostgreSQL database and Keycloak. If the database is down, dashboards go read-only or unavailable; the operational systems continue to function because they do not depend on the visibility layer. The system must not become a single point of failure for any operational workflow.

### 10.3 Open standards

All interfaces use open standards. Data formats are open. Protocols are open. Authentication is OpenID Connect through Keycloak. No proprietary visualization library, proprietary data format, or proprietary protocol is permitted.

### 10.4 Free and open-source software only

Every component of the system is free and open-source software. No proprietary analytics engine, proprietary dashboard product, proprietary alerting tool, or proprietary business-intelligence suite is permitted. The base platform is Frappe Insights per `software/README.md` Section 5. Extensions and integrations are also free and open-source.

### 10.5 Internationalization

The public dashboard and the citizen-facing surfaces support the same language-prefix internationalization model as `docs/en/`. The next plan defines the localization pipeline.

### 10.6 Accessibility

Every dashboard and every public view complies with the accessibility standard the next plan adopts, scoped to the Web Content Accessibility Guidelines at the double-A conformance level as the floor.

## 11. What this system is not

- It is not a case-management system. Cases live in the Court Case Management module.
- It is not a registry. Registries live in their owning modules.
- It is not a payment system. Payments live in the Tax and Revenue module and the Pension and Healthcare savings modules.
- It is not a surveillance system. It generates no new surveillance powers and tracks no individual behavior.
- It is not a decision system. It surfaces and alerts; humans decide. Automated decisions are limited, gated by Constitution, Article 2(7)(e), and always reviewable.
- It is not a replacement for the Audit Office, the Fiscal Council, the Ombudsman, or the Constitutional Court. It gives those institutions better visibility; it does not perform their constitutional functions.

## 12. Open questions for the next plan

The next plan must resolve the following.

1. Exact performance, availability, and alert-latency targets.
2. The retention period for audit-log entries, consistent with Ordinary Statute 7013.
3. The data-classification rulebook that operationalizes Constitution, Article 2(16)(b) for every aggregate the system publishes.
4. The review cadence and rubric the Constitutional Court uses under the sunset clause.
5. The localization pipeline for the public dashboard.
6. The accessibility conformance level adopted as the floor.
7. The migration plan for any existing analytics tools an adopting country already operates.
8. The list of free and open-source extensions to Frappe Insights required for the alerting layer.
