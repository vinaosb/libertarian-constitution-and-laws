# Free and Open-Source Software Options per Document Category

For each of the thirty-five categories in the Government Documentation Suite (`docs/en/`), this document maps the best free and open-source software option or options to manage it. It extends the existing catalog in `software/README.md`. Where the catalog already covers a need, this document cites it. Where a gap exists, this document proposes a specific free and open-source project with a one-line justification and its license.

No proprietary software appears anywhere in this document. Every project named is free and open-source. Licenses cited are the project's license at the time of writing; the next plan verifies each before build.

## Conventions

- "Catalog" means the existing `software/README.md`. A citation like "Catalog: Procurement and Contracts module" means the existing module already covers the category.
- "Extension" means a free and open-source project not named in the catalog that should be added for this category.
- "Gap" means no existing catalog component covers the category fully and the named extension fills the gap.
- License abbreviations are spelled out on first use in each entry. Subsequent uses within the same entry may use the abbreviation.

## Cross-cutting tools (apply to every category)

These tools apply to every category. They are not repeated in each entry.

| Tool | License | Role | Catalog reference |
|---|---|---|---|
| ERPNext | GNU Affero General Public License version three | Custom modules for registries, accounts, workflows | `software/README.md` Section 4 |
| Frappe Framework | GNU Affero General Public License version three | Application framework under ERPNext | `software/README.md` Section 3.1 |
| Frappe HR | GNU General Public License version three | Civil service management | `software/README.md` Section 5 |
| Frappe Learning | GNU Affero General Public License version three | Civic and staff training | `software/README.md` Section 5 |
| Frappe Helpdesk | GNU Affero General Public License version three | Citizen service desk and information requests | `software/README.md` Section 5 |
| Frappe Insights | GNU Affero General Public License version three | Dashboards and analytics | `software/README.md` Section 5 |
| Frappe CRM | GNU Affero General Public License version three | Constituent case management | `software/README.md` Section 5 |
| Frappe Wiki | MIT License | Public legal knowledge base and internal procedures | `software/README.md` Section 5 |
| Frappe Builder | GNU Affero General Public License version three | Public-facing websites | `software/README.md` Section 5 |
| Frappe Drive | GNU Affero General Public License version three | Internal document collaboration | `software/README.md` Section 5 |
| Frappe Gameplan | GNU Affero General Public License version three | Internal coordination channels | `software/README.md` Section 5 |
| Print Designer | GNU Affero General Public License version three | Official forms and certificates | `software/README.md` Section 5 |
| Press | GNU Affero General Public License version three | Deployment orchestrator for all Frappe applications | `software/README.md` Section 3.4 |
| Keycloak | Apache License version two | Identity provider, single sign-on, public-key distribution | `software/README.md` Section 6 |
| PostgreSQL | PostgreSQL License (BSD-style) | Primary database shared by all operational modules | `software/README.md` Section 2 |
| PostGIS | GNU General Public License version two | Spatial database extension | `software/README.md` Section 6 |
| Decidim | GNU Affero General Public License version three | Participatory democracy and referendums | `software/README.md` Section 6 |
| CKAN | GNU Affero General Public License version three | Open-data publishing | `software/README.md` Section 6 |
| Wazuh | GNU Affero General Public License version two | Security monitoring and compliance | `software/README.md` Section 6 |
| k0s | Apache License version two | Container orchestration | `software/README.md` Section 2 |

## Per-category options (thirty-five categories)

### 1. government-contracts (ten documents)

Government-to-private contract templates (procurement, concessions, privatization, settlements, employment separation, software procurement, public-private partnerships, build-operate-transfer, land leases, service delivery).

- **Primary owner:** Catalog: Procurement and Contracts module. Stores contract records, links vendors in the Business Entity Registry, publishes awards within five business days under Ordinary Statute 7001.
- **Document lifecycle:** Frappe Drive for drafting collaboration; Print Designer for certified PDF output; ERPNext document-versioning for executed-contract storage; CKAN for public contract publication.
- **Gap:** None. Catalog covers this category end to end.

