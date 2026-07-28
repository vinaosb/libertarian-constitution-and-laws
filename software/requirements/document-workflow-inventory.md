# Document and Workflow Inventory

A master table mapping every one of the two hundred forty-six production-ready documents in the Government Documentation Suite (`docs/en/`) to its data entities, workflow, record produced, and owning enterprise-resource-planning module from `software/README.md`. The inventory is organized by the thirty-five category directories defined in `docs/en/AGENTS.md`.

The owning module is the single Frappe or ERPNext component that holds the system-of-record for the workflow. Where multiple modules are involved, the primary owner is named first and secondary owners follow. Where no existing catalog module owns the workflow, the gap is noted and the proposed new build (from `foss-software-options.md`) is named.

## How to read this inventory

Each category has:

1. A summary row showing the category name, document count, primary catalog owner, and the constitutional or statutory anchor.
2. A document table listing every document in the category with its workflow detail.

Workflow columns:

- **Initiates.** Who starts the workflow (citizen, vendor, official, court, automated trigger).
- **Approves.** Who signs off or decides.
- **Deadline.** The statutory or regulatory deadline, if any, with citation.
- **Escalation.** What happens on breach or non-response.
- **Record produced.** The persistent record the workflow creates.
- **Owning module.** The Frappe or ERPNext module that holds that record.

Module names refer to the catalog in `software/README.md` Sections 4 (custom modules), 5 (Frappe products), and 6 (standalone tools). Proposed new builds are marked (proposed) and defined in `foss-software-options.md`.

## Cross-cutting modules referenced

The following modules and tools are referenced throughout. They are defined in `software/README.md` and not re-described in every row.

| Module | Catalog section | Role |
|---|---|---|
| Citizen Registry | 4 (Domain A) | Single source of truth for persons; voter registration; border registration |
| Business Entity Registry | 4 (Domain A) | Legal entities and beneficial owners |
| Tax and Revenue | 4 (Domain B) | Tax returns, payments, disputes |
| Currency Board Operations | 4 (Domain B) | Reserves, issuance, daily disclosure |
| Customs and Trade | 4 (Domain B) | Declarations, tariffs, inspections |
| Pension Account Management | 4 (Domain B) | Three-pillar pension accounts |
| Healthcare Savings Administration | 4 (Domain B) | Health savings, catastrophic fund, providers |
| Procurement and Contracts | 4 (Domain B) | Notices, bids, awards, contracts |
| Beneficial Ownership and Lobby Registry | 4 (Domain B) | Ownership filings, lobby logs, foreign agents |
| Court Case Management | 4 (Domain C) | Cases, hearings, judgments, enforcement |
| Arbitration Body Registry | 4 (Domain C) | Arbitrators, bodies, cases |
| Prison Labor Management | 4 (Domain C) | Inmates, labor, cost recovery |
| Police Records Management | 4 (Domain C) | Incidents, evidence, warrants, investigator reports |
| Property and Land Administration | 4 (Domain D) | Parcels, titles, encumbrances, permits |
| Vehicle, Vessel, and Space Registry | 4 (Domain D) | Vehicles, vessels, space objects |
| Environmental Monitoring | 4 (Domain D) | Permits, emissions, water rights, wildlife, chemicals |
| Frappe HR | 5 | Civil service management and payroll |
| Frappe Learning | 5 | Civic education and staff training |
| Frappe Helpdesk | 5 | Citizen service desk and information requests |
| Frappe Insights | 5 | Dashboards and analytics |
| Frappe CRM | 5 | Constituent case management |
| Frappe Wiki | 5 | Public and internal knowledge bases |
| Frappe Builder | 5 | Public-facing websites |
| Frappe Drive | 5 | Internal document collaboration |
| Frappe Gameplan | 5 | Internal coordination channels |
| Print Designer | 5 | Official forms and certificates |
| Keycloak | 6 | Identity provider and single sign-on |
| Decidim | 6 | Referendums and participatory processes |
| PostGIS | 6 | Spatial database |
| CKAN | 6 | Open-data publishing |
| Wazuh | 6 | Security monitoring |

---

## Category 1: animal-welfare-and-veterinary (five documents)

**Primary catalog owner:** Accreditation and Certification module (priority four) for veterinary practitioner accreditation; Franchise Helpdesk for complaints; Police Records Management for cruelty investigations; Environmental Monitoring for wildlife interactions.

**Anchor:** Constitution, Article 5(11) (collective functions floor); Ordinary Statute 5001 (welfare statute family); Annex 11 (environmental framework).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| animal-cruelty-complaint | Citizen, official, or automated referral | Police investigator; prosecutor for charges | Statutory investigation deadline under Ordinary Statute 2002 | Court if charged | Complaint record, investigation file | Police Records Management; Court Case Management if charged |
| animal-welfare-standards | Legislature enacts; executive publishes | National Council; promulgated by the council chair | n/a (publication is continuous) | Audit Office for non-publication | Published standard record | Frappe Wiki (public); CKAN (dataset) |
| livestock-handling-standards | Legislature enacts; executive publishes | National Council | n/a | Audit Office | Published standard record | Frappe Wiki; CKAN |
| veterinary-practice-framework | Veterinary accrediting bodies (competing) | Accreditation and Certification module records accreditors | Annual renewal | Loss of accreditation | Accreditor record, practitioner record | Accreditation and Certification module (priority four) |
| wildlife-interaction-protocol | Environmental authority | Environmental permit officer | Statutory permit decision deadline per Annex 11 | Court appeal; Audit Office | Permit record, interaction log | Environmental Monitoring; PostGIS for habitat geometry |

---

## Category 2: anti-corruption-toolkit (nine documents)

**Primary catalog owner:** Beneficial Ownership and Lobby Registry module; Frappe Helpdesk for whistleblower intake; Frappe Insights for Audit Office analytics.

**Anchor:** Constitution, Article 4(10) (anti-backsliding and electoral integrity); Constitution, Article 6(16) (anti-cronyism); Ordinary Statute 7001 (transparency and ethics).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| whistleblower-intake-protection | Whistleblower (anonymous permitted) | Ombudsman reviews; restricted ticket type | Ombudsman acknowledgement within statutory window under Ordinary Statute 7001, Section 9(g) | Administrative Court on agency inaction | Restricted-access ticket; investigation file visible only to Ombudsman | Frappe Helpdesk (restricted type); access logged |
| beneficial-ownership-verification | Legal entity | Business Entity Registry officer | Annual filing under Ordinary Statute 7001 | Audit Office; loss of procurement eligibility | Beneficial Ownership Filing DocType | Beneficial Ownership and Lobby Registry; OpenOwnership model (proposed) |
| lobby-meeting-logging | Official who met | Disclosure reviewed by Audit Office | Within statutory deadline after meeting | Audit Office; Constitutional Court review | Lobby Meeting Log DocType | Beneficial Ownership and Lobby Registry; CKAN publication |
| foreign-agent-registration | Foreign agent | Registry officer | Fourteen days from activity commencement under Ordinary Statute 7001 | Audit Office; criminal referral if willful non-filing | Foreign Agent Registration DocType | Beneficial Ownership and Lobby Registry |
| conflict-of-interest-disclosure | Official | Designated ethics reviewer | Annual and transactional deadlines | Audit Office; removal from role | Conflict-of-Interest Disclosure DocType | Frappe HR (employee record); Beneficial Ownership and Lobby Registry (cross-link) |
| revolving-door-restriction-enforcement | Departing official | Ethics reviewer; Frappe HR triggers check | Statutory cooling-off period | Audit Office; recovery of proceeds if breached | Enforcement record | Frappe HR; Beneficial Ownership and Lobby Registry |
| anti-capture-safeguard-checklist | Audit Office | Audit Office | Periodic audit cycle | Constitutional Court on systemic capture | Audit finding record | Frappe Insights; CKAN publication |
| agency-audit-checklist | Audit Office | Audit Office | Statutory audit cadence | National Council on unresolved findings | Audit report | Frappe Insights; CKAN publication |
| corruption-risk-assessment-matrix | Audit Office or agency head | Audit Office endorses | Annual cycle | Constitutional Court | Risk-assessment record | Frappe Insights; Frappe Drive (working papers) |

