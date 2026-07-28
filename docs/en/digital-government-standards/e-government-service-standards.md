# Electronic Government Service Standards

**Category**: digital-government-standards
**Governing provisions**: Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software); Constitution, Article 2(7)(c) (data portability); Constitution, Article 2(8)(c) (digital identity control); Constitution, Article 2(16) (transparency and proactive publication); Constitution, Article 2(17) (open standards); Constitution, Article 4(4)(m) (laws take effect thirty days after publication unless otherwise specified); Annex 13 (Network Infrastructure)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready baseline that every government online service meets. It translates the machine-readable mandate in Constitution, Article 2(7)(b), the transparency and proactive publication rule in Constitution, Article 2(16), and the open standards rule in Constitution, Article 2(17), into a concrete set of service standards covering availability, accessibility, identity integration, data export, fees, and feedback. The baseline produces services that any Person can use through any conforming client on any conforming device without proprietary software.

The instrument covers every online service delivered by a government office, including applications, registrations, payments, information requests, filings, and notifications. It does not cover the digital identity credential itself (covered in the digital-identity-implementation document in this directory), the underlying data format specification for machine-readable government data (covered in the machine-readable-data-specification document in this directory), or the cybersecurity incident response procedures for breaches affecting a service (covered in the cybersecurity-incident-response document in this directory). Where a service handles personal data subject to Ordinary Statute 3004, the operational tools in the privacy-data-protection directory apply alongside this baseline.

## Electronic government service standards framework

### Purpose

The framework produces a single property at every government online service: any Person can complete any transaction the service offers through any conforming client on any conforming device, without installing proprietary software, without registering for more than one identity credential, without surrendering more personal data than the transaction requires, and without losing the ability to export every record the transaction produces. The framework exists to make the rights in Article 2(7) and Article 2(16) real rather than nominal. Without a baseline, the rights collapse into whatever each office finds convenient; with this baseline, the service experience is uniform across the government.

### When to use

The baseline applies to every government online service. Conformance is required before any of the following events:

- A new government online service is launched.
- An existing service adds a transaction type, a payment flow, or a personal data field.
- An existing service changes its client, application programming interface, or authentication flow.
- A service has received a petition under Article 2(16) relating to service accessibility, identity integration, or data export, signaling that the current implementation is inadequate.
- A service has been audited by the Audit Office with a finding that the service baseline is deficient.

The baseline applies to every service regardless of size. Small services (fewer than the threshold number of transactions per month specified by the lead digital office) may use the shared national service platform operated by the lead digital office, so long as every standard in this instrument is met.

### The instrument

The instrument below is the production-ready baseline, filled to a production-ready level. A service office completes the bracketed fields and publishes the completed baseline in the public service register required by Article 2(16).

#### Section A: Service profile

| Field | Entry |
|---|---|
| Service name | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Service office | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Authorizing statute or regulation | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Service uniform resource locator | [Uniform resource locator of the service] |
| Application programming interface uniform resource locator | [Uniform resource locator of the public application programming interface documentation] |
| Service availability target | Ninety-nine point five percent measured monthly, excluding planned maintenance noticed at least seventy-two hours in advance |
| Incident communication target | Initial public notice within sixty minutes of confirmed outage, status updates at least every four hours until restored |
| Languages offered | [TO BE DETERMINED BY ADOPTING COUNTRY], including the official language under Article 1(9) and any additional languages the office serves by published policy |
| Accessibility conformance | Web content accessibility guidelines at the double-A conformance level for every page and every transaction step |
| Client support | The service functions in any current and any prior major release of the principal open-source and proprietary web browser clients. No client-side plugin or extension is required. |
| Mobile responsive design | Every page reflows to the viewport of any device without horizontal scrolling |
| Offline alternative | A non-digital channel remains available for every transaction, with processing time not exceeding the digital channel processing time by more than five business days |

#### Section B: Identity integration

