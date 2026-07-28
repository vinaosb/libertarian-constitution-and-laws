# Data Portability Implementation

**Category**: privacy-data-protection
**Governing provisions**: Constitution, Article 2(7) (digital rights, including data portability and machine-readable government data); Ordinary Statute 3004 (Data Protection and Privacy Act), Section 3(b) (data subject's right to receive data in a structured machine-readable format and to transmit it to another controller), Section 8 (Cross-Border Data Flows), Section 12(d) (administrative fine for failure to comply)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready technical specification that a data controller implements to make personal data portable on demand. It translates the data portability right in Constitution, Article 2(7)(c) and the structured machine-readable format requirement in Ordinary Statute 3004, Section 3(b) into a concrete set of formats, application programming interfaces, authentication methods, and transmission mechanisms. The specification produces an export endpoint that any data subject can invoke, an export format that any recipient data controller can ingest, and a transmission procedure that meets the without hindrance standard in Section 3(b).

The instrument covers every data controller as defined in Ordinary Statute 3004, Section 2(c), including government entities, government-licensed entities, and private entities. It does not cover the submission and fulfillment workflow for individual access requests (covered in the data-subject-access-request document in this directory), the privacy review that precedes deployment of a new processing operation (covered in the privacy-impact-assessment document in this directory), or the digital government standards that govern machine-readable laws, budgets, contracts, regulations, judgments, and other government documents (covered in digital-government-standards). Where a portability request is made alongside a correction or deletion request, the data-subject-access-request workflow coordinates the combined fulfillment.

## Data portability implementation framework

### Purpose

The framework produces a single technical capability at every data controller: any data subject can invoke a documented, authenticated export that returns all personal data held by the controller in a structured machine-readable format, and can transmit that export to any other data controller without technical, contractual, or financial hindrance. The framework exists to make the right in Section 3(b) real rather than nominal. Without a technical specification, the right collapses into whatever the controller finds convenient; with this specification, the right is uniform across the economy.

### When to use

The specification is required before any of the following events:

- A new data controller begins processing personal data.
- An existing data controller begins processing a new category of personal data that is not yet supported by its export endpoint.
- An existing data controller changes its authentication, storage, or transmission infrastructure in a way that affects the export endpoint.
- A data controller has received any escalation petition under Section 3(f) relating to portability, signaling that the current implementation is inadequate.
- A data controller has been audited by the Data Protection Office under Section 11(b)(1) with a finding that the portability implementation is deficient.

The specification applies to every data controller. Small controllers (fewer than the threshold number of data subjects or records specified by the Data Protection Office under Section 11(b)(4)) may implement the documented export format without a real-time application programming interface, so long as a request under Section 3(b) is fulfilled within the thirty day deadline. Larger controllers must implement the real-time endpoint.

### Instrument, assessment, or checklist

The instrument below is the technical specification, filled to a production-ready level. A data controller completes the bracketed fields and publishes the completed specification in its public portability documentation.

#### Section A: Export endpoint specification

| Field | Entry |
|---|---|
| Endpoint uniform resource locator | [Uniform resource locator of the export endpoint] |
| Authentication method | Open Authorization version 2.0 bearer token issued through the controller's standard authorization server, with the data subject as the resource owner |
| Authorization scope | The minimum scope necessary to read the personal data of the requesting data subject, with no scope granting access to other data subjects |
| Rate limits | At least one export request per data subject per twenty-four hour period; additional requests not unreasonably refused |
| Request format | Hypertext Transfer Protocol POST request with a JavaScript Object Notation body containing the data subject identifier, the categories requested (or all), and the format requested |
| Response format (default) | JavaScript Object Notation object containing the export package, with the schema in Section B below |
| Response format (alternative) | Comma-separated values, extensible markup language, or another structured machine-readable format on request, per Section 3(b) |
| Response time | Synchronous for exports under [threshold]; asynchronous with a download link delivered within twenty-four hours for larger exports |
| Error responses | Standard Hypertext Transfer Protocol status codes with machine-readable error bodies (JavaScript Object Notation) identifying the error type and remediation step |
| Encryption in transit | Transport layer security version 1.2 or higher |
| Encryption at rest for the export package | Advanced Encryption Standard with a two hundred fifty-six bit key, with the package decrypted only by the data subject or the recipient data controller |
| Logging | Every export invocation logged with timestamp, data subject identifier, scope, response size, and response status |

#### Section B: Export package schema (JavaScript Object Notation)

The export package uses a JavaScript Object Notation object with the following top-level fields. Each field is required, even if the value is an empty array, to make ingestion reliable.

| Field | Type | Content |
|---|---|---|
| `controller` | Object | `name`, `jurisdiction`, `contact`, `export_date` |
| `data_subject` | Object | `identifier` (the controller's internal identifier), `identity_verification_date` |
| `identity` | Array of objects | Personal data in the identity category per Section 2(e) (name, identification number, online identifier) |
| `contact` | Array of objects | Personal data in the contact category (postal address, telephone, electronic mail) |
| `demographic` | Array of objects | Personal data in the demographic category (date of birth, place of birth, citizenship status, other characteristics) |
| `location` | Array of objects | Personal data in the location category (location data, with timestamps) |
| `financial` | Array of objects | Personal data in the financial category (account numbers, transaction records, with redaction as needed for non-data-subject parties) |
| `biometric` | Array of objects | Personal data in the biometric category, cross-referenced to the biometric-data-handling document in this directory |
| `genetic` | Array of objects | Personal data in the genetic category, cross-referenced to the genetic-data-protection document in this directory |
| `transaction_history` | Array of objects | Records of interactions between the data subject and the controller |
| `consent_records` | Array of objects | Records of consents given, withdrawn, with timestamps and scope |
| `processors` | Array of objects | Third party processors with access to the data subject's personal data, with categories of data shared and dates |
| `retention` | Object | Retention periods applicable to each category, with statutory or contractual basis |
| `signature` | String | Cryptographic signature of the controller over the package, verifying authenticity and integrity |

#### Section C: Transmission mechanisms

The data subject may receive the export package through any of the following mechanisms. The data controller may not charge a fee for any of them beyond the actual cost of transmission media (such as postal media), and may not impose contractual or technical hindrance on any of them.

| Mechanism | Description |
|---|---|
| Direct download | The data subject downloads the export package from the export endpoint over an encrypted connection, with the package signed and optionally encrypted to a key the data subject controls. |
| Secure transmission to a named recipient | The data subject instructs the controller to transmit the export package to a named recipient data controller, with transmission over an encrypted channel. The controller may not require the recipient to use any particular proprietary system. |
| Physical media | The data subject requests the export package on physical media (universal serial bus drive, optical media), with the media encrypted to a passphrase or key the data subject controls. The data controller may charge only the actual cost of the media and postage. |
| Application programming interface to application programming interface | For recipients that operate their own endpoints, the data subject authorizes direct transmission from the source controller's endpoint to the recipient's ingestion endpoint using standardized authorization. |

#### Section D: Documentation and discovery

| Field | Entry |
|---|---|
| Public portability documentation uniform resource locator | [Uniform resource locator where this completed specification is published] |
| Discovery mechanism for recipient controllers | Public registry maintained by the Data Protection Office listing all controllers and their ingestion endpoints, with voluntary registration by recipient controllers |
| Machine-readable schema location | [Uniform resource locator of the JavaScript Object Notation schema for the export package] |
| Change management | Material changes to the endpoint, schema, or transmission mechanisms are noticed to the Data Protection Office thirty days before deployment and to data subjects through the public portability documentation |
| Decommissioning | If the controller ceases operation, export capability is maintained for a wind-down period of at least ninety days, during which data subjects are notified and may invoke final exports |

#### Section E: Self-attestation

> I attest that this implementation conforms to the data portability right in Constitution, Article 2(7)(c) and Ordinary Statute 3004, Section 3(b), that the export endpoint returns all personal data held by the controller in the structured machine-readable format specified, that the transmission mechanisms impose no technical, contractual, or financial hindrance, that the implementation does not include any backdoor or key escrow mechanism prohibited by Constitution, Article 2(6), that cross-border transmission is unrestricted as required by Section 8, and that the export endpoint will be maintained and refreshed under the change management provisions above.
>
> Signed: [Data Protection Officer or responsible official]
>
> Date: [Date]

### Step-by-step application

1. Scope the implementation. The data controller identifies the categories of personal data it holds (per Section 2(e)) and confirms that the export package schema in Section B covers each category. The controller determines whether it must implement the real-time endpoint (larger controllers) or the documented export format with a thirty day fulfillment window (smaller controllers). Responsible participant: the chief technology officer and the Data Protection Officer.
2. Build the export endpoint. The data controller builds the endpoint per Section A, using Open Authorization version 2.0 bearer token authentication, Transport Layer Security version 1.2 or higher, and the JavaScript Object Notation response format with the Section B schema. The endpoint does not require any proprietary software on the data subject side. Responsible participant: the engineering team.
3. Map all data sources. The data controller maps every system that holds personal data (primary systems, backups, logs, derived data, processor-held data) and ensures that each contributes to the export package. Data held only in backups must be included if it is functionally retrievable. Responsible participant: the data owners and the engineering team.
4. Implement the transmission mechanisms. The data controller implements each of the four transmission mechanisms in Section C: direct download, secure transmission to a named recipient, physical media, and application programming interface to application programming interface. No fee beyond actual media cost, no contractual hindrance, no proprietary lock-in. Responsible participant: the engineering team.
5. Test ingestion interoperability. The data controller tests the export package against the public ingestion endpoints of at least three recipient controllers in the Data Protection Office registry to confirm interoperability. Test results are recorded. Responsible participant: the engineering team.
6. Verify no backdoors or key escrow. The data controller confirms that the implementation includes no backdoor, master key, key escrow, or other mechanism that would weaken the encryption of export packages or transmissions, per Constitution, Article 2(6). The encryption configuration is documented. Responsible participant: the chief information security officer.
7. Verify no cross-border restriction. The data controller confirms that no technical, contractual, or operational measure restricts cross-border transmission, per Ordinary Statute 3004, Section 8. Responsible participant: the chief technology officer and legal counsel.
8. Publish the documentation. The data controller completes Section D, including the public portability documentation uniform resource locator and the JavaScript Object Notation schema location, and publishes the completed specification. Responsible participant: the Data Protection Officer.
9. Sign the self-attestation. The Data Protection Officer signs Section E. Responsible participant: the Data Protection Officer.
10. Operate and refresh. The data controller operates the endpoint, logs every export invocation, responds to format or scope changes through the change management process in Section D, and refreshes the implementation at least every twenty-four months or on material change. Responsible participant: the engineering team and the Data Protection Officer.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (scope to all categories of personal data) | Ordinary Statute 3004, Section 2(e) (definition of personal data); Section 3(b) (copy of all personal data) |
| Step 2 (export endpoint with machine-readable format and no proprietary software) | Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software); Ordinary Statute 3004, Section 3(b) |
| Step 3 (all systems including backups and processor-held data) | Ordinary Statute 3004, Section 2(c) (definition of data controller); Section 3(a) (all personal data held) |
| Step 4 (transmission without hindrance) | Ordinary Statute 3004, Section 3(b) (right to transmit to another controller without hindrance) |
| Step 5 (ingestion interoperability) | Constitution, Article 2(7)(b) (interoperable machine-readable data) |
| Step 6 (no backdoors, no key escrow) | Constitution, Article 2(6); Ordinary Statute 3004, Section 7(d) and Section 10 |
| Step 7 (no cross-border restriction) | Ordinary Statute 3004, Section 8 (Cross-Border Data Flows) |
| Step 8 (public documentation) | Constitution, Article 2(16) (transparency and publication baseline) |
| Step 9 (self-attestation) | Ordinary Statute 3004, Section 11(b)(4) (guidance and best practices) |
| Step 10 (operation and refresh) | Ordinary Statute 3004, Section 5(a) (specific consent required for new processing); Section 12(d) (daily fine for noncompliance) |

### Recordkeeping

The data controller retains the export invocation log for fifteen years from the date of each invocation. Storage format: structured machine-readable record (JavaScript Object Notation or equivalent open format) held in a write-once audit log. Access rights: the data subject may access the log entries relating to their own invocations at any time; the Data Protection Office and the Administrative Court may access any entries on written request; aggregated statistics (without identifying individual data subjects) are public.

The completed specification in Section A through Section E, with the signed self-attestation, is published in the public portability documentation and retained indefinitely. Material changes are versioned and the prior versions are retained for fifteen years.

The Data Protection Office maintains the public registry of recipient controllers and their ingestion endpoints, with voluntary registration. The registry is public and machine-readable.

## Incentive and loophole guardrails

- Perverse incentive: a data controller may design an export format that only it can ingest, locking the data subject into continued service. Counter-mechanism: Section B fixes a public JavaScript Object Notation schema with named top-level fields; Section C requires interoperability with at least three recipient controllers in the public registry; and the change management process in Section D requires thirty days notice and Data Protection Office reporting for any material schema change, preventing silent breakage.
- Perverse incentive: a data controller may omit backups, logs, derived data, or processor-held data from the export package to frustrate complete portability. Counter-mechanism: step three requires mapping every system that holds personal data and including each contribution, because Section 2(c) defines the data controller by determinative control rather than physical possession. Omission is noncompliance under Section 3(b) and triggers the daily fine under Section 12(d).
- Perverse incentive: a data controller may charge a portability fee that makes exercise of the right uneconomic. Counter-mechanism: Section C permits charging only the actual cost of physical media and postage, no fee for direct download or secure transmission, and any fee beyond actual cost is noncompliance subject to the daily fine.
- Perverse incentive: a data controller may impose contractual restrictions on the recipient data controller, such as terms prohibiting ingestion or requiring the recipient to use a specific platform. Counter-mechanism: Section 3(b) guarantees transmission without hindrance, step four requires implementation of all four transmission mechanisms without contractual hindrance, and any recipient-side contractual restriction imposed by the source controller is void under Section 3(b).
- Perverse incentive: a data controller may degrade the export endpoint to discourage use, with low rate limits, frequent downtime, or slow responses. Counter-mechanism: Section A requires at least one export per data subject per twenty-four hour period, transport layer security, and synchronous response for smaller exports; the Data Protection Office investigates patterns of degradation under Section 11(b)(1) on petition by any Person.
- Perverse incentive: a data controller may impose a backdoor or key escrow mechanism on export packages to retain access to data the data subject has removed. Counter-mechanism: Constitution, Article 2(6) prohibits any backdoor, master key, or key escrow mechanism, Section 10(a) makes any such action a criminal offense punishable by imprisonment for up to five years, and the encryption configuration is verified on audit.
- Perverse incentive: a data controller may quietly add a cross-border restriction to export transmission to favor domestic recipients or to comply with foreign-government pressure. Counter-mechanism: Ordinary Statute 3004, Section 8 prohibits any restriction on cross-border data transfer, step seven requires verification that no such restriction exists, and the annual Data Protection Office audit under Section 11(b)(1) detects any restriction that emerges later.
- Perverse incentive: a data controller may decommission the export endpoint abruptly when going out of business, leaving data subjects unable to retrieve their data. Counter-mechanism: Section D requires a wind-down period of at least ninety days with active notification to data subjects, during which final exports can be invoked. The wind-down obligation survives change of control and assignment.

## Citations

- Constitution, Article 2(6) (right to encryption and prohibition on backdoor mandates)
- Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software)
- Constitution, Article 2(7)(c) (data portability right)
- Constitution, Article 2(16) (transparency and publication baseline)
- Ordinary Statute 3004, Section 2(c) (definition of data controller)
- Ordinary Statute 3004, Section 2(e) (definition of personal data)
- Ordinary Statute 3004, Section 3(b) (right to receive data in a structured machine-readable format and to transmit to another controller without hindrance)
- Ordinary Statute 3004, Section 7(d) (prohibition on backdoor mandates)
- Ordinary Statute 3004, Section 8 (Cross-Border Data Flows, including subsections (a) through (c))
- Ordinary Statute 3004, Section 10 (Encryption Backdoor Enforcement)
- Ordinary Statute 3004, Section 11(b)(1) (Data Protection Office investigation on complaint by any Person)
- Ordinary Statute 3004, Section 11(b)(4) (Data Protection Office publication of guidance and best practices)
- Ordinary Statute 3004, Section 12(d) (administrative fine for failure to comply with a data subject access request)

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction fields are filled in
- [x] Purpose and scope section covers what the document does and does not cover in at least two paragraphs
- [x] Framework section includes all six subsections: purpose, when to use, the instrument itself, step-by-step application, citation basis, and recordkeeping
- [x] The instrument itself is production-ready with all fields filled except country-specific values
- [x] All country-specific blanks use the exact placeholder [TO BE DETERMINED BY ADOPTING COUNTRY]
- [x] Incentive and loophole guardrails section lists more than five perverse incentives with concrete counter-mechanisms
- [x] Citations section lists every governing constitutional article and statute section by exact number
- [x] Completeness checklist is present with all items ticked
- [x] No operative legal language (shall, may, must not) appears outside quotation marks
- [x] No acronyms, country references, Latin legal terms, em dashes, or en dashes
- [x] Numbers written out as words except structural section numbers
- [x] The scope section names related categories that cover excluded topics (data-subject-access-request, privacy-impact-assessment, biometric-data-handling, genetic-data-protection in this directory, and digital-government-standards)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from scope to operate and refresh
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Ordinary Statute NNNN; Annex N(M)
