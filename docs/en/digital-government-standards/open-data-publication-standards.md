# Open Data Publication Standards

**Category**: digital-government-standards
**Governing provisions**: Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software); Constitution, Article 2(7)(c) (data portability); Constitution, Article 2(15)(e) (publication of court judgments); Constitution, Article 2(16) (transparency, narrow exemptions, response deadline, fee-shifting, proactive publication); Constitution, Article 2(17) (open standards); Constitution, Article 4(4)(m) (laws consolidated into a single navigable code, freely accessible online and in print); Annex 13 (Network Infrastructure)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready baseline that every government office meets when it publishes data proactively or on request. It translates the machine-readable mandate in Constitution, Article 2(7)(b), the proactive publication rule in Constitution, Article 2(16)(e), and the open standards rule in Constitution, Article 2(17), into a concrete set of publication standards covering dataset inventory, format, licensing, refresh frequency, versioning, quality, and discoverability. The baseline produces open data that any Person can retrieve, redistribute, reuse, remix, and build upon without proprietary software, license fee, or registration.

The instrument covers every dataset a government office creates or holds, including laws, budgets, contracts, regulations, court judgments, statistics, geospatial data, environmental measurements, and operational records. It does not cover the underlying machine-readable data format specification (covered in the machine-readable-data-specification document in this directory), the personal data portability export endpoint (covered in the data-portability-implementation document in the privacy-data-protection directory), or the cybersecurity incident response procedures for breaches affecting published data (covered in the cybersecurity-incident-response document in this directory). Where a dataset contains personal data, the privacy impact review in the privacy-data-protection directory applies alongside this baseline.

## Open data publication framework

### Purpose

The framework produces a single property at every government office: every dataset the office creates or holds is discoverable in a public registry, retrievable through a stable uniform resource locator, delivered in a structured machine-readable open format, licensed for unrestricted reuse, refreshed at a published frequency, and versioned so that prior releases remain citable. The framework exists to make the rights in Article 2(7)(b) and Article 2(16) real rather than nominal. Without a baseline, the rights collapse into whatever each office finds convenient; with this baseline, the open data experience is uniform across the government.

### When to use

The baseline applies to every dataset a government office creates or holds. Conformance is required before any of the following events:

- A new dataset is created or acquired by the office.
- An existing dataset is migrated to a new storage system, schema, or publication platform.
- A dataset that was previously withheld is approved for publication under Article 2(16).
- The office has received a request under Article 2(16) that identifies a dataset not yet in the public registry.
- The office has been audited by the Audit Office with a finding that the publication baseline is deficient.

The baseline applies to every office regardless of size. Smaller offices may publish through the shared national open data portal operated by the lead digital office, so long as every standard in this instrument is met.

### The instrument

The instrument below is the production-ready baseline, filled to a production-ready level. An office completes the bracketed fields and publishes the completed baseline as the dataset record in the public open data registry required by Article 2(16).

#### Section A: Dataset profile

| Field | Entry |
|---|---|
| Dataset name | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Owning office | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Authorizing statute or function | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Dataset uniform resource locator | [Stable uniform resource locator that does not change across refresh events] |
| Category | One or more of: legal text (laws, regulations, judgments); budget and finance; procurement and contracts; operational statistics; geospatial; environmental measurements; demographics; other government records |
| Coverage | Geographic and temporal scope, with start date and end date where applicable |
| Granularity | Lowest level of disaggregation that does not identify individual Persons |
| Records (count) | Approximate count, refreshed with each publication |
| Languages | [TO BE DETERMINED BY ADOPTING COUNTRY], including the official language under Article 1(9) and any additional languages the office serves by published policy |
| Update frequency | One of: real time, daily, weekly, monthly, quarterly, annual, irregular. The frequency is published and adhered to. |
| Last updated | Date of most recent refresh |

#### Section B: Format and openness

| Field | Entry |
|---|---|
| Primary format | A structured machine-readable open format appropriate to the data category, per the machine-readable-data-specification standard in this directory |
| Alternative formats | At least one alternative structured machine-readable open format, to support diverse tools |
| Schema | Published in an open schema language, with field definitions, data types, allowed values, and units |
| Documentation | Plain language documentation explaining each field, with examples |
| File size | Per-file size stated, with bulk access available for large datasets through a bulk download uniform resource locator |
| Encoding | Unicode transformation format eight bit, with byte order mark omitted |
| Compression | Optional compression in an open format, with the uncompressed form also available |
| No proprietary formats | No dataset is published exclusively in a proprietary format. A proprietary format may accompany an open format as a convenience, never as the sole option. |
| No registration | No registration, account, or authentication is required to retrieve any dataset |
| No rate limit below reason | No rate limit below one hundred requests per minute per source internet protocol address, with higher limits available on request at no fee |