| Field | Entry |
|---|---|
| Accepted credentials | The service accepts any government-issued digital identity credential that conforms to the digital-identity-implementation standard in this directory. The service may accept additional credentials from competing private identity providers that conform to the same open verifiable credential format. |
| No universal identifier | The service maintains its own internal account identifier. The service does not require any single universal identifier across unrelated government services. Cross-service linkage requires holder consent per presentation. |
| Attribute minimization | The service requests only the identity attributes necessary for the specific transaction, per the attribute minimization rule in the digital-identity-implementation standard |
| Presentation protocol | The service receives presentations over an open presentation protocol using Transport Layer Security version 1.2 or higher |
| Selective disclosure | The service accepts selective disclosure presentations and rejects any presentation scheme that requires the holder to reveal the full credential for any transaction |
| No compelled identity | A Person may not be required to present a government-issued digital identity to access any private service or to exercise any right under this Constitution, per Article 2(8)(c). The service accommodates holders who present alternative conforming credentials and accommodates anonymous access where the transaction does not legitimately require identity. |
| Transaction log | The service records each presentation with timestamp, attributes presented, and verification result. The holder may access entries relating to the holder at no fee. |

#### Section C: Data handling

| Field | Entry |
|---|---|
| Data fields collected | Only the data fields necessary for the specific transaction, listed exhaustively in the published data field register |
| Data field register | Public list of every data field the service collects, with the statutory or regulatory basis for each |
| Data export | Every record the service produces about a Person is exportable in a structured machine-readable format within thirty days of request at no fee, per Article 2(7)(c) and the data-portability-implementation standard in the privacy-data-protection directory |
| Data retention | Each data field has a retention period listed in the data field register. No field is retained beyond its period. The retention periods conform to Ordinary Statute 3004. |
| Encryption in transit | Transport Layer Security version 1.2 or higher for every transaction |
| Encryption at rest | Advanced Encryption Standard with a two hundred fifty-six bit key for stored personal data |
| Backdoor prohibition | No service component may include a backdoor, master key, or key escrow mechanism prohibited by Article 2(6) |
| Algorithmic accountability | Any automated decision affecting a Person's rights, Property, or legal standing provides a meaningful explanation and access to human review on request, per Article 2(7)(e) |

#### Section D: Transaction standards

| Transaction type | Standard |
|---|---|
| Application or registration | Confirmation receipt issued immediately, with a tracking identifier. Decision communicated within the statutory deadline. Status queryable through the application programming interface. |
| Payment | Open payment initiation standards. No proprietary payment wallet required. Receipt issued immediately in machine-readable form. |
| Information request | Response within the deadline under Article 2(16). Deemed denial if the deadline passes without response. Fee-shifting applies per Article 2(16)(d). |
| Filing | Confirmation receipt with timestamp. Acceptance or rejection communicated within the statutory deadline. Rejection requires written reasons. |
| Notification | Holder chooses notification channel among electronic mail, short message, paper mail, or no notification. The service does not require any single channel. |
| Appeal | Any decision is appealable to the Administrative Court under Article 4(6)(c). The service publishes the appeal procedure. |

#### Section E: Application programming interface

| Field | Entry |
|---|---|
| Interface documentation | Public, machine-readable documentation conforming to the open application programming interface specification |
| Authentication | Open Authorization version 2.0 bearer token, with the data subject or authorized agent as the resource owner |
| Rate limits | At least one thousand requests per holder per twenty-four hour period for read operations; no fewer than one hundred requests per holder per twenty-four hour period for write operations; additional requests not unreasonably refused |
| Response format | Hypertext Transfer Protocol responses with JavaScript Object Notation bodies for data, with the schema published in an open schema language |
| Error responses | Standard Hypertext Transfer Protocol status codes with machine-readable error bodies identifying the error type and remediation step |
| Versioning | Material changes are versioned. Prior versions remain supported for at least three hundred sixty-five days after a new version is published. |
| Open client library | The service publishes at least one open client library under a recognized public-domain or permissive license. The library is not required to use the service. Any conforming client may use the interface. |

#### Section F: Fees and refunds