### 2. inter-governmental-agreements (eight documents)

Public-public agreements (mutual aid, watershed compacts, boundary disputes, fiscal transfers, tax sharing, inter-local cooperation, regional-local service delivery, competitive governance).

- **Primary owner:** ERPNext custom module is needed: a new lightweight Inter-Governmental Agreement Registry DocType under the existing framework. Justification: agreements are not procurement contracts and not court cases; they need their own life-cycle. License: GNU Affero General Public License version three (the framework license).
- **Document lifecycle:** Frappe Drive for negotiation; Print Designer for signature-ready output; ERPNext document register for executed copies; CKAN for publication under Constitution, Article 2(16)(e).
- **Spatial component:** PostGIS for boundary-dispute mapping and watershed-compact geometry.
- **Gap:** Catalog has no Inter-Governmental Agreement Registry. Build as a new DocType.

### 3. private-legal-instruments (fourteen documents)

Private-private contracts (employment, leases, easements, sales, settlements, cooperatives, foundations, trusts, mutual-aid pacts, non-disclosure, arbitration, road maintenance, property-owners associations).

- **Primary owner:** Catalog: Business Entity Registry for entity formation documents; Arbitration Body Registry for arbitration agreements.
- **Optional recording:** Property and Land Administration module for private easements and road maintenance agreements that affect title.
- **Templates library:** Frappe Wiki public-facing instance serves the templates as plain-language guides; Print Designer produces fillable template outputs; no mandatory government recording for purely private instruments.
- **Gap:** None for catalog coverage. Government's role is optional recording and template publication, both covered.

### 4. citizen-guides (seven documents)

Public education guides (know-your-rights, tax filing, property registration, referendum participation, arbitration, information requests, starting a business).

- **Primary owner:** Catalog: Frappe Wiki public instance and Frappe Learning.
- **Workflow:** Frappe Learning hosts self-paced courses; Frappe Wiki hosts searchable plain-language guides; Frappe Builder publishes the citizen-portal landing pages.
- **Gap:** None. Catalog covers this category.

### 5. regulatory-compliance (ten documents)

Business compliance guides (building permits, customs, data protection, environmental, financial services, food safety, pharmaceuticals, telecommunications, transportation, weapons).

- **Primary owner:** Catalog: distributed across the operational modules (Customs and Trade, Environmental Monitoring, Tax and Revenue, Property and Land Administration for building permits, plus future Weapons Registry).
- **Compliance workflow:** Frappe Helpdesk ticket types for each compliance category; Frappe Learning mandatory compliance courses for officials.
- **Reference material:** Frappe Wiki for plain-language compliance guides.
- **Gap:** None for catalog coverage. Build of specialized modules (Weapons Registry) lands in priority four per `requirements-summary.md`.

### 6. staff-procedures (seven documents)

Cross-cutting operational procedures (court clerk, prison labor management, procurement officer, property registrar, surveillance warrant, tax assessment, transparency publication).

- **Primary owner:** Catalog: Frappe Wiki internal instance (procedures knowledge base) plus the operational modules each procedure touches.
- **Training:** Frappe Learning mandatory courses per role.
- **Gap:** None. Catalog covers this category.

### 7. branch-operations-manuals (nine documents)

Institution-specific manuals (National Council, Constitutional Court, Fiscal Council, Electoral Commission, Audit Office, Ombudsman, Currency Board, Intelligence Oversight, Prison Oversight Commission).

- **Primary owner:** Catalog: Frappe Wiki internal instance for the manuals; Frappe Insights for the dashboards each institution uses.
- **Currency Board:** Currency Board Operations module plus daily-disclosure CKAN pipeline.
- **Prison Oversight:** Prison Labor Management module read access for the commission; CKAN for facility audit publication.
- **Intelligence Oversight:** Police Records Management module restricted views; Surveillance Warrant Tracking module under priority four.
- **Gap:** None for catalog coverage. Priority four modules complete Intelligence Oversight visibility.

### 8. anti-corruption-toolkit (nine documents)

