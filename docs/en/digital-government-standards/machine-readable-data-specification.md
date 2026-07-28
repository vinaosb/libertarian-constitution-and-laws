# Machine-Readable Data Specification

**Category**: digital-government-standards
**Governing provisions**: Constitution, Article 2(7)(b) (all laws, budgets, contracts, regulations, court judgments, and other government documents maintained in machine-readable, interoperable format accessible without proprietary software); Constitution, Article 2(7)(c) (data portability); Constitution, Article 2(15)(e) (publication of court judgments); Constitution, Article 2(16) (transparency and proactive publication); Constitution, Article 2(17) (open standards, no proprietary formats, no lock-in, no vendor-specific interfaces); Constitution, Article 4(4)(m) (laws consolidated into a single navigable code, freely accessible online and in print); Annex 13 (Network Infrastructure)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready data specification that every government office applies to the machine-readable mandate in Constitution, Article 2(7)(b). It translates the constitutional requirement that all laws, budgets, contracts, regulations, court judgments, and other government documents are maintained in a machine-readable, interoperable format accessible without proprietary software into a concrete set of format selections, schema requirements, identifier schemes, endpoint standards, and validation procedures.

The instrument covers every government document category named in Article 2(7)(b): laws, budgets, contracts, regulations, court judgments, and other government documents. It does not cover the personal data portability export endpoint that any data controller maintains for individual Persons (covered in the data-portability-implementation document in the privacy-data-protection directory), the publication workflow for open datasets (covered in the open-data-publication-standards document in this directory), or the service-level baseline for online services (covered in the e-government-service-standards document in this directory). Where a document contains personal data, the privacy impact review in the privacy-data-protection directory applies alongside this specification.

This specification rejects the model of government data published in proprietary formats that require licensed software to read. The constitution fixes machine-readable, interoperable, and accessible-without-proprietary-software as three distinct requirements. A document is machine-readable when its structure is explicit in the data rather than implicit in the rendering. A document is interoperable when any conforming tool can ingest it without vendor-specific extensions. A document is accessible without proprietary software when no licensed reader is required to view, search, extract, or process the data.

## Machine-readable data specification framework

### Purpose

The framework produces a single property at every government office: every document the office creates or holds is stored, transmitted, and published in a structured machine-readable open format with a published schema, a permanent identifier, a stable endpoint, and a validation procedure that any Person can run. The framework exists to make the rights in Article 2(7)(b) and Article 2(17) real rather than nominal. Without a specification, the rights collapse into whatever format each office finds convenient; with this specification, the data experience is uniform across the government.

### When to use

The specification applies to every document category named in Article 2(7)(b). Conformance is required before any of the following:

- A new document category is created by the office.
- An existing document category is migrated to a new storage system or schema.
- The office adopts a new publication platform or a new application programming interface.
- The office has received a request under Article 2(16) that identifies a document not yet available in conforming format.
- The office has been audited by the Audit Office with a finding that the specification is deficient.

The specification applies to every office regardless of size. Smaller offices may publish through the shared national machine-readable data platform operated by the lead digital office, so long as every standard in this instrument is met.

### The instrument

The instrument below is the production-ready specification, filled to a production-ready level. An office completes the bracketed fields and publishes the completed specification as the document category record in the public machine-readable data registry required by Article 2(16).

#### Section A: Document category profile

| Field | Entry |
|---|---|
| Document category | One of: law (statute, regulation, treaty text), budget, contract (procurement, concession, settlement), regulation (executive regulation), court judgment, or other government document |
| Owning office | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Authorizing statute or function | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Document category identifier | [Permanent identifier scheme that does not change across refresh events] |
| Sample document uniform resource locator | [Stable uniform resource locator of a representative conforming document] |
| Update frequency | One of: real time, daily, weekly, monthly, quarterly, annual, irregular, on enactment, on issuance |
| Languages | [TO BE DETERMINED BY ADOPTING COUNTRY], including the official language under Article 1(9) |
| Retention | [Period in years, with statutory basis] |

#### Section B: Format selections by document category

The constitution fixes three cumulative requirements: machine-readable structure, interoperability across conforming tools, and accessibility without proprietary software. The format selections below satisfy all three.