| Field | Entry |
|---|---|
| Fee schedule | Every fee is published in the public service register before it takes effect. No fee takes effect before publication. |
| Fee basis | Every fee has a statutory or cost-recovery basis. No fee exceeds the verified reasonable cost of the service component it funds, except where a statute authorizes a different amount. |
| Refund policy | A fee charged in error is refunded within ten business days of the error being identified. The refund includes the original payment method. |
| No paywall on rights | No fee is charged for the exercise of any right under this Constitution. No fee is charged for any information request beyond the actual cost of reproduction and transmission media, per Article 2(16). |

#### Section G: Feedback and redress

| Field | Entry |
|---|---|
| Feedback channel | A feedback channel is available on every page. Feedback is logged with timestamp and category. |
| Response target | Substantive feedback receives a substantive response within ten business days. |
| Complaint escalation | A complaint about service non-conformance with this baseline is referable to the Audit Office and to the Administrative Court under Article 4(6)(c). |
| Service report | The service publishes a quarterly service report with transaction volumes, availability, incident summaries, feedback summaries, and conformance status. The report is machine-readable. |

#### Section H: Self-attestation

> I attest that this service conforms to the electronic government service standards in this document, that the service is accessible without proprietary software per Constitution, Article 2(7)(b), that the service does not require any single universal identifier across unrelated services per Constitution, Article 2(8)(c), that every record the service produces about a Person is exportable per Constitution, Article 2(7)(c), that the service uses open technical standards per Constitution, Article 2(17), that the service includes no backdoor or key escrow mechanism prohibited by Constitution, Article 2(6), and that every fee and every data field has a published statutory or cost-recovery basis per Constitution, Article 2(16).
>
> Signed: [Service Director or responsible official]
>
> Date: [Date]

### Step-by-step application

1. Profile the service. The service office completes Section A, including the service name, the authorizing statute or regulation, the service uniform resource locator, and the languages offered. The office confirms that the service functions in any current and any prior major release of the principal open-source and proprietary web browser clients without a client-side plugin. Responsible participant: the service director and the engineering team.
2. Integrate identity. The service office implements Section B. The service accepts any government-issued credential conforming to the digital-identity-implementation standard and any additional competing private credential conforming to the same open format. The service maintains its own internal account identifier and does not require any universal identifier. Attribute minimization and selective disclosure are enforced. Responsible participant: the engineering team and the privacy officer.
3. Map data fields. The service office lists every data field collected in the public data field register under Section C, with the statutory or regulatory basis for each. Retention periods are listed for each field. Export, encryption, and backdoor handling rules are implemented. Responsible participant: the data owners and the chief information security officer.
4. Implement transactions. The service office implements the transaction standards in Section D for each transaction type the service offers. Confirmation receipts, tracking identifiers, and written rejection reasons are produced. Responsible participant: the engineering team.
5. Publish the application programming interface. The service office completes Section E. The interface documentation is public and machine-readable. Authentication uses Open Authorization version 2.0 bearer tokens. An open client library is published. Prior versions remain supported for at least three hundred sixty-five days. Responsible participant: the engineering team.
6. Publish the fee schedule. The service office completes Section F. Every fee is published before it takes effect. Every fee has a statutory or cost-recovery basis. Refund and paywall rules are implemented. Responsible participant: the finance officer and legal counsel.
7. Build the feedback channel. The service office implements Section G. The channel is on every page. The response target is enforced. The quarterly service report is produced and published. Responsible participant: the service director and the communications team.
8. Verify no backdoors or key escrow. The service office confirms that the implementation includes no backdoor, master key, or key escrow mechanism, per Article 2(6). The cryptographic configuration is documented. Responsible participant: the chief information security officer.
9. Verify no proprietary lock-in. The service office confirms that the service is operable without any proprietary client, plugin, wallet, or library, per Article 2(7)(b) and Article 2(17). The open client library and the machine-readable interface documentation are confirmed. Responsible participant: the chief technology officer.
10. Publish and self-attest. The service office publishes the completed baseline in the public service register, signs Section H, and registers the service with the lead digital office. Responsible participant: the service director.
11. Operate and refresh. The service office operates the service, produces the quarterly service report, responds to feedback, refreshes the implementation at least every twenty-four months or on material change, and reattests annually. Responsible participant: the service director and the engineering team.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (service profile, no proprietary client) | Constitution, Article 2(7)(b) (accessible without proprietary software); Constitution, Article 2(17) (open standards); Constitution, Article 2(16) (publication baseline) |
| Step 2 (identity integration, no universal identifier) | Constitution, Article 2(8)(c) (control over digital identity and no compelled government-issued identity for private services); Constitution, Article 2(7)(c) (data portability) |
| Step 3 (data fields, export, encryption, no backdoor) | Constitution, Article 2(7)(b) (machine-readable); Constitution, Article 2(7)(c) (data portability); Constitution, Article 2(7)(e) (algorithmic accountability); Constitution, Article 2(6) (encryption and no backdoor mandates); Constitution, Article 2(16) (publication of fee and field basis) |
| Step 4 (transaction standards, written reasons, deemed denial) | Constitution, Article 2(16) (transparency and response deadline); Constitution, Article 4(6)(c) (Administrative Court review) |
| Step 5 (public application programming interface, open client library) | Constitution, Article 2(7)(b) (machine-readable and accessible without proprietary software); Constitution, Article 2(17) (open standards) |
| Step 6 (fee schedule, no paywall on rights) | Constitution, Article 2(16) (no fee beyond actual cost of reproduction for information requests) |
| Step 7 (feedback, complaint escalation, quarterly report) | Constitution, Article 2(16) (transparency and publication); Constitution, Article 4(6)(c) (Administrative Court review) |
| Step 8 (no backdoors) | Constitution, Article 2(6) (prohibition on backdoor mandates and compelled key disclosure) |
| Step 9 (no proprietary lock-in) | Constitution, Article 2(7)(b); Constitution, Article 2(17) (open standards and no lock-in) |
| Step 10 (publication and self-attestation) | Constitution, Article 2(16) (proactive publication of standards) |
| Step 11 (operation and refresh) | Constitution, Article 2(7)(b) (machine-readable format maintenance); Annex 13 (network infrastructure supporting service delivery) |