---

## Category 3: branch-operations-manuals (nine documents)

**Primary catalog owner:** Frappe Wiki internal instance for manuals; Frappe Insights for dashboards each institution uses; specific operational modules per institution.

**Anchor:** Constitution, Article 4 (government structure).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| national-council | Internal procedures team | Council Secretary | n/a | Council Chair review | Versioned manual | Frappe Wiki (internal); Frappe Drive |
| constitutional-court | Court Clerk | Chief Judge | n/a | Chief Judge review | Versioned manual | Frappe Wiki (internal); Court Case Management |
| fiscal-council | Fiscal Council Secretariat | Fiscal Council Chair | n/a | Fiscal Council review | Versioned manual | Frappe Wiki (internal); Frappe Insights (fiscal dashboards) |
| electoral-commission | Commission Secretariat | Commission Chair | n/a | Commission review | Versioned manual | Frappe Wiki (internal); Decidim integration |
| audit-office | Audit Office Secretariat | Auditor General | n/a | Auditor General review | Versioned manual | Frappe Wiki (internal); Frappe Insights |
| ombudsman | Ombudsman Office | Ombudsman | n/a | Ombudsman review | Versioned manual | Frappe Wiki (internal); Frappe Helpdesk |
| currency-board | Currency Board Secretariat | Currency Board Chair | Daily disclosure under Constitution, Article 5(9) | Fiscal Council; public | Versioned manual; daily-disclosure records | Currency Board Operations; CKAN |
| intelligence-oversight | Oversight Committee | Committee Chair | n/a | Constitutional Court review | Versioned manual (classified) | Frappe Wiki (internal, clearance-gated); Police Records Management (warrant inventory) |
| prison-oversight-commission | Commission Secretariat | Commission Chair | Annual facility audit under Organic Statute 701 (confinement provisions) and Organic Statute 718 (Prison Oversight Commission Act) | Audit Office; public | Versioned manual; facility audits | Prison Labor Management; CKAN |

---

## Category 4: citizen-guides (seven documents)

**Primary catalog owner:** Frappe Wiki public instance; Frappe Learning.

**Anchor:** Constitution, Article 2(16)(e) (proactive publication); Constitution, Article 4(9) (direct democracy).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| know-your-rights | Documentation team | Publication reviewer | n/a | n/a | Published guide | Frappe Wiki (public); Frappe Learning |
| tax-filing-guide | Tax authority | Publication reviewer | Updated each tax year | n/a | Published guide | Frappe Wiki; Tax and Revenue module (live data) |
| property-registration | Property registrar | Publication reviewer | n/a | n/a | Published guide | Frappe Wiki; Property and Land Administration |
| referendum-participation | Electoral Commission | Publication reviewer | Before each referendum | n/a | Published guide | Frappe Wiki; Decidim |
| arbitration-guide | Court administration | Publication reviewer | n/a | n/a | Published guide | Frappe Wiki; Arbitration Body Registry |
| information-requests | Ombudsman | Publication reviewer | n/a | n/a | Published guide | Frappe Wiki; Frappe Helpdesk |
| starting-a-business | Business registry | Publication reviewer | n/a | n/a | Published guide | Frappe Wiki; Business Entity Registry |

---

## Category 5: civil-registration-toolkit (six documents)

**Primary catalog owner:** Citizen Registry module; Print Designer for certificates.

**Anchor:** Constitution, Article 5(11)(i) (civil registration); Constitution, Article 2(7)(a) (digital signatures on certificates).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| birth-registration | Parent, hospital, or attendant | Registrar | Statutory registration deadline (per Ordinary Statute 5001 family) | Administrative penalty; court order | Birth Record DocType; certificate | Citizen Registry; Print Designer |
| death-registration | Family, hospital, or coroner | Registrar; medical certifier | Statutory deadline | Administrative penalty | Death Record DocType; certificate | Citizen Registry; Print Designer |
| marriage-partnership-registration | Spouses or partners; officiant | Registrar | Thirty-day waiting period per catalog spec | Court review on objection | Marriage or Partnership Record DocType; certificate | Citizen Registry; Print Designer |
| name-change | Citizen | Registrar; judicial sign-off where required | Statutory publication window | Court hearing on objection | Updated Citizen Record; certificate | Citizen Registry; Court Case Management if contested |
| civil-status-correction | Citizen or registrar | Registrar; judicial sign-off where required | Statutory correction window | Court on objection | Corrected Citizen Record | Citizen Registry |
| vital-records-certification | Citizen | Registrar | Statutory response window | Ombudsman | Certified copy | Citizen Registry; Print Designer |

---

## Category 6: consumer-protection-toolkit (six documents)

**Primary catalog owner:** Franchise Helpdesk for complaints; Business Entity Registry; Accreditation and Certification module; Court Case Management for disputes.

**Anchor:** Constitution, Article 6(1) (free trade); Constitution, Article 6(12) (competing certification); framework's disclosure-based consumer protection.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| certification-mark-standards | Certifying body | Accreditation and Certification module records | Annual renewal | Loss of accreditation | Certification record | Accreditation and Certification (priority four); Business Entity Registry |
| deceptive-practice-complaint | Consumer | Helpdesk triage; routed to agency or court | Statutory response deadline | Ombudsman; Administrative Court | Complaint ticket; investigation file | Frappe Helpdesk; Court Case Management |
| disclosure-standards | Legislature enacts; executive publishes | National Council | n/a | Audit Office for non-publicication | Published standard | Frappe Wiki; CKAN |
| product-liability-framework | Legislature enacts; courts apply | National Council | n/a | Constitutional Court | Published framework | Frappe Wiki; Court Case Management |
| recall-coordination-voluntary | Manufacturer or distributor | Recall coordinator; publication to CKAN | As soon as practicable | Court on injury; Administrative Court | Recall notice record | Recall-coordination workflow (proposed); CKAN |
| warranty-templates | Documentation team | Publication reviewer | n/a | n/a | Published templates | Frappe Wiki |

---

## Category 7: court-justice-documents (nine documents)

**Primary catalog owner:** Court Case Management module; Arbitration Body Registry; Police Records Management.