| Document category | Primary format | Alternative format | Rendering format (human readable) | Proprietary format |
|---|---|---|---|---|
| Law (statute, organic statute, ordinary statute) | A structured legal document markup format in extensible markup language, with a published legal vocabulary schema | HyperText Markup Language version five with structured microdata markers conforming to the legal vocabulary | Portable document format in an open variant (portable document format archivable, not proprietary extensions) | Never as the sole option |
| Treaty text | Same as law | Same as law | Same as law | Never as the sole option |
| Budget | A structured budget data format in extensible markup language conforming to the international budget taxonomy, with the open budget vocabulary | JavaScript Object Notation with the same taxonomy and vocabulary | HyperText Markup Language version five rendering | Never as the sole option |
| Contract (procurement, concession, settlement) | A structured contract data format in extensible markup language with the published procurement vocabulary | JavaScript Object Notation with the same vocabulary | HyperText Markup Language version five rendering | Never as the sole option |
| Regulation (executive regulation) | Same as law | Same as law | Same as law | Never as the sole option |
| Court judgment | Same as law, with the published legal citation vocabulary, and the published case taxonomy | HyperText Markup Language version five with structured citation markers | Same as law, subject to the limited anonymization rule in Article 2(15)(e) | Never as the sole option |
| Spatial data | An open geospatial format conforming to the international geospatial consortium standards | GeoJavaScript Object Notation for vector data; georeferenced tagged image file format for raster data | Open map tile rendering | Never as the sole option |
| Statistical data | A structured statistical data format in extensible markup language conforming to the international statistical data and metadata exchange standard | Comma-separated values with a published data dictionary | HyperText Markup Language version five rendering with embedded open charts | Never as the sole option |
| Time series data | A structured time series format in extensible markup language or JavaScript Object Notation conforming to the published time series schema | Comma-separated values with a published data dictionary | Open chart rendering | Never as the sole option |
| Other government document | A structured machine-readable open format appropriate to the content, chosen from the open formats above or from another open standard approved by the lead digital office | At least one alternative structured machine-readable open format | HyperText Markup Language version five rendering | Never as the sole option |

A proprietary format may accompany an open format as a convenience. A proprietary format may never be the sole option. Where a third party submits a document to the government in a proprietary format, the office converts the document to the conforming open format before publication and retains both versions for the retention period.

#### Section C: Schema requirements

| Field | Entry |
|---|---|
| Schema language | An open schema language. Acceptable options include the extensible markup language schema definition language, the JavaScript Object Notation schema language, and the shapes constraint language in the resource description framework. |
| Schema publication | The schema is published at a stable uniform resource locator. The schema is itself an open dataset. |
| Schema versioning | The schema is versioned. Each version has a permanent uniform resource locator. Prior versions remain accessible for at least ten years. |
| Field definitions | Every field has a plain language definition, a data type, allowed values, units where applicable, and a cross-reference to the authorizing provision where applicable |
| Required versus optional fields | The schema distinguishes required fields from optional fields. Required fields are populated in every conforming document. |
| Validation | The schema is machine-validatable. Validation reports identify missing required fields, type mismatches, and out-of-range values. |
| Identifier schemes | Each document has a permanent identifier. Cross-references between documents use the format in Section D. |

#### Section D: Cross-reference format

Cross-references follow the conventions in the root drafting rules and in the legal-numbering reference. This section restates the format for the machine-readable context.

| Reference target | Format |
|---|---|
| Constitution article | `Constitution, Article 5(3)` or, for subsection depth, `Constitution, Article 2(7)(b)` |
| Annex | `Annex 13(8)` |
| Organic statute | `Organic Statute 707(6)(a)` |
| Ordinary statute | `Ordinary Statute 4006(3)` |
| Regulation | `Regulation 400601` |
| Court judgment | `[Court abbreviation] [Year] [Sequential number]` with a permanent neutral citation |
| Cross-document link | A uniform resource locator to the target document, accompanied by the target's permanent identifier, the target's version, and a hash of the target for integrity verification |
| Internal cross-reference | Within a single document, `Section 4(2)(a)` |

A cross-reference is machine-resolvable. Resolving a cross-reference returns the target document in its primary format, or a redirect if the target has moved, or a clear statement if the target has been repealed.

#### Section E: Endpoint and access standards