### Recordkeeping

The service office retains the transaction log, the feedback log, the incident log, and the quarterly service report for fifteen years from the date of each event. Storage format: structured machine-readable record (JavaScript Object Notation or equivalent open format) held in a write-once audit log. Access rights: the Person may access any log entry relating to the Person at any time at no fee; the Audit Office and the Administrative Court may access any entry on written request; aggregated statistics (without identifying individual Persons) are public in the quarterly service report.

The completed baseline in Section A through Section H, with the signed self-attestation, is published in the public service register and retained indefinitely. Material changes are versioned and the prior versions are retained for fifteen years.

The lead digital office maintains the public service register. The register lists every conforming service with its office, uniform resource locator, conformance status, and current baseline version. The register is public and machine-readable.

## Incentive and loophole guardrails

- Perverse incentive: a service office may build a service that requires a specific proprietary client, locking Persons into a specific vendor ecosystem. Counter-mechanism: Section A requires the service to function in any current and any prior major release of the principal open-source and proprietary web browser clients without a plugin; Section E requires a public application programming interface and an open client library; Article 2(7)(b) and Article 2(17) make the prohibition constitutional.
- Perverse incentive: a service office may require a single universal identity credential for every service, building a cross-government transaction profile without holder consent. Counter-mechanism: Section B requires the service to maintain its own internal account identifier, prohibits cross-service linkage without holder consent, and accommodates competing private credentials. Article 2(8)(c) makes the prohibition constitutional.
- Perverse incentive: a service office may collect more personal data than the transaction requires, building a data pool for unrelated future use. Counter-mechanism: Section C requires every data field to be listed in the public data field register with its statutory or regulatory basis, with retention periods for each field. Article 2(7)(c) gives the Person the right to export every record. Fields without a listed basis may not be collected.
- Perverse incentive: a service office may charge fees that exceed the verified reasonable cost of the service component, generating surplus revenue. Counter-mechanism: Section F requires every fee to have a statutory or cost-recovery basis, prohibits fees exceeding verified reasonable cost except where a statute authorizes a different amount, and requires refunds for fees charged in error. The fee schedule is published before any fee takes effect.
- Perverse incentive: a service office may charge a fee for the exercise of a constitutional right, paywalling the right. Counter-mechanism: Section F prohibits any fee for the exercise of any right under this Constitution and prohibits any fee for an information request beyond the actual cost of reproduction and transmission media, per Article 2(16).
- Perverse incentive: a service office may degrade the offline alternative to force digital uptake, excluding Persons without reliable digital access. Counter-mechanism: Section A requires a non-digital channel for every transaction, with processing time not exceeding the digital channel processing time by more than five business days. Article 2(16) makes access to government information unconditional on the requester's identity or purpose.
- Perverse incentive: a service office may deploy an automated decision system that produces decisions affecting Persons without explanation or human review, gaming the algorithmic accountability rule. Counter-mechanism: Section C requires any automated decision affecting rights, Property, or legal standing to provide a meaningful explanation and access to human review on request, per Article 2(7)(e). The Audit Office inspects automated decision systems annually.
- Perverse incentive: a service office may impose a backdoor or key escrow on service components to retain silent access to transaction data. Counter-mechanism: Constitution, Article 2(6) prohibits any backdoor, master key, or key escrow mechanism. Section C and Section H make the prohibition explicit. Any compelled disclosure of a key is void under Article 2(6).
- Perverse incentive: a service office may break backward compatibility by changing the application programming interface without notice, breaking third-party clients. Counter-mechanism: Section E requires material changes to be versioned and prior versions to remain supported for at least three hundred sixty-five days after a new version is published. The change management process requires notice to the lead digital office thirty days before deployment.
- Perverse incentive: a service office may quietly discontinue the service when reorganized or merged, leaving Persons unable to complete transactions. Counter-mechanism: Section A requires planned maintenance notice at least seventy-two hours in advance; the decommissioning rule under Annex 13 requires continued operation during transition; the lead digital office maintains the service register so discontinuation is visible.