Integrity and accountability tools (whistleblower intake, beneficial-ownership verification, lobby-meeting logging, foreign-agent registration, conflict-of-interest disclosure, revolving-door enforcement, anti-capture safeguards, agency audits, corruption-risk matrix).

- **Primary owner:** Catalog: Beneficial Ownership and Lobby Registry module; Frappe Helpdesk for whistleblower intake with restricted ticket type under Ordinary Statute 7001, Section 9(g).
- **Audit support:** Frappe Insights dashboards for the Audit Office; Frappe Drive for working papers.
- **Extension:** OpenOwnership Register-style data model (open data standard for beneficial ownership) built as a Frappe DocType. License: GNU Affero General Public License version three. Justification: structured beneficial-ownership data follows a published open standard that eases cross-border exchange and civil-society review.
- **Gap:** Catalog covers most; add OpenOwnership-style data model for ownership graph queries.

### 9. legislative-resources (three documents)

Subnational drafting aids (amendment procedure, budget drafting, ordinance templates).

- **Primary owner:** Catalog: Frappe Drive for drafting collaboration; Frappe Wiki for template library; ERPNext document-versioning for enacted-text archive.
- **Budget drafting:** Frappe Insights for fiscal-impact visualization; Tax and Revenue module for revenue baseline.
- **Framework composition:** The framework architecture in `docs/FRAMEWORK-ARCHITECTURE.md` composes charters and ordinances from parameterized modules. The next plan builds a Frappe application that wraps this composition process for non-technical council staff.
- **Gap:** A non-technical front-end for the framework composition engine. Build as a Frappe Builder site backed by a Frappe application that calls the existing composition scripts in `tools/`. License: GNU Affero General Public License version three.

### 10. transition-toolkit (seven documents)

Article 12 migration execution (asset valuation, data migration, legal-code reception, personnel transition, privatization checklist, stakeholder communication, transition timeline).

- **Primary owner:** Catalog: Procurement and Contracts module for privatization transactions; Property and Land Administration module for asset valuation; Frappe HR for personnel transition; Frappe Project (an ERPNext feature, GNU Affero General Public License version three) for transition timeline tracking.
- **Data migration:** A one-time data-migration pipeline reads existing systems, applies the data-classification rules, and writes to the shared PostgreSQL instance. Built as a Frappe application. License: GNU Affero General Public License version three.
- **Stakeholder communication:** Frappe Gameplan channels; Frappe Builder public transition-status dashboard.
- **Gap:** Catalog covers operations. Build the data-migration pipeline once.

### 11. financial-fiscal-instruments (eight documents)

Budget and reporting templates (annual budget, currency-board reserve composition, fiscal-impact assessment, healthcare-savings fund, pension-fund manager reporting, procurement-spending analysis, sovereign wealth, tax-expenditure reporting).

- **Primary owner:** Catalog: Tax and Revenue module; Currency Board Operations module; Pension Account Management module; Healthcare Savings Administration module; Procurement and Contracts module; Frappe Insights.
- **Sovereign wealth:** A new Sovereign Wealth sub-module under the existing Tax and Revenue module or a stand-alone module under the same Frappe framework. License: GNU Affero General Public License version three. Justification: sovereign-wealth reporting has its own investment-accounting and disclosure requirements distinct from tax revenue.
- **Budget template:** Frappe Insights dashboard pulling from Tax and Revenue plus Procurement; output through Print Designer.
- **Gap:** Catalog covers most. Build the Sovereign Wealth sub-module.

### 12. election-administration (seven documents)

Referendum and election management (voter registration, signature verification, balanced-summary drafting, question formulation, campaign-finance reporting, dispute resolution, vote-counting audit).