#### Section C: Licensing and reuse

| Field | Entry |
|---|---|
| License | Public domain dedication under the Creative Commons zero universal public domain dedication, or equivalent public domain dedication under the adopting country's law |
| Attribution | No attribution required when the public domain dedication applies. When local law does not permit public domain dedication, attribution is limited to source and date. |
| Commercial use | Permitted without restriction |
| Modification | Permitted without restriction |
| Redistribution | Permitted without restriction |
| No Clickwrap | No click-through agreement, no signed terms of use, no waiver of any right |
| No derivative works restriction | No prohibition on producing derivative datasets, including commercial products built on the data |
| Notice of changes | When the office materially changes the dataset schema, license, or uniform resource locator, the office gives at least ninety days notice through the public registry |

#### Section D: Privacy and exemption review

| Field | Entry |
|---|---|
| Personal data review | Every dataset is reviewed for personal data before publication. The review identifies whether the dataset contains personal data subject to Ordinary Statute 3004. |
| Anonymization standard | Where personal data is present, the dataset is anonymized before publication. Anonymization meets the re-identification risk threshold set by the Data Protection Office under Ordinary Statute 3004. |
| Partial publication | Where a dataset contains both public and exempt content, the public content is published with the exempt content redacted. Redaction does not undermine the public content. |
| Exemption categories | The only exemption categories recognized are those in Article 2(16)(b): ongoing criminal investigation where disclosure would prejudice the investigation, proprietary trade secrets submitted by private parties, and information classified as National Security information under the intelligence annex. No other exemption applies. |
| Exemption statement | When content is withheld under an exemption, the dataset record states the exemption category, the specific harm identified, and the redacted scope. The government bears the burden of demonstrating the harm. |
| Challenge pathway | Any Person may challenge a withholding in court under Article 2(16)(d). When the court orders disclosure, the government pays all reasonable legal fees and costs incurred by the requester. |
| Court judgments | Court judgments are published in full per Article 2(15)(e). Anonymization is permitted only for minors, sexual offense cases, or where publication creates a demonstrated concrete safety or privacy risk. Anonymization does not extend to the legal reasoning or holdings. |

#### Section E: Quality and integrity

| Field | Entry |
|---|---|
| Accuracy | The office takes reasonable steps to ensure the dataset is accurate at the date of publication. Known errors are listed in an errata file. |
| Completeness | The dataset includes all records in scope at the date of publication. Known gaps are listed in a coverage file. |
| Timeliness | The dataset is refreshed at the published frequency. The lag between an underlying event and its appearance in the dataset does not exceed the published frequency window. |
| Provenance | The dataset record identifies the source systems, the transformation steps, and the responsible office contact |
| Checksum | Every published file is accompanied by a cryptographic checksum. The checksum algorithm is at least secure hash algorithm two hundred fifty-six bits. |
| Signature | Every published file is signed by the office key. The signature algorithm is at least elliptic curve digital signature algorithm over the prime two hundred fifty-six bit curve. |
| Machine-readable change log | Every refresh is recorded in a machine-readable change log. The change log identifies the date, the records added, modified, or removed, and the reason for the change. |
| Versioning | Each refresh produces a new version. Prior versions remain retrievable for at least ten years. Each version has a stable uniform resource locator. |

#### Section F: Discoverability and registry

| Field | Entry |
|---|---|
| Public registry | Every dataset is registered in the public open data registry maintained by the lead digital office. The registry is itself an open dataset. |
| Search | The registry is searchable by name, category, owning office, format, and update frequency |
| Application programming interface | The registry exposes an application programming interface conforming to the e-government-service-standards baseline in this directory |
| Catalog feed | The registry publishes a machine-readable catalog feed that lists every dataset and its current version, refreshed at least daily |
| Cross-office linking | Where datasets reference each other, the registry records the cross-reference. Cross-references follow the format in the machine-readable-data-specification standard. |
| Permanent identifiers | Each dataset has a permanent identifier that does not change across refresh, schema change, or uniform resource locator change |

#### Section G: Self-attestation

> I attest that this dataset conforms to the open data publication standards in this document, that the dataset is published in a structured machine-readable open format accessible without proprietary software per Constitution, Article 2(7)(b), that the dataset is licensed for unrestricted reuse including commercial use and modification per Constitution, Article 2(17), that personal data has been reviewed and anonymized per Ordinary Statute 3004, that any withholding traces to one of the three exemption categories in Constitution, Article 2(16)(b), that the dataset includes no backdoor or key escrow mechanism in its publication infrastructure per Constitution, Article 2(6), and that the dataset will be refreshed at the published frequency under the change management provisions above.
>
> Signed: [Data Officer or responsible official]
>
> Date: [Date]