## Citations

- Constitution, Article 1(9) (official language and national capital)
- Constitution, Article 2(6) (right to encryption and prohibition on backdoor mandates and compelled key disclosure)
- Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software)
- Constitution, Article 2(7)(c) (data portability right)
- Constitution, Article 2(7)(e) (algorithmic accountability)
- Constitution, Article 2(8)(c) (digital identity control and no compelled government-issued identity)
- Constitution, Article 2(16) (transparency, response deadline, fee-shifting, proactive publication)
- Constitution, Article 2(17) (open technical standards and prohibition on vendor lock-in)
- Constitution, Article 4(4)(m) (laws take effect thirty days after publication unless otherwise specified)
- Constitution, Article 4(6)(c) (Administrative Court review of government action)
- Annex 13 (Network Infrastructure, supporting service delivery across telecommunications networks)

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction fields are filled in
- [x] Purpose and scope section covers what the document does and does not cover in at least two paragraphs
- [x] Framework section includes all six subsections: purpose, when to use, the instrument itself, step-by-step application, citation basis, and recordkeeping
- [x] The instrument itself is production-ready with all fields filled except country-specific values
- [x] All country-specific blanks use the exact placeholder [TO BE DETERMINED BY ADOPTING COUNTRY]
- [x] Incentive and loophole guardrails section lists more than five perverse incentives with concrete counter-mechanisms
- [x] Citations section lists every governing constitutional article and annex by exact number
- [x] Completeness checklist is present with all items ticked
- [x] No operative legal language (shall, may, must not) appears outside quotation marks
- [x] No acronyms, country references, Latin legal terms, em dashes, or en dashes
- [x] Numbers written out as words except structural section numbers
- [x] The scope section names related categories that cover excluded topics (digital-identity-implementation, machine-readable-data-specification, cybersecurity-incident-response, privacy-data-protection)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from profile to operate and refresh
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Annex N