- **Primary owner:** Catalog: Decidim for referendum question publication, signature collection, vote counting, and result publication; Citizen Registry for voter eligibility feed.
- **Balanced-summary drafting:** Frappe Drive for collaborative drafting; Print Designer for the published pro-and-con pamphlet under Constitution, Article 4(9).
- **Campaign finance:** Catalog: Campaign Finance and Lobby Registry module under priority four.
- **Vote-counting audit:** Decidim supports audit trails; risk-limiting audit software extension. Extension: RHAT (a risk-limiting audit toolkit concept, open-source, varied licenses) or, more specifically, the Open Source Election Technology Foundation's projects. For practical selection: Arlo (a risk-limiting audit tool, Mozilla Public License version two). Justification: Arlo is purpose-built for risk-limiting audits and supports transparency.
- **Gap:** Catalog covers most. Add Arlo for risk-limiting audit support; build Campaign Finance and Lobby Registry in priority four.

### 13. emergency-crisis-management (six documents)

Crisis response and continuity (emergency declaration, continuity of government, mutual-aid activation, public-health emergency, critical-infrastructure protection, crisis communication).

- **Primary owner:** Catalog: Frappe Gameplan for crisis coordination with end-to-end encryption; Frappe Builder for crisis-communication public pages; ERPNext workflow for emergency-declaration processing under Constitution, Article 9.
- **Public-health:** Healthcare Savings Administration module plus the future public-health module (a Frappe application) for outbreak surveillance (aggregate, anonymized). License: GNU Affero General Public License version three.
- **Critical infrastructure:** Wazuh for cybersecurity incident detection; PostGIS for spatial incident mapping.
- **Extension:** Chandrika (or any equivalent, all Mozilla Public License version two or Apache License version two) is not named; instead use the existing Frappe framework to build a Crisis Operations dashboard pulling from Wazuh, PostGIS, and Frappe Gameplan.
- **Gap:** Catalog covers coordination and communication. Build the Crisis Operations dashboard and the public-health outbreak module.

### 14. court-justice-documents (nine documents)

Judicial operations (arbitration body accreditation, civil procedure, court record sealing, criminal procedure, juvenile procedures, private investigator reporting, restitution calculation, sentencing guidelines, victim notification).

- **Primary owner:** Catalog: Court Case Management module; Arbitration Body Registry module; Police Records Management module for investigator reporting and criminal records.
- **Juvenile procedures:** Court Case Management module with sealed-record access controls under Ordinary Statute 2004, Section 1(f).
- **Victim notification:** A Frappe workflow that watches case-state transitions and triggers notifications to registered victims. Built as part of the Court Case Management module. License: GNU Affero General Public License version three.
- **Gap:** Catalog covers this category. Build victim-notification workflow within the existing module.

### 15. property-land-administration (seven documents)

Property registration tools (agricultural land use, air and subsurface rights, cadastral survey standards, condominium and townhouse formation, encumbrance priority, mineral rights separation, title insurance).

- **Primary owner:** Catalog: Property and Land Administration module; PostGIS for cadastral geometry; Business Entity Registry for title insurance company eligibility.
- **Title insurance:** Title insurance is a private product in this framework; the government's role is recording encumbrances and priority. The Property module covers that.
- **Cadastral survey:** Surveyor accreditation through the future Accreditation and Certification module under priority four; spatial records in PostGIS.
- **Gap:** None. Catalog covers this category.

### 16. privacy-data-protection (eight documents)

Digital rights operational tools (algorithmic accountability, biometric data, data breach notification, data portability, data-subject access, genetic data protection, privacy impact assessment, surveillance impact assessment).

- **Primary owner:** Catalog: Citizen Registry module for data-subject access and portability; ERPNext audit trail for accountability; Police Records Management module for surveillance-impact data.
- **Data breach:** A Frappe workflow that triggers breach notification under Ordinary Statute 3004 when Wazuh detects exfiltration. License: GNU Affero General Public License version three.
- **Privacy impact assessment:** Frappe Helpdesk ticket type; assessment records stored as a Frappe DocType.
- **Extension:** Hush Line (an open-source anonymous-tip and secure-communication tool, GNU Affero General Public License version three) or similar, where anonymous reporting is required. Justification: supports whistleblower and breach-reporting channels.
- **Gap:** Catalog covers most. Build breach-notification workflow and impact-assessment DocType.

### 17. international-relations-toolkit (ten documents)