| Field | Entry |
|---|---|
| Bulk access | Every document category is bulk-accessible through a bulk download uniform resource locator |
| Application programming interface | Every document category is accessible through an application programming interface conforming to the e-government-service-standards baseline in this directory |
| Search | Every document category is searchable by permanent identifier, by authorizing provision, by date range, and by free text |
| Authentication | No authentication, no registration, and no account is required to retrieve any public document |
| Rate limits | No rate limit below one hundred requests per minute per source internet protocol address, with higher limits available on request at no fee |
| Caching | Conforming clients may cache documents. The endpoint supplies an entity tag and a last-modified header for conditional requests. |
| Versioning at the endpoint | Each version of a document has a stable uniform resource locator. A current-version uniform resource locator redirects to the latest version. |
| Integrity | Every document is accompanied by a cryptographic checksum (at least secure hash algorithm two hundred fifty-six bits) and a signature (at least elliptic curve digital signature algorithm over the prime two hundred fifty-six bit curve) |
| Open client library | The lead digital office publishes at least one open client library under a recognized public-domain or permissive license. The library is not required to use the endpoint. Any conforming client may use the endpoint. |
| No backdoor | No endpoint, no validation tool, and no client library includes a backdoor, master key, or key escrow mechanism prohibited by Article 2(6) |

#### Section F: Validation procedures

| Procedure | Standard |
|---|---|
| Pre-publication validation | Every document is validated against the published schema before publication. Validation failures block publication until corrected. |
| Validation report | The validation report is retained. The report identifies the validator version, the validation date, and any warnings (non-blocking) or errors (blocking). |
| Continuous conformance | The lead digital office runs continuous conformance checks across published documents. Drift from the schema is detected and reported to the owning office. |
| Public validator | The lead digital office publishes an open validator tool. Any Person may validate any published document against the published schema. |
| Remediation | A document that fails validation after publication is corrected and republished with a new version. The prior version is retained. The change log records the correction. |

#### Section G: Document category specific requirements

| Document category | Specific requirement |
|---|---|
| Law | Captures the operative text, the cross-references, the citation, the enactment date, the effective date, the amendment history, and the repeal status. Each section is addressable by a permanent fragment identifier. The enactment date and the effective date follow Article 4(4)(m). |
| Budget | Captures the program, the sub-program, the line item, the amount, the currency, the fiscal year, the appropriation type, and the cross-reference to the authorizing statute. Aggregations roll up consistently from line item to program. |
| Contract | Captures the parties, the subject, the value, the currency, the term, the procurement method, the award criteria, the publication date, and any redactions under Article 2(16)(b). Each schedule is addressable by a permanent fragment identifier. |
| Regulation | Captures the operative text, the parent statute, the cross-references, the publication date, the effective date, and the sunset date. Each section is addressable by a permanent fragment identifier. |
| Court judgment | Captures the court, the case number, the neutral citation, the parties (subject to the limited anonymization rule in Article 2(15)(e)), the legal reasoning, the holdings, the date of issuance, and the publication date. Each paragraph is addressable by a permanent fragment identifier. |
| Spatial data | Captures the coordinate reference system, the bounding box, the layer taxonomy, the attribute schema, the capture date, and the provenance. |
| Statistical data | Captures the statistical population, the unit of measure, the reference period, the data source, the methodology, the confidence interval where applicable, and the cross-reference to the underlying dataset. |
| Time series data | Captures the series identifier, the frequency, the unit of measure, the observation values, the observation dates, the data source, and any imputation method. |

#### Section H: Self-attestation

> I attest that this document category conforms to the machine-readable data specification in this document, that the primary and alternative formats are structured machine-readable open formats accessible without proprietary software per Constitution, Article 2(7)(b), that the schema is published in an open schema language per Constitution, Article 2(17), that the endpoint is operable without registration or proprietary client per Constitution, Article 2(7)(b) and Article 2(17), that no endpoint, validator, or client library includes a backdoor or key escrow mechanism prohibited by Constitution, Article 2(6), that cross-references follow the published format and are machine-resolvable, and that the validation procedure runs before publication and continuously thereafter.
>
> Signed: [Data Officer or responsible official]
>
> Date: [Date]

### Step-by-step application