**Anchor:** Constitution, Article 4(5) (Constitutional Court); Constitution, Article 4(6) (general judiciary); Constitution, Article 2(15)(e) (judgment publication); Ordinary Statutes 2001 through 2004.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| arbitration-body-accreditation-standards | Arbitration body applicant | Accreditor; Audit Office | Annual renewal | Loss of accreditation | Accreditation record | Arbitration Body Registry |
| civil-procedure-quick-reference | Court administration | Publication reviewer | n/a | n/a | Published reference | Frappe Wiki; Court Case Management |
| court-record-sealing-unsealing | Party or judge | Issuing judge; chief judge review for unsealing | Statutory decision deadline | Appellate court | Sealing or unsealing order | Court Case Management (sealed-access controlled) |
| criminal-procedure-quick-reference | Court administration | Publication reviewer | n/a | n/a | Published reference | Frappe Wiki; Court Case Management |
| juvenile-procedures | Court administration | Chief Judge | n/a | Constitutional Court | Published procedures | Frappe Wiki; Court Case Management (juvenile access logged under Ordinary Statute 2004, Section 1(f)) |
| private-investigator-reporting | Licensed investigator | Police Records officer | Quarterly and incident-based per Annex 2(11) | Loss of license; criminal referral | Investigator Report DocType | Police Records Management |
| restitution-calculation-worksheet | Court clerk; victim input | Issuing judge | At sentencing | Appellate review | Restitution order | Court Case Management |
| sentencing-guidelines-worksheet | Court clerk | Issuing judge | At sentencing | Appellate review | Sentence; worksheet record | Court Case Management; Prison Labor Management on commitment |
| victim-notification | Victim registers; automated trigger on case state | Court clerk | Statutory notification window | Ombudsman | Notification record | Victim-notification workflow (proposed) within Court Case Management |

---

## Category 8: defense-military-operations (six documents)

**Primary catalog owner:** Military Service Tracking module (priority four); Court Case Management for military justice; Frappe HR for veterans transition.

**Anchor:** Constitution, Article 5(2) (national defense); Annex 2 (security framework).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| civilian-control-verification | National Council | Council committee | Statutory verification cadence | Constitutional Court | Verification report | Civilian-control dashboard (proposed); Frappe Insights |
| defense-mobilization-plan | Executive | National Council; referendum if extended | Statutory activation | Constitutional Court | Mobilization order | Military Service Tracking; Frappe Wiki (classified access) |
| military-justice-procedures | Court administration | Chief Judge of military court | n/a | Constitutional Court review | Versioned procedures | Frappe Wiki (classified); Court Case Management |
| reservist-militia-coordination | Military Service Tracking module | Commanding officer | Annual cycle | Service chief | Drill record; readiness record | Military Service Tracking |
| rules-of-engagement-framework | Military command; legal review | National Council ratifies | n/a | Constitutional Court | Published framework | Frappe Wiki (internal, clearance-gated) |
| veterans-transition-support | Service member transitioning | Transition officer | Statutory transition window | Ombudsman | Transition record | Frappe HR; Healthcare Savings Administration; Pension Account Management |

---

## Category 9: digital-government-standards (six documents)

**Primary catalog owner:** Keycloak; CKAN; Wazuh; ERPNext application-programming-interface; PostGIS.

**Anchor:** Constitution, Article 2(7) (digital rights); Constitution, Article 2(17) (open standards).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| cybersecurity-incident-response | Wazuh detection or manual report | Incident commander; CISO | Statutory breach notification under Ordinary Statute 3004 | Ombudsman; public notification | Incident ticket; post-incident report | Frappe Helpdesk (security ticket type); Wazuh |
| digital-identity-implementation | Identity program team | Council; Electoral Commission | Statutory rollout schedule | Constitutional Court | Implementation record | Keycloak; Citizen Registry |
| e-government-service-standards | Documentation team | Publication reviewer | n/a | n/a | Published standards | Frappe Wiki; Frappe Builder (template enforcement) |
| machine-readable-data-specification | Documentation team | Publication reviewer | n/a | n/a | Published specification | Frappe Wiki; ERPNext application-programming-interface |
| open-data-publication-standards | Documentation team | Publication reviewer | n/a | n/a | Published standards | Frappe Wiki; CKAN |
| spectrum-allocation-procedures | Spectrum authority | Council; published for comment | Statutory comment window | Court appeal | Allocation record; spatial record | PostGIS; Environmental Monitoring; CKAN publication |

---

## Category 10: education-frameworks (six documents)

**Primary catalog owner:** Accreditation and Certification module (priority four); Citizen Registry for homeschool; Educational Savings Account module (proposed).

**Anchor:** Constitution, Article 5(11) (education floor); Constitution, Article 6(12) (competing certification).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| competing-certification-body-standards | Certifying body | Accreditation and Certification module | Annual renewal | Loss of recognition | Accreditation record | Accreditation and Certification (priority four) |
| credential-recognition-framework | Documentation team; legislature | National Council | n/a | Constitutional Court | Published framework | Frappe Wiki |
| curriculum-standards-baseline | Education authority | Council; published for comment | Statutory comment window | Court appeal | Published standards | Frappe Wiki; CKAN |
| educational-savings-account-administration | Parent or guardian | Account administrator | Statutory contribution cycle | Ombudsman; court | Account record; contribution record | Educational Savings Account module (proposed) |
| homeschool-registration | Parent or guardian | Education authority | Annual registration | Court appeal | Registration record | Citizen Registry; CKAN aggregate |
| private-school-accreditation | School operator | Competing accreditor | Annual cycle | Loss of accreditation | Accreditation record | Accreditation and Certification (priority four) |

---

## Category 11: election-administration (seven documents)

**Primary catalog owner:** Decidim; Citizen Registry for voter eligibility; Campaign Finance and Lobby Registry module (priority four).

**Anchor:** Constitution, Article 4(9) (direct democracy); Constitution, Article 4(10) (anti-backsliding); Ordinary Statute 7001.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| voter-registration | Citizen at age of majority (automated trigger per Constitution, Article 3) | Electoral Commission | Automated | Constitutional Court | Voter Registration DocType | Citizen Registry; Decidim |
| initiative-signature-verification | Initiative committee | Electoral Commission | Statutory verification window | Constitutional Court | Verification report | Decidim; Citizen Registry cross-check |
| referendum-question-formulation | Initiative committee or council | Electoral Commission; Constitutional Court review | Statutory formulation window | Constitutional Court | Ballot question record | Decidim; Print Designer |
| balanced-summary-drafting-manual | Documentation team; council | Publication reviewer | Before each referendum | Constitutional Court | Published manual; balanced-summary pamphlet | Frappe Wiki; Frappe Drive (drafting); Print Designer |
| campaign-finance-reporting | Campaign committee | Audit Office review | Statutory reporting deadlines | Audit Office; criminal referral | Finance report DocType | Campaign Finance and Lobby Registry (priority four); CKAN publication |
| election-dispute-resolution | Candidate, voter, or commission | Electoral Commission; courts | Statutory dispute window | Constitutional Court | Dispute record | Decidim; Court Case Management |
| vote-counting-audit | Electoral Commission | Audit Office; political parties observe | Statutory audit window | Court recount | Audit report | Decidim; Arlo risk-limiting audit (proposed); CKAN |

---

## Category 12: emergency-crisis-management (six documents)

**Primary catalog owner:** Frappe Gameplan; Frappe Builder; ERPNext workflow; Healthcare Savings Administration pattern; Wazuh; PostGIS.

**Anchor:** Constitution, Article 9 (emergency powers); Constitution, Article 9(7)(g) (two-year fiscal sunset).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| emergency-declaration-procedure | Executive | National Council; referendum if extended | Statutory activation windows | Constitutional Court; sunset | Declaration record | ERPNext workflow; Frappe Insights (sunset tracker) |
| continuity-of-government-operations | Each branch | Council of chairs | Annual exercise | Constitutional Court | Plan record; exercise report | Frappe Drive; Frappe Insights |
| mutual-aid-activation | Affected jurisdiction | Receiving and providing authorities | Per mutual-aid agreement | Ombudsman | Activation record | Inter-Governmental Agreement Registry (proposed) |
| public-health-emergency | Health authority | Council; published notice | Statutory activation | Constitutional Court | Declaration; aggregate outbreak data | Public-health outbreak module (proposed); CKAN (aggregate) |
| critical-infrastructure-protection | Sector agency or Wazuh | Sector lead | Per sector plan | Council | Protection plan; incident record | Wazuh; PostGIS; Crisis Operations dashboard (proposed) |
| crisis-communication-template | Communications team | Publication reviewer | n/a | n/a | Published templates | Frappe Builder; Frappe Wiki |