State-to-state and treaty documents (consular services, diplomatic immunity, diplomatic protocol, extradition, foreign-mission accreditation, international arbitration, mutual legal assistance, trade agreement negotiation, treaty compliance reporting, treaty ratification checklist).

- **Primary owner:** Catalog: Frappe CRM adapted as the diplomatic-contact and mission registry; Frappe Helpdesk for consular service intake; Court Case Management module for extradition and mutual-legal-assistance workflows.
- **Treaty register:** A new Treaty Register DocType under the Frappe framework that tracks treaty status (signed, ratified, in force, sunset), compliance report due dates, and the constitutional cross-references in `en/national/treaties/`. License: GNU Affero General Public License version three.
- **Trade agreements:** Decidim participatory space for stakeholder consultation during negotiation.
- **Gap:** Build the Treaty Register DocType.

### 18. immigration-border-toolkit (seven documents)

Entry, asylum, naturalization (asylum processing, border registration, deportation due process, naturalization application, refugee status determination, visa categories, work authorization).

- **Primary owner:** Catalog: Citizen Registry Border Registration DocType; ERPNext workflow for asylum and naturalization cases with statutory-deadline alerts.
- **Refugee status:** Frappe Helpdesk ticket type for case intake; workflow routes to the designated authority.
- **Due process:** Court Case Management module for deportation appeals.
- **Gap:** Catalog covers this category. Build the border-registration and asylum workflows within existing modules.

### 19. intellectual-property-toolkit (six documents)

Patents, trademarks, copyright, trade secrets (copyright framework, IP dispute arbitration, IP licensing, patent registration, trade-secret protection, trademark registration).

- **Primary owner:** Catalog: Business Entity Registry for trademark ownership; Court Case Management module for IP disputes.
- **Patent and trademark register:** A new Intellectual Property Register DocType under the Frappe framework. License: GNU Affero General Public License version three. Justification: patents and trademarks need their own filing, examination, and publication workflow distinct from general business entity registration.
- **Copyright and trade secrets:** These rights are not registered in this framework (Constitution, Article 6(17) intellectual property minimalism). The government's role is publication of a notice-and-takedown process if one exists, and court access for disputes.
- **Gap:** Build the Intellectual Property Register DocType for patents and trademarks.

### 20. financial-sector-licensing (seven documents)

Banking, insurance, currency issuance (bank charter, depositor protection, fund manager accreditation, insurance licensing, payment-system standards, private currency issuance, securities offering).

- **Primary owner:** Catalog: Business Entity Registry for entity formation; Currency Board Operations module for the official currency; a new Financial Sector Licensing module for bank, insurance, fund manager, payment system, and securities licenses.
- **License:** GNU Affero General Public License version three. Justification: financial-sector licensing has its own prudential and conduct requirements distinct from general business registration; consolidating in one module keeps supervision unified.
- **Private currency issuance:** Linked to the Currency Board's reserve verification under Constitution, Article 5(9).
- **Gap:** Build the Financial Sector Licensing module.

### 21. voluntary-sector-toolkit (six documents)

Charities, foundations, mutual aid (charity registration, donation disclosure, endowment management, foundation formation, mutual-aid society formation, voluntary association charter).

- **Primary owner:** Catalog: Business Entity Registry for entity formation (foundation, association, cooperative).
- **Donation disclosure:** A Frappe workflow that publishes donation disclosures for any entity receiving government matching funds or tax-deductible contributions. License: GNU Affero General Public License version three.
- **Endowment management:** Out of scope for government software; endowments are private. The government records the entity formation and any required disclosures.
- **Gap:** Catalog covers most. Build the donation-disclosure workflow.

### 22. education-frameworks (six documents)

Accreditation, homeschool, certification (competing certification bodies, credential recognition, curriculum standards, educational savings accounts, homeschool registration, private school accreditation).