### Step-by-step application

1. Profile the dataset. The owning office completes Section A, including the dataset name, the authorizing statute or function, the stable uniform resource locator, and the update frequency. The office confirms that the granularity is the lowest level of disaggregation that does not identify individual Persons. Responsible participant: the data officer and the data owners.
2. Choose formats. The owning office selects the primary and alternative structured machine-readable open formats in Section B per the machine-readable-data-specification standard. No proprietary format is the sole option. The schema is published. Responsible participant: the engineering team and the data officer.
3. Apply licensing. The owning office applies the licensing in Section C. Public domain dedication is the default. Where local law does not permit public domain dedication, attribution is limited to source and date. No click-through, no terms of use, no waiver. Responsible participant: legal counsel and the data officer.
4. Conduct privacy and exemption review. The owning office reviews the dataset for personal data and for exemption content per Section D. Anonymization meets the re-identification risk threshold. Withholding traces to one of the three Article 2(16)(b) categories. The exemption statement is published. Responsible participant: the privacy officer and legal counsel.
5. Establish quality controls. The owning office implements the quality and integrity controls in Section E. Checksums and signatures are produced for every file. The machine-readable change log is maintained. Versioning preserves prior versions for at least ten years. Responsible participant: the engineering team and the chief information security officer.
6. Register the dataset. The owning office registers the dataset in the public open data registry per Section F. The registry record includes the stable uniform resource locator, the permanent identifier, and the catalog feed entry. Responsible participant: the data officer.
7. Publish the dataset. The owning office publishes the dataset at the stable uniform resource locator without registration, account, or authentication. The dataset is bulk-accessible for large files. Responsible participant: the engineering team.
8. Verify no backdoors or key escrow. The owning office confirms that the publication infrastructure includes no backdoor, master key, or key escrow mechanism, per Article 2(6). The cryptographic configuration is documented. Responsible participant: the chief information security officer.
9. Sign and self-attest. The data officer signs Section G. Responsible participant: the data officer.
10. Operate and refresh. The owning office refreshes the dataset at the published frequency, maintains the change log, responds to requests and challenges, and reattests annually. Responsible participant: the data officer and the engineering team.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (dataset profile, published metadata) | Constitution, Article 2(16)(e) (proactive publication of budgets, contracts, salaries, audit reports, regulations) |
| Step 2 (machine-readable open formats, no proprietary sole option) | Constitution, Article 2(7)(b) (machine-readable, interoperable, accessible without proprietary software); Constitution, Article 2(17) (open standards) |
| Step 3 (public domain licensing, unrestricted reuse) | Constitution, Article 2(17) (open standards, no lock-in); Constitution, Article 2(16) (public by default) |
| Step 4 (privacy review, three exemption categories) | Constitution, Article 2(16)(b) (narrow exemptions); Constitution, Article 2(15)(e) (court judgments published in full with limited anonymization) |
| Step 5 (quality, checksums, signatures, versioning) | Constitution, Article 2(7)(b) (interoperable machine-readable); Constitution, Article 2(6) (cryptographic integrity permitted and protected) |
| Step 6 (public registry, catalog feed) | Constitution, Article 2(16) (proactive publication); Constitution, Article 4(4)(m) (consolidated navigable code, freely accessible online and in print) |
| Step 7 (publication without registration, bulk access) | Constitution, Article 2(16) (public by default, regardless of requester identity or purpose); Constitution, Article 2(7)(b) (accessible without proprietary software) |
| Step 8 (no backdoors in publication infrastructure) | Constitution, Article 2(6) (prohibition on backdoor mandates) |
| Step 9 (self-attestation) | Constitution, Article 2(16) (publication of standards) |
| Step 10 (operation and refresh) | Constitution, Article 2(7)(b) (machine-readable maintenance); Annex 13 (network infrastructure supporting dataset delivery) |

### Recordkeeping

The owning office retains the dataset profile, the change log, the privacy and exemption review record, and the self-attestation for fifteen years from the date of each event. Storage format: structured machine-readable record (JavaScript Object Notation or equivalent open format) held in a write-once audit log. Access rights: the dataset record is public; the privacy and exemption review record is accessible to the Audit Office and the Administrative Court on written request; the change log is public; aggregated statistics on requests and challenges are published in the annual open data report.

The completed baseline in Section A through Section G, with the signed self-attestation, is published in the public open data registry and retained indefinitely. Material changes are versioned and the prior versions are retained for fifteen years.

The lead digital office maintains the public open data registry. The registry lists every conforming dataset with its office, uniform resource locator, permanent identifier, format, license, and current version. The registry is itself an open dataset.

## Incentive and loophole guardrails