---

## Category 13: energy-sector-frameworks (six documents)

**Primary catalog owner:** Financial Sector Licensing pattern; Utility Agreement Register (proposed); Environmental Monitoring; PostGIS.

**Anchor:** Constitution, Article 6(11) (authorization of economic activity); Annex 11 (environmental framework); Ordinary Statute 6004 (mining, extractive industries, and reclamation); Ordinary Statute 7014 (extractive revenue management).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| energy-emergency-reserve | Energy authority | Council | Statutory release authorization | Constitutional Court | Reserve record; release record | Energy-reserve DocType (proposed) |
| energy-market-framework | Legislature enacts; regulator publishes | National Council | n/a | Constitutional Court | Published framework | Frappe Wiki; CKAN |
| grid-access-non-discrimination | Grid operator; regulator | Regulator | Statutory complaint window | Court; Constitutional Court | Access agreement record | Utility Agreement Register (proposed); Court Case Management |
| power-generation-licensing | Generator applicant | Financial Sector Licensing module | Statutory licensing window | Court appeal | License record | Financial Sector Licensing module (proposed) |
| renewable-integration-standards | Regulator | Council; published for comment | Statutory comment window | Court appeal | Published standards | Frappe Wiki; PostGIS |
| resource-extraction-framework | Extractive operator | Environmental Monitoring module; revenue officer | Statutory permit window per Ordinary Statute 6004 (mining) and Ordinary Statute 7014 (extractive revenue) | Court appeal | Permit record; revenue record | Environmental Monitoring; Tax and Revenue (revenue); PostGIS |

---

## Category 14: financial-fiscal-instruments (eight documents)

**Primary catalog owner:** Tax and Revenue; Currency Board Operations; Pension Account Management; Healthcare Savings Administration; Procurement and Contracts; Frappe Insights; Sovereign Wealth sub-module (proposed).

**Anchor:** Constitution, Article 5(9) (currency board); Constitution, Article 6(21) (debt brake); Article 4(7) (Fiscal Council); Article 4(8) (Audit Office).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| annual-budget-template | Executive | National Council; referendum | Statutory budget calendar | Constitutional Court | Budget record | Frappe Insights; Print Designer; Tax and Revenue |
| currency-board-reserve-composition-report | Currency Board | Currency Board; published daily | Daily under Constitution, Article 5(9) | Fiscal Council | Reserve Composition DocType; daily disclosure | Currency Board Operations; CKAN |
| fiscal-impact-assessment | Council Budget Office | Fiscal Council certifies | Statutory assessment window | Constitutional Court | Assessment record | Frappe Insights |
| healthcare-savings-fund-reporting | Fund administrator | Healthcare Savings Administration; audit under Organic Statute 703 | Annual | Audit Office | Fund report; audit | Healthcare Savings Administration; CKAN |
| pension-fund-manager-reporting | Fund manager | Pension Account Management; audit under Organic Statute 704, Section 15 | Annual | Audit Office; loss of license | Manager report; audit | Pension Account Management; CKAN |
| procurement-spending-analysis | Audit Office or council | Audit Office | Quarterly | Fiscal Council | Analysis report | Frappe Insights; Procurement and Contracts |
| sovereign-wealth-management | Sovereign wealth manager | Council; Audit Office | Annual | Constitutional Court | Management record; audit | Sovereign Wealth sub-module (proposed); CKAN |
| tax-expenditure-reporting | Tax authority | Council; Audit Office | Annual | Constitutional Court | Expenditure report | Tax and Revenue; Frappe Insights; CKAN |

---

## Category 15: financial-sector-licensing (seven documents)

**Primary catalog owner:** Financial Sector Licensing module (proposed); Currency Board Operations; Business Entity Registry.

**Anchor:** Constitution, Article 5(9) (currency board); Constitution, Article 6(8) (currency cross-reference); Ordinary Statutes 4001 (financial regulation category).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| bank-charter-application | Bank applicant | Financial Sector Licensing module | Statutory decision window | Court appeal | Charter record | Financial Sector Licensing (proposed) |
| depositor-policyholder-protection | Regulator | Council | n/a | Constitutional Court | Published framework | Frappe Wiki; Financial Sector Licensing |
| fund-manager-accreditation | Manager applicant | Financial Sector Licensing; Pension Account Management cross-check | Statutory window | Court appeal | Accreditation record | Financial Sector Licensing (proposed); Pension Account Management |
| insurance-company-licensing | Insurer applicant | Financial Sector Licensing module | Statutory window | Court appeal | License record | Financial Sector Licensing (proposed) |
| payment-system-operator-standards | Operator applicant | Financial Sector Licensing module | Statutory window | Court appeal | License record; technical standards record | Financial Sector Licensing (proposed) |
| private-currency-issuance-framework | Issuer applicant | Currency Board reserve verification; Financial Sector Licensing | Statutory window | Constitutional Court | Issuance record; reserve-verification record | Currency Board Operations; Financial Sector Licensing (proposed) |
| securities-offering-framework | Issuer | Financial Sector Licensing module | Statutory disclosure window | Court; Administrative Court | Offering record | Financial Sector Licensing (proposed); Court Case Management |

---

## Category 16: government-contracts (ten documents)

**Primary catalog owner:** Procurement and Contracts module; Business Entity Registry; Beneficial Ownership and Lobby Registry.

**Anchor:** Constitution, Article 2(16)(e) (proactive publication); Constitution, Article 6(16) (anti-cronyism); Ordinary Statute 7001 (procurement); Annex 2(7) (defense procurement).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| build-operate-transfer | Procuring agency | Procurement officer; published | Five business day award publication under Ordinary Statute 7001 | Audit Office | Contract DocType; publication record | Procurement and Contracts; CKAN |
| concession-agreement | Procuring agency | Procurement officer; published | Five business day | Audit Office | Contract DocType; publication record | Procurement and Contracts; CKAN |
| employment-separation | Government employer | HR officer; legal sign-off | Statutory notice periods | Court | Separation record | Frappe HR |
| land-lease-agreement | Procuring agency; property owner | Procurement and Property officers | Statutory recording window | Court | Lease record; title encumbrance | Procurement and Contracts; Property and Land Administration |
| privatization-transaction | Procuring agency; asset owner | Council; referendum where required | Statutory privatization window under Article 12 | Constitutional Court | Transaction record; title transfer | Procurement and Contracts; Property and Land Administration |
| procurement-contract | Procuring agency | Procurement officer; published | Five business day | Audit Office | Contract DocType; publication | Procurement and Contracts; CKAN |
| public-private-partnership | Procuring agency | Council; published | Statutory | Audit Office; Constitutional Court | Partnership contract record | Procurement and Contracts |
| service-delivery-contract | Procuring agency | Procurement officer; published | Five business day | Audit Office | Contract DocType | Procurement and Contracts; CKAN |
| settlement-agreement | Party or court | Signatory parties; judicial sign-off where required | Statutory | Court | Settlement record | Court Case Management; Procurement and Contracts |
| software-procurement | Procuring agency | Procurement officer; published; free-and-open-source-software-only review | Five business day | Audit Office | Contract DocType | Procurement and Contracts; CKAN |