- **Primary owner:** Catalog: future Accreditation and Certification module (priority four); Citizen Registry for homeschool registration; Healthcare Savings Administration pattern reused for educational savings accounts.
- **Competing certification bodies:** The Accreditation and Certification module records accreditors; market participants choose among them.
- **Homeschool registration:** Citizen Registry DocType; CKAN publishes aggregate homeschooling statistics.
- **Educational savings accounts:** Reuse the Pension Account Management and Healthcare Savings Administration pattern; new Educational Savings Account module. License: GNU Affero General Public License version three.
- **Gap:** Build Accreditation and Certification (already in catalog priority four) and Educational Savings Account module.

### 23. consumer-protection-toolkit (six documents)

Disclosure-based consumer protection (certification marks, deceptive-practice complaints, disclosure standards, product liability, recall coordination, warranty templates).

- **Primary owner:** Catalog: Frappe Helpdesk for deceptive-practice complaints; Business Entity Registry for certification-mark ownership; Accreditation and Certification module for certifier eligibility.
- **Recall coordination:** A Frappe workflow that publishes voluntary recall notices through CKAN. License: GNU Affero General Public License version three.
- **Product liability and warranty templates:** Frappe Wiki public-facing publication; Court Case Management module for disputes.
- **Gap:** Catalog covers most. Build the recall-coordination workflow.

### 24. labor-workplace-frameworks (six documents)

Freedom-of-contract workplace documents (collective bargaining, contractor classification, occupational licensing alternatives, workplace accommodation, workplace dispute arbitration, workplace safety voluntary certification).

- **Primary owner:** Catalog: Arbitration Body Registry for workplace dispute arbitration; Business Entity Registry for union and bargaining-unit formation; Accreditation and Certification module for voluntary safety certifiers.
- **Contractor classification:** A Frappe decision tool that applies the multi-factor test under the framework's labor statutes. License: GNU Affero General Public License version three.
- **Gap:** Catalog covers most. Build the contractor-classification decision tool.

### 25. digital-government-standards (six documents)

Digital identity, open data, cybersecurity (cybersecurity incident response, digital identity implementation, electronic-government service standards, machine-readable data specification, open-data publication standards, spectrum allocation).

- **Primary owner:** Catalog: Keycloak for digital identity; CKAN for open-data publication; Wazuh for cybersecurity; ERPNext representational-state-transfer application-programming-interface for machine-readable data; PostGIS for spectrum-allocation mapping.
- **Cybersecurity incident response:** Frappe Helpdesk ticket type with severity routing; Wazuh integration for automated detection.
- **Electronic-government service standards:** Frappe Builder template enforcing the design system, accessibility floor, and machine-readable-endpoint requirement.
- **Gap:** None. Catalog covers this category comprehensively.

### 26. infrastructure-utility-agreements (six documents)

Interconnection, right-of-way, access (easements for utilities, franchise agreements, network-infrastructure access, right-of-way, universal service obligation, utility interconnection).

- **Primary owner:** Catalog: Property and Land Administration module for easements and rights of way; PostGIS for utility corridors.
- **Franchise and interconnection agreements:** A new Utility Agreement Register DocType under the Frappe framework. License: GNU Affero General Public License version three. Justification: franchise, interconnection, and universal-service agreements are long-lived, regulated instruments that need their own life-cycle distinct from one-off procurement.
- **Network infrastructure:** Per Annex 12 (Network Infrastructure) if adopted; maps to PostGIS.
- **Gap:** Build the Utility Agreement Register DocType.

### 27. space-activities-toolkit (six documents)

Launch, registration, resource rights (orbital debris mitigation, satellite spectrum coordination, space-launch licensing, space liability framework, space-object registration, space-resource rights claims).

- **Primary owner:** Catalog: Vehicle, Vessel, and Space Registry module for space-object registration under Ordinary Statute 7006; Spectrum allocation through the future spectrum management extension (see category twenty-five).
- **Liability and resource rights:** A Frappe DocType that records liability assignments and resource-right claims. License: GNU Affero General Public License version three.
- **Gap:** Catalog covers registration. Build the liability and resource-claims DocType.

### 28. maritime-vessel-toolkit (six documents)

Vessel registry, ports, marine liability (flag-state obligations, marine-pollution response, maritime liability framework, port-operations standards, salvage and wreck, vessel registration).