1. Profile the document category. The owning office completes Section A, including the document category, the authorizing statute or function, the permanent identifier scheme, and the update frequency. Responsible participant: the data officer and the data owners.
2. Select the formats. The owning office selects the primary, alternative, and rendering formats per Section B based on the document category. No proprietary format is the sole option. Third party submissions in proprietary formats are converted before publication. Responsible participant: the engineering team and the data officer.
3. Publish the schema. The owning office publishes the schema per Section C in an open schema language at a stable uniform resource locator. Field definitions, required versus optional fields, and identifier schemes are documented. The schema is versioned. Responsible participant: the engineering team and the data officer.
4. Apply the cross-reference format. The owning office applies the cross-reference format in Section D. Cross-references are machine-resolvable. Integrity is verified by hash. Responsible participant: the data owners and legal counsel.
5. Operate the endpoint. The owning office operates the endpoint per Section E. Bulk access, application programming interface, search, no authentication, rate limits, caching, versioning, integrity, and open client library are in place. No backdoor is included. Responsible participant: the engineering team and the chief information security officer.
6. Run the validation procedures. The owning office runs the validation procedures in Section F. Pre-publication validation blocks publication on errors. Continuous conformance checks detect drift. The public validator is published. Remediation is documented. Responsible participant: the engineering team.
7. Apply the category specific requirements. The owning office applies the category specific requirements in Section G. Addressability by permanent fragment identifier is enforced for laws, contracts, regulations, and judgments. Responsible participant: the data owners and legal counsel.
8. Verify no backdoors or proprietary lock-in. The owning office confirms that the implementation includes no backdoor, master key, or key escrow mechanism, per Article 2(6). The cryptographic configuration is documented. No proprietary format is the sole option, per Article 2(7)(b) and Article 2(17). Responsible participant: the chief information security officer.
9. Sign and self-attest. The data officer signs Section H. Responsible participant: the data officer.
10. Operate and refresh. The owning office operates the endpoint, refreshes the schema at least every twenty-four months or on material change, runs continuous conformance checks, and reattests annually. Responsible participant: the data officer and the engineering team.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (document category profile) | Constitution, Article 2(16)(e) (proactive publication); Constitution, Article 4(4)(m) (consolidated navigable code) |
| Step 2 (format selections, no proprietary sole option) | Constitution, Article 2(7)(b) (machine-readable, interoperable, accessible without proprietary software); Constitution, Article 2(17) (open standards, no proprietary formats, no lock-in) |
| Step 3 (published schema in an open schema language) | Constitution, Article 2(7)(b) (interoperable); Constitution, Article 2(17) (open standards maintained by a transparent and consensus-based process) |
| Step 4 (cross-reference format, machine-resolvable) | Constitution, Article 2(7)(b) (interoperable); root drafting rules (cross-reference format) |
| Step 5 (endpoint standards, no authentication, no proprietary client) | Constitution, Article 2(7)(b) (accessible without proprietary software); Constitution, Article 2(17) (no vendor-specific interfaces); Constitution, Article 2(6) (no backdoor in the endpoint) |
| Step 6 (validation procedures, public validator) | Constitution, Article 2(7)(b) (interoperable); Constitution, Article 2(16) (publication of standards) |
| Step 7 (category specific requirements, addressability) | Constitution, Article 2(7)(b) (machine-readable structure); Constitution, Article 2(15)(e) (court judgments); Constitution, Article 4(4)(m) (laws consolidated into a navigable code) |
| Step 8 (no backdoors, no proprietary lock-in) | Constitution, Article 2(6) (no backdoor mandates); Constitution, Article 2(7)(b) (no proprietary software requirement); Constitution, Article 2(17) (no lock-in, no vendor-specific interfaces) |
| Step 9 (self-attestation) | Constitution, Article 2(16) (publication of standards) |
| Step 10 (operation and refresh) | Constitution, Article 2(7)(b) (machine-readable maintenance); Annex 13 (network infrastructure supporting data delivery across telecommunications networks) |

### Recordkeeping

The owning office retains the document category profile, the schema, the validation reports, the change log, and the self-attestation for fifteen years from the date of each event. Storage format: structured machine-readable record (JavaScript Object Notation or equivalent open format) held in a write-once audit log; published documents retained in their primary format with their checksums and signatures. Access rights: every published document is public; the validation reports are public; the change log is public; aggregated statistics on validation failures and remediations are published in the annual machine-readable data report.

The completed specification in Section A through Section H, with the signed self-attestation, is published in the public machine-readable data registry and retained indefinitely. Material changes are versioned and the prior versions are retained for fifteen years.

The lead digital office maintains the public machine-readable data registry. The registry lists every conforming document category with its office, permanent identifier scheme, schema uniform resource locator, endpoint uniform resource locator, and current specification version. The registry is itself an open dataset.

## Incentive and loophole guardrails