---

## Category 17: immigration-border-toolkit (seven documents)

**Primary catalog owner:** Citizen Registry Border Registration DocType; ERPNext workflow; Court Case Management.

**Anchor:** Constitution, Article 5(8) (border policy); Constitution, Article 8 (citizenship).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| asylum-processing-procedures | Asylum seeker | Asylum officer; review | Statutory decision window per Constitution, Article 5(8) | Court appeal | Asylum case record | Citizen Registry (Border Registration); Frappe Helpdesk (case) |
| border-registration-procedures | Traveler | Border officer | At entry | Court on denial | Border Registration DocType | Citizen Registry |
| deportation-due-process | Immigration authority | Immigration judge | Statutory due-process window | Court appeal; Constitutional Court | Deportation record | Court Case Management; Citizen Registry |
| naturalization-application-guide | Applicant | Naturalization officer; ceremony | Statutory naturalization window | Court appeal | Application record; naturalization certificate | Citizen Registry; Print Designer |
| refugee-status-determination | Applicant | Asylum officer; review | Statutory window | Court appeal | Determination record | Frappe Helpdesk; Citizen Registry |
| visa-category-framework | Legislature enacts; executive publishes | National Council | n/a | Constitutional Court | Published framework | Frappe Wiki |
| work-authorization-template | Applicant; sponsoring employer | Border and labor authorities | Statutory window | Court appeal | Authorization record | Citizen Registry; Business Entity Registry |

---

## Category 18: infrastructure-utility-agreements (six documents)

**Primary catalog owner:** Property and Land Administration; PostGIS; Utility Agreement Register (proposed).

**Anchor:** Constitution, Article 6(1) (free trade); Constitution, Article 6(11) (authorization of economic activity); Annex 12 (network infrastructure) if adopted.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| easement-for-utilities | Utility; property owner | Property officer; recording | Statutory recording window | Court | Easement record; title encumbrance | Property and Land Administration; Utility Agreement Register (proposed) |
| franchise-agreement | Municipality; utility | Council; published | Statutory | Court; referendum if challenged | Franchise record | Utility Agreement Register (proposed) |
| network-infrastructure-access | Operator; infrastructure owner | Regulator; council | Statutory | Court | Access agreement record | Utility Agreement Register (proposed); PostGIS |
| right-of-way-agreement | Infrastructure provider; property owners | Property officer; recording | Statutory recording window | Court | Right-of-way record; title encumbrance | Property and Land Administration; PostGIS |
| universal-service-obligation | Regulator | Council | n/a | Constitutional Court | Obligation record | Utility Agreement Register (proposed) |
| utility-interconnection-agreement | Utility; interconnecting party | Regulator | Statutory | Court | Interconnection record | Utility Agreement Register (proposed) |

---

## Category 19: intellectual-property-toolkit (six documents)

**Primary catalog owner:** Intellectual Property Register DocType (proposed) for patents and trademarks; Business Entity Registry; Court Case Management.

**Anchor:** Constitution, Article 6(17) (intellectual property minimalism).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| copyright-framework | Documentation team | Publication reviewer | n/a | n/a | Published framework | Frappe Wiki |
| ip-dispute-arbitration | Disputing parties | Arbitration body | Per arbitration rules | Court enforcement | Arbitration case record | Arbitration Body Registry; Court Case Management for enforcement |
| ip-licensing-template | Documentation team | Publication reviewer | n/a | n/a | Published templates | Frappe Wiki |
| patent-registration-guide | Applicant | IP examiner | Statutory examination window per Constitution, Article 6(17) | Court appeal | Patent register record | Intellectual Property Register (proposed) |
| trade-secret-protection-agreement | Documentation team | Publication reviewer | n/a | n/a | Published templates | Frappe Wiki; Court Case Management for disputes |
| trademark-registration-guide | Applicant | IP examiner | Statutory window | Court appeal | Trademark register record | Intellectual Property Register (proposed); Business Entity Registry |

---

## Category 20: inter-governmental-agreements (eight documents)

**Primary catalog owner:** Inter-Governmental Agreement Registry DocType (proposed); PostGIS for spatial compacts.

**Anchor:** Constitution, Article 4(4) (legislature); legal hierarchy in `docs/LEGAL-NUMBERING.md`; subsidiarity principle.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| boundary-dispute-resolution | Affected jurisdictions | Councils; court if needed | Statutory negotiation window | Constitutional Court | Boundary record; spatial record | Inter-Governmental Agreement Registry (proposed); PostGIS |
| competitive-governance-protocol | Jurisdictions | Councils | n/a | Constitutional Court | Protocol record | Inter-Governmental Agreement Registry (proposed) |
| fiscal-transfer-framework | National Council | National Council; referendum if required | Annual budget cycle | Constitutional Court | Transfer record | Tax and Revenue; Frappe Insights |
| inter-jurisdictional-tax-sharing | Affected jurisdictions | Councils | Statutory | Court | Sharing record | Tax and Revenue |
| inter-local-cooperation | Local authorities | Local councils | Statutory | Regional court | Cooperation record | Inter-Governmental Agreement Registry (proposed) |
| mutual-aid-agreement | Jurisdictions | Councils | n/a | Court | Agreement record | Inter-Governmental Agreement Registry (proposed) |
| regional-local-service-delivery | Regional and local authorities | Councils | Statutory | Court | Service-delivery record | Inter-Governmental Agreement Registry (proposed) |
| watershed-management-compact | Jurisdictions in watershed | Councils; published | Statutory | Court | Compact record; spatial record | Inter-Governmental Agreement Registry (proposed); PostGIS |

---

## Category 21: international-relations-toolkit (ten documents)

**Primary catalog owner:** Frappe CRM (diplomatic contacts); Frappe Helpdesk (consular); Court Case Management (extradition and mutual legal assistance); Treaty Register DocType (proposed).

**Anchor:** Constitution, Article 5(2) (foreign relations); `en/national/treaties/` treaty implementation guide.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| consular-services-procedures | Citizen abroad | Consular officer | Statutory response | Ombudsman | Service record | Frappe Helpdesk; Frappe CRM |
| diplomatic-immunity-handling | Host government or court | Foreign ministry | Per treaty | International court | Immunity record | Frappe CRM (mission registry); Court Case Management |
| diplomatic-protocol-guide | Foreign ministry | Foreign minister | n/a | n/a | Published guide | Frappe Wiki |
| extradition-request-response | Requesting state or own court | Court; foreign ministry | Per treaty and Ordinary Statute 2002 | Constitutional Court | Extradition record | Court Case Management; Frappe Helpdesk |
| foreign-mission-accreditation | Sending state | Foreign ministry | Statutory | Court | Accreditation record | Frappe CRM (mission registry) |
| international-arbitration-participation | State party | Foreign ministry; legal counsel | Per arbitration rules | n/a | Participation record | Court Case Management; Arbitration Body Registry |
| mutual-legal-assistance-template | Requesting state | Court; foreign ministry | Per treaty and statute | Constitutional Court | Request record | Frappe Helpdesk (restricted); Court Case Management |
| trade-agreement-negotiation-framework | Executive | National Council; referendum where required | Statutory negotiation cycle | Constitutional Court | Negotiation record | Frappe Drive; Decidim (consultation); Treaty Register (proposed) |
| treaty-compliance-reporting | Reporting agency | Foreign ministry | Per treaty | International consequence | Compliance report | Treaty Register (proposed); CKAN publication |
| treaty-ratification-checklist | Executive | National Council; referendum under Constitution, Article 4(9) | Statutory | Constitutional Court | Ratification record | Treaty Register (proposed); Frappe Wiki |