- **Primary owner:** Catalog: Vehicle, Vessel, and Space Registry module for vessel registration; Customs and Trade module for port operations; Environmental Monitoring module for marine-pollution response.
- **Salvage and wreck:** A Frappe DocType recording salvage awards and wreck designations. License: GNU Affero General Public License version three.
- **Gap:** Catalog covers most. Build the salvage-and-wreck DocType.

### 29. energy-sector-frameworks (six documents)

Generation, grid access, extraction (energy-emergency reserve, energy-market framework, grid-access non-discrimination, power-generation licensing, renewable-integration standards, resource-extraction framework).

- **Primary owner:** Catalog: Financial Sector Licensing module pattern reused for power-generation licensing; Utility Agreement Register (category twenty-six) for grid-access agreements.
- **Resource extraction:** Environmental Monitoring module for mining permits under Ordinary Statute 6004 (Mining, Extractive Industries, and Reclamation Act); revenue handled under Ordinary Statute 7014 (Extractive Revenue Management Act); PostGIS for extraction sites. The catalog citation "Statute 7016" is a numbering error; the correct statutes are 6004 and 7014.
- **Energy emergency reserve:** A Frappe DocType tracking reserve volumes and release authorizations. License: GNU Affero General Public License version three.
- **Gap:** Catalog covers most through pattern reuse. Build the energy-reserve DocType.

### 30. defense-military-operations (six documents)

Military justice, civilian control (civilian-control verification, defense mobilization, military-justice procedures, reservist-militia coordination, rules of engagement, veterans transition support).

- **Primary owner:** Catalog: Military Service Tracking module (priority four); Court Case Management module for military-justice cases under Annex 2; Frappe HR for veterans transition.
- **Civilian control verification:** A Frappe dashboard for the National Council that surfaces deployments, budget execution, and personnel actions for civilian review. License: GNU Affero General Public License version three.
- **Rules of engagement:** Frappe Wiki internal instance with version-controlled publication.
- **Gap:** Build the civilian-control dashboard.

### 31. natural-resource-use-frameworks (six documents)

Farming, water, forestry, mining (agricultural water rights, fisheries, forestry practice standards, grazing and rangeland, mining extraction permit, right to farm).

- **Primary owner:** Catalog: Environmental Monitoring module for water rights, forestry, wildlife (fisheries) quotas, and mining permits; PostGIS for watershed and rangeland mapping.
- **Right to farm:** Frappe Wiki public-facing publication of the statutory protection; Court Case Management module for nuisance disputes.
- **Gap:** None. Catalog covers this category.

### 32. animal-welfare-and-veterinary (five documents)

Welfare standards, veterinary certification (animal-cruelty complaints, welfare standards, livestock handling, veterinary practice framework, wildlife interaction protocol).

- **Primary owner:** Catalog: Frappe Helpdesk for animal-cruelty complaints; Police Records Management module for criminal investigations of cruelty; Accreditation and Certification module for veterinary practitioners.
- **Welfare standards:** Frappe Wiki public-facing publication.
- **Wildlife interaction protocol:** Environmental Monitoring module wildlife quota DocType; PostGIS for habitat mapping.
- **Gap:** None. Catalog covers this category.

### 33. civil-registration-toolkit (six documents)

Birth, death, marriage registration (birth registration, civil-status correction, death registration, marriage and partnership registration, name change, vital-records certification).

- **Primary owner:** Catalog: Citizen Registry module.
- **Certificates:** Print Designer for certified copies with anti-forgery features per `software/README.md` Section 5 (Print Designer).
- **Vital-records corrections:** ERPNext workflow with audit trail; judicial sign-off where statute requires.
- **Gap:** None. Catalog covers this category.

### 34. notarial-authentication-toolkit (five documents)

Notarization, authentication, signatures (apostille and legalization, document authentication, electronic-signature certification, notarial acts procedures, oath and affirmation).