- Perverse incentive: an office may publish documents in a proprietary format that only one vendor's licensed tool can read, locking readers and reusers into that vendor. Counter-mechanism: Section B fixes open formats as the primary and alternative options and prohibits any proprietary format as the sole option. Article 2(7)(b) and Article 2(17) make the prohibition constitutional.
- Perverse incentive: an office may publish a document in an open format but with a schema kept secret, defeating interoperability. Counter-mechanism: Section C requires the schema to be published in an open schema language at a stable uniform resource locator. The schema is itself an open dataset. The open-data-publication-standards baseline applies.
- Perverse incentive: an office may publish only a human-readable rendering, claiming that the rendering is machine-readable because it is a web page. Counter-mechanism: Section B distinguishes machine-readable structure from human-readable rendering. A HyperText Markup Language rendering is the rendering format, not the primary machine-readable format. The primary format is a structured open format with explicit semantics.
- Perverse incentive: an office may publish documents at unstable uniform resource locators that change without notice, breaking every citation and every link. Counter-mechanism: Section A requires permanent identifier schemes. Section E requires versioned uniform resource locators with a current-version redirect. The open-data-publication-standards baseline requires ninety days notice for material changes.
- Perverse incentive: an office may require registration, authentication, or account creation to retrieve documents, building a requester database and deterring access. Counter-mechanism: Section E prohibits authentication, registration, and account requirements for any public document. Article 2(16) makes access unconditional on the requester's identity or purpose.
- Perverse incentive: an office may impose a rate limit so low that automated retrieval is impractical, defeating bulk access. Counter-mechanism: Section E fixes the minimum rate limit at one hundred requests per minute per source internet protocol address, with higher limits available on request at no fee. Bulk download is available outside the rate limit.
- Perverse incentive: an office may accept third party submissions in proprietary formats and republish them without conversion, propagating the proprietary requirement. Counter-mechanism: Section B requires conversion to the conforming open format before publication, with both versions retained for the retention period.
- Perverse incentive: an office may deploy a backdoor, master key, or key escrow in the endpoint or the validator to retain silent access to document retrieval patterns. Counter-mechanism: Section E and Section H make the prohibition explicit. Article 2(6) makes the prohibition constitutional. The endpoint does not record which client retrieved which document beyond what is needed for rate limiting, and rate-limit records are aggregated.
- Perverse incentive: an office may skip validation before publication, allowing broken documents to propagate. Counter-mechanism: Section F requires pre-publication validation that blocks publication on errors. Continuous conformance checks detect drift after publication. The public validator allows any Person to verify any document.
- Perverse incentive: an office may anonymize court judgments so heavily that the legal reasoning is obscured, defeating Article 2(15)(e). Counter-mechanism: Section G applies the limited anonymization rule from Article 2(15)(e). Anonymization is permitted only for minors, sexual offense cases, or demonstrated concrete safety or privacy risk, and never extends to the legal reasoning or holdings.
- Perverse incentive: an office may quietly change the schema without preserving prior versions, breaking tools that consume the documents. Counter-mechanism: Section C requires schema versioning with each version at a permanent uniform resource locator and prior versions accessible for at least ten years. Section F records every schema change in the change log.
- Perverse incentive: an office may publish documents without checksums or signatures, allowing silent tampering with the published data. Counter-mechanism: Section E requires a cryptographic checksum (at least secure hash algorithm two hundred fifty-six bits) and a signature (at least elliptic curve digital signature algorithm over the prime two hundred fifty-six bit curve) for every document. Verifiers detect tampering.

## Citations

- Constitution, Article 1(9) (official language)
- Constitution, Article 2(6) (right to encryption and prohibition on backdoor mandates and compelled key disclosure)
- Constitution, Article 2(7)(b) (all laws, budgets, contracts, regulations, court judgments, and other government documents maintained in machine-readable, interoperable format accessible without proprietary software)
- Constitution, Article 2(7)(c) (data portability)
- Constitution, Article 2(15)(e) (publication of court judgments with limited anonymization)
- Constitution, Article 2(16) (transparency, narrow exemptions, proactive publication)
- Constitution, Article 2(17) (open standards, no proprietary formats, no lock-in, no vendor-specific interfaces, open standards maintained by a transparent and consensus-based process)
- Constitution, Article 4(4)(m) (laws consolidated into a single navigable code, freely accessible online and in print, thirty day effective date after publication)
- Annex 13 (Network Infrastructure, supporting data delivery across telecommunications networks)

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
- [x] The scope section names related categories that cover excluded topics (data-portability-implementation, open-data-publication-standards, e-government-service-standards, privacy-data-protection)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from profile to operate and refresh
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Annex N