---

## Category 22: labor-workplace-frameworks (six documents)

**Primary catalog owner:** Arbitration Body Registry; Business Entity Registry; Accreditation and Certification module.

**Anchor:** Constitution, Article 6(5) (right to work); Constitution, Article 6(9) (freedom of contract); Constitution, Article 6(10) (occupational licensing); Constitution, Article 6(12) (competing certification).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| collective-bargaining-voluntary | Employer and employees | Parties; recording optional | Per agreement | Arbitration; court | Bargaining unit record (optional) | Business Entity Registry; Arbitration Body Registry |
| contractor-vs-employee-classification | Worker or firm | Tax officer; labor officer | At engagement | Court appeal | Classification record | Contractor-classification decision tool (proposed); Tax and Revenue |
| occupational-licensing-alternative | Documentation team | Publication reviewer | n/a | n/a | Published guide | Frappe Wiki |
| workplace-accommodation-voluntary | Employer and employee | Parties | Per agreement | Arbitration | Accommodation record (optional) | Frappe HR (if government employer) |
| workplace-dispute-arbitration | Employer and employee | Arbitration body | Per arbitration rules | Court enforcement | Arbitration case record | Arbitration Body Registry; Court Case Management for enforcement |
| workplace-safety-voluntary-certification | Certifying body | Accreditation and Certification module | Annual | Loss of certification | Certification record | Accreditation and Certification (priority four) |

---

## Category 23: legislative-resources (three documents)

**Primary catalog owner:** Frappe Drive; Frappe Wiki; ERPNext document versioning; Framework-composition front-end (proposed).

**Anchor:** Constitution, Article 4(4) (legislature); Constitution, Article 11 (amendment); `docs/FRAMEWORK-ARCHITECTURE.md`.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| amendment-procedure | Council member or referendum initiator | National Council; referendum where required | Statutory amendment calendar | Constitutional Court | Amendment record | Frappe Drive; Frappe Wiki |
| budget-drafting | Executive | National Council; referendum | Statutory budget calendar | Constitutional Court | Budget record | Frappe Insights; Tax and Revenue |
| ordinance-templates | Documentation team; council | Publication reviewer | n/a | n/a | Published templates | Framework-composition front-end (proposed); Frappe Wiki |

---

## Category 24: maritime-vessel-toolkit (six documents)

**Primary catalog owner:** Vehicle, Vessel, and Space Registry; Customs and Trade; Environmental Monitoring.

**Anchor:** Ordinary Statute 7005 (transport); Ordinary Statute 6007 (marine); Annex 11.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| flag-state-obligations | Vessel owner | Registry officer | Statutory registration | Court | Vessel record | Vehicle, Vessel, and Space Registry |
| marine-pollution-response | Source or observer | Environmental officer; coast guard | Immediate | Court; international consequence | Response record | Environmental Monitoring |
| maritime-liability-framework | Documentation team | Publication reviewer | n/a | n/a | Published framework | Frappe Wiki; Court Case Management |
| port-operations-standards | Port authority | Customs; published | n/a | Court | Operational record | Customs and Trade |
| salvage-and-wreck | Salvor or authority | Court; registry | Statutory | Court | Salvage record | Salvage-and-wreck DocType (proposed); Vehicle, Vessel, and Space Registry |
| vessel-registration | Vessel owner | Registry officer | Statutory | Court appeal | Vessel record; certificate | Vehicle, Vessel, and Space Registry; Print Designer |

---

## Category 25: natural-resource-use-frameworks (six documents)

**Primary catalog owner:** Environmental Monitoring; PostGIS.

**Anchor:** Constitution, Article 6(7) (regulatory takings affecting natural resources); Annex 11 (environmental framework); Ordinary Statutes 6001 through 6007.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| agricultural-water-rights | Water user | Environmental officer | Statutory permit window | Court appeal | Water Right DocType | Environmental Monitoring; PostGIS |
| fisheries-management | Authority | Environmental officer; council | Statutory quota cycle | Court | Wildlife Quota DocType | Environmental Monitoring |
| forestry-practice-standards | Documentation team; authority | Publication reviewer | n/a | n/a | Published standards | Frappe Wiki; Environmental Monitoring |
| grazing-and-rangeland | Range user | Environmental officer | Statutory | Court | Permit record | Environmental Monitoring; PostGIS |
| mining-extraction-permit | Operator | Environmental officer; revenue officer | Statutory window per Ordinary Statute 6004 (mining) and Ordinary Statute 7014 (extractive revenue) | Court appeal | Permit record; revenue record | Environmental Monitoring; Tax and Revenue; PostGIS |
| right-to-farm-framework | Documentation team | Publication reviewer | n/a | n/a | Published framework | Frappe Wiki; Court Case Management |

---

## Category 26: notarial-authentication-toolkit (five documents)

**Primary catalog owner:** Citizen Registry; Keycloak; Print Designer; Notary Register DocType (proposed).

**Anchor:** Constitution, Article 2(7)(a) (digital signatures); treaty implementation guide for apostille.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| apostille-and-legalization | Applicant | Designated authority | Statutory | Court | Apostille record; certificate | Notary Register (proposed); Print Designer |
| document-authentication | Applicant | Notary | Statutory | Court | Authentication record | Notary Register (proposed) |
| electronic-signature-certification | Applicant | Keycloak-issued credential | Per technical standard | Court | Signature certificate reference | Keycloak; Citizen Registry |
| notarial-acts-procedures | Documentation team | Publication reviewer | n/a | n/a | Published procedures | Frappe Wiki |
| oath-and-affirmation | Affiant | Notary | At act | Court | Notarial act record | Notary Register (proposed) |

---

## Category 27: privacy-data-protection (eight documents)

**Primary catalog owner:** Citizen Registry; ERPNext audit trail; Police Records Management; Data-breach notification workflow (proposed); Privacy-impact-assessment DocType (proposed).

**Anchor:** Constitution, Article 2(7) (digital rights); Constitution, Article 2(8) (future-proofing); Ordinary Statute 3004 (data protection); Ordinary Statute 5001 (sensitive data).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| algorithmic-accountability-reporting | System owner | Audit Office; published | Statutory reporting cadence under Constitution, Article 2(7)(e) | Constitutional Court | Accountability report | Frappe Insights; ERPNext audit trail; CKAN |
| biometric-data-handling | System owner | Data Protection officer | Per Ordinary Statute 3004 | Court; Constitutional Court | Handling record | Citizen Registry; ERPNext audit trail |
| data-breach-notification | Detecting party (Wazuh or human) | Data Protection officer; notifications | Statutory notification window under Ordinary Statute 3004 | Regulator; court | Notification record | Data-breach notification workflow (proposed); Wazuh |
| data-portability-implementation | Citizen | Citizen Registry automated export | Statutory response window under Constitution, Article 2(7)(c) | Ombudsman; court | Export record | Citizen Registry |
| data-subject-access-request | Citizen | Module officer | Statutory response window | Ombudsman; court | Access record; produced data | Citizen Registry; Frappe Helpdesk |
| genetic-data-protection | System owner | Data Protection officer | Per Ordinary Statute 3004 and Constitution, Article 2(8)(b) | Court | Handling record | ERPNext audit trail |
| privacy-impact-assessment | Project owner | Data Protection officer; published | Statutory | Ombudsman | Assessment record | Privacy-impact-assessment DocType (proposed); CKAN publication |
| surveillance-impact-assessment | Agency proposing surveillance | Constitutional Court review | Statutory under Annex 3(1) | Constitutional Court | Assessment record; warrant record | Police Records Management; Frappe Drive (classified) |