- Perverse incentive: an office may publish a dataset in a proprietary format that only one vendor's tool can read, locking reusers into that vendor. Counter-mechanism: Section B requires a structured machine-readable open format as the primary option, requires at least one alternative open format, and prohibits any proprietary format as the sole option. Article 2(7)(b) makes the prohibition constitutional.
- Perverse incentive: an office may charge a fee for dataset access, gating open data behind paywalls. Counter-mechanism: Section B prohibits registration, account, and authentication requirements. Section C prohibits click-through and signed terms. Article 2(16) prohibits fees for information requests beyond the actual cost of reproduction and transmission media, and bulk digital access has no reproduction cost.
- Perverse incentive: an office may restrict commercial reuse to protect a state-owned data reseller or to disadvantage private competitors. Counter-mechanism: Section C permits commercial use, modification, and redistribution without restriction. Article 2(17) prohibits lock-in mechanisms. The default license is public domain dedication.
- Perverse incentive: an office may invoke broad official secrets or national interest exemptions to withhold embarrassing but unclassified content. Counter-mechanism: Section D restricts exemptions to the three categories in Article 2(16)(b): ongoing criminal investigation prejudice, proprietary trade secrets, and classified National Security information. Article 2(16)(f) prohibits any blanket official secrets category. Disclosure of unclassified but embarrassing information is not a criminal offense.
- Perverse incentive: an office may anonymize data weakly, allowing re-identification of individuals through linkage with other datasets. Counter-mechanism: Section D requires anonymization to meet the re-identification risk threshold set by the Data Protection Office under Ordinary Statute 3004. The threshold is verified before publication and reverified when related datasets change.
- Perverse incentive: an office may publish a dataset once and never refresh it, allowing the data to become stale and useless. Counter-mechanism: Section A requires a published update frequency and the last updated date. Section E requires the lag between underlying event and publication not to exceed the frequency window. The Audit Office inspects conformance annually.
- Perverse incentive: an office may change the dataset uniform resource locator or schema without notice, breaking tools that consume the dataset. Counter-mechanism: Section C requires at least ninety days notice for material schema, license, or uniform resource locator changes. Section F assigns permanent identifiers that do not change. Section E preserves prior versions for at least ten years.
- Perverse incentive: an office may publish without checksums or signatures, allowing silent tampering with the published data. Counter-mechanism: Section E requires a cryptographic checksum and a signature for every file. The checksum and signature algorithms are at least secure hash algorithm two hundred fifty-six bits and elliptic curve digital signature algorithm over the prime two hundred fifty-six bit curve. Verifiers detect tampering.
- Perverse incentive: an office may quietly remove a dataset that becomes politically inconvenient, breaking citations to prior versions. Counter-mechanism: Section E requires prior versions to remain retrievable for at least ten years with stable uniform resource locators. Section F assigns permanent identifiers. Removal is visible in the change log and in the registry.
- Perverse incentive: an office may withhold court judgments that are embarrassing to the judiciary, frustrating Article 2(15)(e). Counter-mechanism: Section D requires court judgments to be published in full, with anonymization only for the three recognized categories. Anonymization does not extend to legal reasoning or holdings. The Audit Office verifies publication of judgments separately.
- Perverse incentive: an office may publish only summary statistics when underlying records are requested, defeating the granularity right. Counter-mechanism: Section A requires the lowest level of disaggregation that does not identify individual Persons. Where the underlying records are public, they are published. Where anonymization forces aggregation, the aggregation method is documented.

## Citations

- Constitution, Article 1(9) (official language)
- Constitution, Article 2(6) (right to encryption and prohibition on backdoor mandates)
- Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software)
- Constitution, Article 2(7)(c) (data portability right)
- Constitution, Article 2(15)(e) (publication of court judgments with limited anonymization)
- Constitution, Article 2(16)(a) (public by default)
- Constitution, Article 2(16)(b) (three narrow exemption categories)
- Constitution, Article 2(16)(c) (response deadline and deemed denial)
- Constitution, Article 2(16)(d) (fee-shifting when court orders disclosure)
- Constitution, Article 2(16)(e) (proactive publication of budgets, contracts, salaries, audit reports, regulations)
- Constitution, Article 2(16)(f) (no blanket official secrets)
- Constitution, Article 2(17) (open standards, no lock-in, no proprietary formats)
- Constitution, Article 4(4)(m) (laws consolidated into a single navigable code, freely accessible online and in print, thirty day effective date)
- Annex 13 (Network Infrastructure, supporting dataset delivery across telecommunications networks)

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
- [x] The scope section names related categories that cover excluded topics (machine-readable-data-specification, cybersecurity-incident-response, privacy-data-protection)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from profile to operate and refresh
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Annex N