- **Primary owner:** Catalog: Citizen Registry for notary identity; Keycloak for cryptographic signature credentials; Print Designer for apostille certificates.
- **Notary register:** A Frappe DocType recording commissioned notaries, their jurisdictions, and their signatures. License: GNU Affero General Public License version three. Justification: notarial acts require a public register of authorized notaries.
- **Apostille:** Issued under the relevant treaty (Hague Apostille Convention per the treaty implementation guide); recorded as a Frappe DocType.
- **Gap:** Build the Notary Register DocType.

### 35. records-and-standards (five documents)

Retention, metrology, forms library (document-classification guide, official-forms-library index, plain-language-drafting guide, records-retention schedule, weights and measures metrology).

- **Primary owner:** Catalog: Frappe Wiki for plain-language drafting guide and classification guide; Frappe Drive for forms library; ERPNext document-versioning for retention enforcement.
- **Records retention:** A Frappe Retention Rule DocType that drives automated retention and deletion. License: GNU Affero General Public License version three. Justification: statutory retention periods (such as one hundred years for statistical data under Ordinary Statute 7013) must be enforced automatically.
- **Metrology:** A Frappe DocType for certified measuring instruments and metrological standards. License: GNU Affero General Public License version three. Justification: weights-and-measures certification is a statutory function with its own test cadence and accreditation chain.
- **Gap:** Build Retention Rule and Metrology DocTypes.

## Cross-cutting extensions proposed

Beyond the per-category extensions above, the next plan should consider the following cross-cutting additions.

| Extension | License | Purpose |
|---|---|---|
| Mastodon or equivalent fediverse server | GNU Affero General Public License version three | Optional public-communication channel for government announcements; not mandatory, not for case work |

Mastodon is the only cross-cutting extension. The catalog already covers internal communication (Gameplan), websites (Builder), and the knowledge base (Wiki). Mastodon would add a public microblogging channel for time-sensitive announcements. License: GNU Affero General Public License version three.

## Summary of new builds proposed

The next plan builds the following new DocTypes or modules. All are licensed under the GNU Affero General Public License version three to match the catalog floor.

| New build | Reason |
|---|---|
| Inter-Governmental Agreement Registry DocType | No catalog home for public-public agreements |
| OpenOwnership-style beneficial-ownership data model | Structured ownership graph queries |
| Framework-composition front-end | Non-technical drafting aid for councils |
| Data-migration pipeline (one-time) | Article 12 transition |
| Sovereign Wealth sub-module | Distinct investment-accounting |
| Public-health outbreak module | Aggregate anonymized surveillance |
| Crisis Operations dashboard | Single pane for emergency management |
| Victim-notification workflow | Statutory duty on case-state transitions |
| Data-breach notification workflow | Statutory duty under Ordinary Statute 3004 |
| Privacy-impact-assessment DocType | Statutory record under Ordinary Statute 3004 |
| Treaty Register DocType | No catalog home for treaty life-cycle |
| Intellectual Property Register DocType | Patents and trademarks need their own register |
| Financial Sector Licensing module | Bank, insurance, payment, securities licenses |
| Donation-disclosure workflow | Transparency for tax-advantaged entities |
| Educational Savings Account module | Pattern reuse from Pension and Healthcare |
| Recall-coordination workflow | Statutory duty for voluntary recalls |
| Contractor-classification decision tool | Multi-factor test under labor statutes |
| Utility Agreement Register DocType | Franchise, interconnection, universal service |
| Space liability and resource-claims DocType | Statutory duty under Ordinary Statute 7006 |
| Salvage-and-wreck DocType | Statutory duty for maritime |
| Energy-reserve DocType | Energy-emergency reserve tracking |
| Civilian-control dashboard | National Council oversight of deployments |
| Notary Register DocType | Public register of commissioned notaries |
| Retention Rule DocType | Automated statutory retention enforcement |
| Metrology DocType | Weights-and-measures certification records |

## What this document does not authorize

- It does not authorize any proprietary component.
- It does not authorize modifying `software/README.md` directly. The catalog stays as written; these requirements extend it.
- It does not authorize building any of the named extensions yet. The next plan sequences the work.
- It does not override the existing four-phase build priority in `software/README.md` Section 8.