---

## Category 28: private-legal-instruments (fourteen documents)

**Primary catalog owner:** Business Entity Registry; Arbitration Body Registry; optional Property and Land Administration recording; Frappe Wiki for template publication.

**Anchor:** Constitution, Article 6(9) (freedom of contract); Constitution, Article 6(5) (right to work); Constitution, Article 6(11) (authorization of economic activity).

These are private instruments. Government's role is optional recording and template publication. No mandatory workflow unless recording is requested.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| bill-of-sale | Seller and buyer | Parties | n/a | Court on dispute | None unless recorded | Business Entity Registry (optional); Frappe Wiki (template) |
| commercial-lease | Landlord and tenant | Parties | n/a | Arbitration; court | None unless recorded | Frappe Wiki (template); Property (optional recording) |
| cooperative-formation | Founders | Business Entity Registry | Statutory formation window | Court | Legal Entity record | Business Entity Registry |
| independent-contractor-agreement | Firm and contractor | Parties | n/a | Arbitration; court | None unless required by statute | Frappe Wiki (template); Tax and Revenue (classification) |
| mutual-aid-pact | Parties | Parties | n/a | Arbitration | None | Frappe Wiki (template) |
| non-disclosure-agreement | Parties | Parties | n/a | Arbitration; court | None unless litigated | Frappe Wiki (template); Court Case Management (disputes) |
| private-arbitration-agreement | Parties | Arbitration body | Per arbitration rules | Court enforcement | Arbitration case record | Arbitration Body Registry |
| private-easement-creation | Property owners | Property officer; recording | Statutory recording window | Court | Easement record; title encumbrance | Property and Land Administration |
| private-road-maintenance-agreement | Property owners | Property officer; recording (optional) | Statutory if recorded | Court | Agreement record (if recorded) | Property and Land Administration |
| property-owners-association-covenant | Property owners | Property officer; recording | Statutory if recorded | Court | Covenant record; title encumbrance | Property and Land Administration; Business Entity Registry (if association formed) |
| residential-lease | Landlord and tenant | Parties | n/a | Arbitration; court | None unless recorded | Frappe Wiki (template) |
| settlement-release-agreement | Parties | Parties; court if litigated | Per settlement | Court if breached | None unless recorded | Court Case Management; Frappe Wiki (template) |
| standard-employment-contract | Employer and employee | Parties | n/a | Arbitration; court | None unless required | Frappe Wiki (template); Frappe HR (if government employer) |
| trust-formation | Settlor | Business Entity Registry | Statutory formation window | Court | Legal Entity record (trust) | Business Entity Registry |

---

## Category 29: property-land-administration (seven documents)

**Primary catalog owner:** Property and Land Administration; PostGIS; Business Entity Registry.

**Anchor:** Constitution, Article 2(3) (property rights); Constitution, Article 6(7) (regulatory takings); Constitution, Article 6(15) (land value fee); Constitution, Article 12(18) (cadastral transition); Ordinary Statute 7004.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| agricultural-land-use-agreement | Landowner and user | Property officer; recording | Statutory if recorded | Court | Agreement record; title encumbrance | Property and Land Administration |
| air-rights-subsurface-rights-registration | Owner | Property officer | Statutory recording window | Court | Title record; spatial record | Property and Land Administration; PostGIS |
| cadastral-survey-standards | Documentation team; surveyor authority | Publication reviewer | n/a | n/a | Published standards | Frappe Wiki; PostGIS |
| condominium-townhouse-formation | Developer | Property officer | Statutory formation window | Court | Title records for each unit | Property and Land Administration |
| encumbrance-priority-rules | Documentation team | Publication reviewer | n/a | n/a | Published rules | Frappe Wiki |
| mineral-rights-separation | Owner | Property officer | Statutory recording window | Court | Title record; encumbrance | Property and Land Administration |
| title-insurance-framework | Documentation team | Publication reviewer | n/a | n/a | Published framework | Frappe Wiki; Business Entity Registry (insurer eligibility) |

---

## Category 30: records-and-standards (five documents)

**Primary catalog owner:** Frappe Wiki; Frappe Drive; ERPNext document versioning; Retention Rule DocType (proposed); Metrology DocType (proposed).

**Anchor:** Constitution, Article 2(16) (transparency and audit); Ordinary Statute 7013 (statistics and census, one hundred year retention); framework data-classification-by-legal-reference model.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| document-classification-guide | Documentation team | Publication reviewer | n/a | n/a | Published guide | Frappe Wiki |
| official-forms-library-index | Documentation team | Publication reviewer | n/a | n/a | Published index | Frappe Wiki; Print Designer |
| plain-language-drafting-guide | Documentation team | Publication reviewer | n/a | n/a | Published guide | Frappe Wiki |
| records-retention-schedule | Records authority | Council; published | n/a (continuous enforcement) | Audit Office | Retention Rule records | Retention Rule DocType (proposed); ERPNext audit trail |
| weights-measures-metrology | Metrology authority | Council; published | Annual verification cycle | Court; criminal referral | Metrology record | Metrology DocType (proposed) |

---

## Category 31: regulatory-compliance (ten documents)

**Primary catalog owner:** Distributed: Customs and Trade; Environmental Monitoring; Tax and Revenue; Property and Land Administration (building permits); Healthcare Savings Administration (pharmaceuticals); Financial Sector Licensing (financial services); future Weapons Registry (priority four); Accreditation and Certification.

**Anchor:** Constitution, Article 6(11) (authorization of economic activity); Ordinary Statute 3004 (data protection); Constitution, Article 5(11) (collective functions floor).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| building-permit-application | Property owner or certified inspector | Property officer; registration | Fourteen-day registration per Annex 10(8)(f)(h) | Court appeal | Building Permit DocType | Property and Land Administration |
| customs-import-export | Importer or exporter | Customs officer | Statutory per Ordinary Statute 4002 | Court appeal | Customs Declaration DocType | Customs and Trade |
| data-protection-compliance | Data controller | Data Protection officer; Audit Office | Statutory under Ordinary Statute 3004 | Court; Administrative Court | Compliance record | ERPNext audit trail; Frappe Helpdesk |
| environmental-compliance | Operator | Environmental officer | Statutory under Annex 11 | Court appeal; criminal referral | Permit record; inspection record | Environmental Monitoring |
| financial-services-compliance | Financial institution | Financial Sector Licensing module | Statutory | Court; license revocation | Compliance record | Financial Sector Licensing (proposed) |
| food-safety-compliance | Food business | Health officer; accreditation | Statutory | Court; recall | Compliance record; certification record | Accreditation and Certification (priority four); Frappe Helpdesk |
| pharmaceutical-registration | Manufacturer or distributor | Health officer | Statutory registration window | Court appeal | Registration record | Healthcare Savings Administration (provider directory); Accreditation and Certification |
| telecommunications-operator-obligations | Operator | Spectrum authority | Statutory | Court appeal | License record | PostGIS (spectrum); Utility Agreement Register (proposed) |
| transportation-operator-obligations | Operator | Transport authority | Statutory | Court appeal | Compliance record | Vehicle, Vessel, and Space Registry |
| weapons-possession-registration | Owner | Police Records officer | Statutory registration | Criminal referral | Weapons registration record | Weapons Registry (priority four) |

---

## Category 32: space-activities-toolkit (six documents)

**Primary catalog owner:** Vehicle, Vessel, and Space Registry; Space liability and resource-claims DocType (proposed); PostGIS for orbital geometry.

**Anchor:** Ordinary Statute 7006 (space activities); Constitution, Article 6(1) (free trade); Constitution, Article 6(11).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| orbital-debris-mitigation | Operator | Registry officer; international coordination | Per Ordinary Statute 7006 | License revocation | Mitigation plan record | Vehicle, Vessel, and Space Registry |
| satellite-spectrum-coordination | Operator | Spectrum authority; international coordination | Statutory | International consequence | Coordination record | PostGIS (spectrum); Utility Agreement Register (proposed) |
| space-launch-licensing | Launch operator | Licensing authority | Statutory window | Court appeal | License record | Vehicle, Vessel, and Space Registry |
| space-liability-framework | Documentation team | Publication reviewer | n/a | n/a | Published framework | Frappe Wiki |
| space-object-registration | Operator | Registry officer | Sixty days (thirty for small satellites) per Ordinary Statute 7006 | Criminal referral; international consequence | Space Object DocType | Vehicle, Vessel, and Space Registry |
| space-resource-rights-claim | Operator | Registry officer; international coordination | Statutory | International arbitration | Claim record | Space liability and resource-claims DocType (proposed); Arbitration Body Registry |

---

## Category 33: staff-procedures (seven documents)

**Primary catalog owner:** Frappe Wiki internal; Frappe Learning; the operational modules each procedure touches.

**Anchor:** Constitution, Article 4(8)(d) (merit civil service) and Article 4(8)(f) through (k) (civil service compensation, career progression, anti-nepotism, performance-based dismissal, recruitment pipeline); Organic Statute 715 (Civil Service Act); Constitution, Article 2(16) (transparency).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| court-clerk | Court administration | Chief Judge | n/a | n/a | Versioned procedure | Frappe Wiki (internal); Court Case Management |
| prison-labor-management | Prison administration | Prison Oversight Commission | Annual audit under Organic Statute 701 (confinement provisions) and Organic Statute 718 (Prison Oversight Commission Act) | Audit Office | Versioned procedure; audit record | Frappe Wiki (internal); Prison Labor Management |
| procurement-officer | Procurement administration | Procurement head | Five business day publication under Ordinary Statute 7001 | Audit Office | Versioned procedure | Frappe Wiki (internal); Procurement and Contracts |
| property-registrar | Property administration | Property registrar head | Statutory recording windows | Court | Versioned procedure | Frappe Wiki (internal); Property and Land Administration |
| surveillance-warrant | Police investigator | Issuing judge; seventy-two hour post-hoc review under Annex 3(1)(4) | Statutory warrant window | Constitutional Court; Intelligence Oversight | Warrant DocType; review record | Police Records Management; Surveillance Warrant Tracking (priority four) |
| tax-assessment | Tax administration | Tax officer | Statutory assessment windows under Ordinary Statute 7002 | Court appeal | Assessment record | Tax and Revenue |
| transparency-publication | Each agency | Publication officer; Audit Office | Statutory publication windows under Constitution, Article 2(16)(e) | Audit Office | Publication record | Frappe Wiki (public); CKAN |

---

## Category 34: transition-toolkit (seven documents)

**Primary catalog owner:** Procurement and Contracts; Property and Land Administration; Frappe HR; Frappe Project (ERPNext feature); Data-migration pipeline (proposed, one-time); Frappe Gameplan; Frappe Builder.

**Anchor:** Constitution, Article 12 (transition); Constitution, Article 12(18) (cadastral transition); Constitution, Article 12(5)(b) (Constitutional Court fast-track).

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| asset-valuation-methodology | Transition authority | Council; Audit Office | Statutory transition window per Article 12 | Constitutional Court | Methodology record; valuation records | Property and Land Administration; Procurement and Contracts |
| data-migration-specification | Transition authority | Council; Data Protection officer | Statutory transition window | Constitutional Court | Migration specification; migration log | Data-migration pipeline (proposed, one-time); ERPNext audit trail |
| legal-code-reception-guide | Transition authority | Council; published | Statutory | Constitutional Court | Published guide | Frappe Wiki |
| personnel-transition-matrix | Transition authority | Civil Service Commission | Statutory | Court | Personnel record updates | Frappe HR |
| privatization-execution-checklist | Transition authority | Council; referendum where required | Statutory privatization timeline under Article 12 | Constitutional Court | Checklist record; transaction records | Procurement and Contracts; Property and Land Administration |
| stakeholder-communication-template | Transition authority | Publication reviewer | n/a | n/a | Published templates | Frappe Builder; Frappe Gameplan |
| transition-timeline-tracker | Transition authority | Council; published | Statutory transition window | Constitutional Court | Timeline record | Frappe Project; Frappe Insights (public dashboard) |

---

## Category 35: voluntary-sector-toolkit (six documents)

**Primary catalog owner:** Business Entity Registry; Donation-disclosure workflow (proposed); Court Case Management for disputes.

**Anchor:** Constitution, Article 6(11) (authorization of economic activity); Constitution, Article 6(1) (free trade); framework floor-but-no-ceiling approach.

| Document | Initiates | Approves | Deadline | Escalation | Record produced | Owning module |
|---|---|---|---|---|---|---|
| charity-registration | Founders | Business Entity Registry | Statutory formation window | Court | Legal Entity record (charity) | Business Entity Registry |
| donation-disclosure-framework | Receiving entity | Donation-disclosure officer; Audit Office review | Annual under Ordinary Statute 7001 (where applicable) | Audit Office | Disclosure record | Donation-disclosure workflow (proposed); CKAN |
| endowment-management | Entity (private) | n/a (private management) | n/a | Court on dispute | None (private) | n/a (out of scope for government software) |
| foundation-formation | Founders | Business Entity Registry | Statutory | Court | Legal Entity record (foundation) | Business Entity Registry |
| mutual-aid-society-formation | Founders | Business Entity Registry | Statutory | Court | Legal Entity record (society) | Business Entity Registry |
| voluntary-association-charter | Founders | Business Entity Registry (optional) | Statutory if formed as entity | Court | Legal Entity record (optional) | Business Entity Registry |

---

## Summary statistics

| Metric | Count |
|---|---|
| Categories inventoried | thirty-five |
| Documents inventoried | two hundred forty-six |
| Catalog modules referenced | twenty custom modules, ten Frappe products, five standalone tools |
| New builds proposed (DocTypes, modules, workflows) | twenty-five, listed in `foss-software-options.md` (Summary of new builds proposed) |
| Documents fully covered by existing catalog | one hundred fifty-eight |
| Documents requiring a proposed new build | eighty-eight |
| Documents with no government software role (private instruments) | twenty of the fourteen in private-legal-instruments, plus endowment-management |

## Cross-references

- `software/README.md`: the existing catalog. Defines every module named in this inventory.
- `foss-software-options.md`: proposes every new build named in this inventory.
- `cross-branch-visibility-system.md`: specifies the dashboard layer that consumes the records produced here.
- `integration-requirements.md`: specifies how the records flow between modules and to the public.
- `requirements-summary.md`: frames the priority order for the next plan.

## What this inventory does not do

- It does not authorize building any module. The next plan sequences the work.
- It does not modify the existing catalog. The catalog stays as written.
- It does not redefine any module's DocType list. Where a new DocType is proposed, it is named as proposed.
- It does not specify the schema, fields, or workflow states of any record. Implementation belongs to the next plan.
- It does not introduce new legal terms or new statutory citations. Every citation resolves against `en/`.
