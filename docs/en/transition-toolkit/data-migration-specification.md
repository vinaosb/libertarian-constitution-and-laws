# Data migration specification

**Category**: transition-toolkit
**Governing provisions**: Constitution, Article 2(7); Constitution, Article 12
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This specification governs the migration of data, records, and information systems from predecessor government institutions to the institutions established under the new framework, including institutions created by the transition provisions of Constitution, Article 12 and the systems handed to a private acquirer when an asset is privatized. It applies the digital rights and machine-readable government data requirements of Constitution, Article 2(7) to the transition context. It covers data inventory, classification, extraction, transformation, validation, loading, retention, and publication. It does not cover the transaction process for the asset that produces the data (use the privatization-execution-checklist), the personnel movement (use the personnel-transition-matrix), or the ongoing data protection regime after migration (use the privacy-data-protection toolkit). The boundary is the data: this specification governs the lawful, complete, and verifiable movement of government information during transition.

## Toolkit structure

### Purpose of this instrument

This specification converts the digital rights guarantees in Constitution, Article 2(7) and the transition authority of Article 12 into a sequenced, auditable data migration workflow. It corresponds to the systems phase that runs alongside the privatization, legal reception, and personnel phases of the country adoption path. Every migration produces a verified record that supports the post-transition audit trail and the transparency publication required by Constitution, Article 2(16).

### When to use

The Data Migration Lead invokes this specification when: (a) a predecessor institution's systems must be moved to a successor institution, (b) a privatization transaction under the privatization-execution-checklist transfers operational data to the acquirer on the Transfer Date, (c) a function is wound down and its records must be retained in the transition archive, or (d) a Person exercises the data portability right under Constitution, Article 2(7)(c) during transition. Before invoking the specification, the adopting country must have the transition commission seated under Article 12(4), the machine-readable standards referenced in Article 2(7)(b) adopted by statute, and the data classification scheme described below. The specification applies from the asset identification stage of the privatization execution checklist through the close of the post-closing covenant period.

### The instrument itself

The specification has six components: data inventory and classification, source system documentation, extraction and transformation rules, validation gates, loading and cutover, and retention and publication.

**Component 1. Data inventory and classification**

Every dataset in scope is inventoried and classified before extraction. The classification determines how each dataset is treated.

| Classification | Description | Default treatment |
|---|---|---|
| Public by default | Government information subject to the transparency default of Constitution, Article 2(16) | Migrated and published in machine-readable form under Constitution, Article 2(7)(b) |
| Personal data | Information identifying a Person, subject to the data portability right in Constitution, Article 2(7)(c) | Migrated with consent or lawful basis, with access controls, with portability on request |
| Confidential under narrow exemption | Information meeting one of the exemptions in Constitution, Article 2(16)(b): ongoing criminal investigation, trade secret, or National Security under the intelligence annex | Migrated with redaction of exempt content and publication of the remainder |
| Encrypted or key-protected | Information protected by encryption under Constitution, Article 2(6) | Migrated with the encryption intact, no compelled key disclosure |
| Legacy archival | Records of historical value that have reached the archival retention threshold | Migrated to the transition archive for permanent retention |
| Subject to disposal | Records past their retention period and not subject to a litigation hold or audit hold | Disposed of only after the Audit Office certifies that no hold applies |

**Component 2. Source system documentation**

For each source system, the Data Migration Lead produces a source system profile containing the following fields.

- System identifier and name.
- Owning institution.
- Hardware platform and operating system, where applicable.
- Software stack, including database engine, application layer, and known dependencies.
- Data model: schema, table list, field list with data types, and entity-relationship summary.
- Record count by table, sampled at the inventory date.
- Volume estimate at the migration date.
- Known data quality issues, with severity rating.
- Integration points with other systems, in and out.
- Backup and recovery posture.
- Legal hold or audit hold status.
- Decommissioning plan after migration.

**Component 3. Extraction and transformation rules**

For each field migrated, the transformation rule is documented.

- Source field, source type, source constraints.
- Target field, target type, target constraints.
- Transformation: direct copy, type cast, unit conversion, code mapping, redaction, hash, or encrypt.
- Default value on missing or invalid source data, with logging.
- Validation rule applied at extraction (range, format, referential integrity).
- Reconciliation rule for record counts and checksums between source and target.

**Component 4. Validation gates**

The migration passes four validation gates before cutover. Each gate produces a report retained in the transition archive.

| Gate | Test | Pass threshold |
|---|---|---|
| G1. Structural | Schema match, field count, type match | One hundred percent |
| G2. Volume | Record count match, byte count match within tolerance | One hundred percent of record count, plus or minus [TO BE DETERMINED BY ADOPTING COUNTRY] percent byte tolerance |
| G3. Content | Sample-based field-by-field comparison, sampled at no less than [TO BE DETERMINED BY ADOPTING COUNTRY] percent | Match rate no less than [TO BE DETERMINED BY ADOPTING COUNTRY] percent on sampled fields |
| G4. Referential | Foreign key integrity, orphan check, duplicate check | One hundred percent on declared foreign keys |

A gate that fails is referred for correction. The cutover does not proceed until all four gates pass.

**Component 5. Loading and cutover**

The cutover is executed under a written cutover plan with the following sections.

1. Cutover window: start, end, and rollback deadline.
2. Pre-cutover freeze: a read-only period on the source system, of length proportional to the data volume.
3. Final extraction and load.
4. Final validation gates G1 through G4.
5. User acceptance sign-off by the receiving institution.
6. Publication of the migrated public-by-default datasets under Constitution, Article 2(7)(b) and Article 2(16).
7. Decommissioning of the source system under a separate retention schedule.
8. Rollback procedure if a defect is discovered within the rollback window.

**Component 6. Retention and publication**

After cutover, each dataset is retained and published as follows.

- Public-by-default datasets: retained permanently, published in machine-readable form within fifteen days of cutover, accessible without proprietary software per Constitution, Article 2(7)(b).
- Personal data: retained for the period stated in the applicable retention schedule, accessible to the data subject on request under Constitution, Article 2(7)(c), portability enabled.
- Confidential under narrow exemption: retained for the period stated in the applicable retention schedule, redacted content withheld with the legal basis recorded per Constitution, Article 2(16)(b), remainder published.
- Encrypted or key-protected: retained with the encryption intact, key held by the controller under Constitution, Article 2(6), no compelled disclosure.
- Legacy archival: transferred to the transition archive for permanent retention, published where not personal and not exempt.
- Subject to disposal: certified for disposal by the Audit Office, disposed of under a documented destruction record, the destruction record itself retained permanently.

### Step-by-step application

1. **Inventory.** The Data Migration Lead inventories every dataset in scope and produces the source system profiles under Component 2.
2. **Classify.** Each dataset is classified under Component 1. The classification record is signed by the Data Migration Lead and the owning institution.
3. **Plan transformation.** For each field migrated, the transformation rule is documented under Component 3.
4. **Test extract.** A test extract is run on a sample. The validation gates G1 through G4 are run on the test extract.
5. **Correct.** Defects from the test extract are corrected. Steps three and four repeat until the test extract passes all four gates.
6. **Plan cutover.** The cutover plan under Component 5 is written, reviewed, and signed.
7. **Freeze.** The source system enters the pre-cutover read-only freeze.
8. **Migrate.** Final extraction, load, and validation are executed under the cutover plan.
9. **Accept.** The receiving institution signs user acceptance.
10. **Publish.** Public-by-default datasets are published within fifteen days of cutover under Constitution, Article 2(7)(b) and Article 2(16).
11. **Decommission.** The source system is decommissioned under its retention schedule. Disposal requires Audit Office certification under Component 1.
12. **Report.** The Data Migration Lead reports the migration outcome to the transition commission, including record counts, gate results, publications, and any rollback events.
13. **Corrective action.** If a defect is discovered within the rollback window, the cutover plan's rollback procedure is invoked. If a defect is discovered after the rollback window, the matter is referred to the Audit Office and, where criminal conduct is alleged, to the prosecutor under Organic Statute 701.

### Citation basis

- Constitution, Article 2(7)(a): digital signatures meeting statutory standards have the same legal effect as handwritten signatures. This grounds the integrity of signed migration records.
- Constitution, Article 2(7)(b): all laws, budgets, contracts, regulations, court judgments, and other government documents shall be maintained in machine-readable, interoperable form accessible without proprietary software. This grounds Component 6's publication requirement and the machine-readable target of all migrations.
- Constitution, Article 2(7)(c): every Person has the right to obtain a copy of all personal data held by any government authority in a structured, commonly used, and machine-readable format, and to transmit that data to another controller without hindrance. This grounds the personal-data portability requirement throughout the specification.
- Constitution, Article 2(6): no Person may be compelled to disclose an encryption key, and no government authority may require backdoors or key escrow. This grounds the treatment of encrypted or key-protected datasets.
- Constitution, Article 2(16): all government information is public by default with narrow exemptions. This grounds the public-by-default classification and the redaction regime for confidential content.
- Constitution, Article 12(4): the transition commission oversees the transition and receives migration outcome reports. This grounds the reporting line.
- Constitution, Article 12(8): mandatory privatization is a principal trigger for transferring operational data to a private acquirer. This grounds the specification's invocation for privatization.
- Constitution, Article 12(3): tiered transition review requires essential operational rules to remain in force for five years. This grounds the retention of operational records during the transition.

### Recordkeeping

- Source system profiles (Component 2): created by the Data Migration Lead, stored in the transition archive, retained for sixty months after decommissioning, published with confidential security details redacted under Constitution, Article 2(16)(b).
- Classification records (step 2): created by the Data Migration Lead and the owning institution, stored in the transition archive, retained for sixty months after cutover, published in summary form.
- Transformation rulebooks (Component 3): created by the Data Migration Lead, stored in the transition archive, retained for sixty months after cutover, published.
- Validation gate reports G1 through G4 (Component 4): created by the Data Migration Lead, stored in the transition archive, retained permanently, published.
- Cutover plan (Component 5): created by the Data Migration Lead, signed by the receiving institution, stored in the transition archive, retained permanently, published with rollback security details redacted where they fall under a narrow exemption.
- User acceptance sign-off (step 9): created by the receiving institution, stored in the transition archive, retained permanently, published.
- Publication records (step 10): created by the Data Migration Lead, stored in the transition archive, retained permanently, published with the datasets they describe.
- Decommissioning records and disposal certificates (step 11): created by the Data Migration Lead and the Audit Office, stored in the transition archive, retained permanently, published.
- Migration outcome reports (step 12): created by the Data Migration Lead, stored in the transition commission archive, retained for the life of the Constitution, published.
- Rollback event records (step 13): created by the Data Migration Lead, stored in the transition archive, retained permanently, published.

## Incentive and loophole guardrails

- **Data destruction to hide prior misconduct**: Component 1 forbids disposal of records subject to a litigation hold or audit hold. The Audit Office certification requirement for disposal under Component 1 and step 11 prevents unilateral destruction. The destruction record is itself retained permanently. This anti-stripping safeguard prevents the most common cover-up pattern in transitions.
- **Selective migration to favor an acquirer**: the inventory in step 1 and the classification record in step 2 cover every dataset, with no exceptions. The validation gates G1 through G4 confirm that what was inventoried is what was migrated. Undisclosed datasets discovered after cutover trigger the rollback procedure if within the window and an Audit Office referral if after.
- **Loss of public-by-default access during migration**: Component 6 requires publication of public-by-default datasets within fifteen days of cutover. The pre-cutover freeze under Component 5 prevents changes to the source during migration that would defeat later publication. Citizens retain the right of access under Constitution, Article 2(16) throughout.
- **Personal data leaked during migration**: personal data is migrated under access controls and is never published. Validation gate G1 confirms that personal-data fields are mapped to access-controlled targets. Loss of personal data triggers the breach notification procedures in the privacy-data-protection toolkit and a prosecutor referral under Organic Statute 701 where criminal conduct is alleged.
- **Encrypted data circumvented by compelled key disclosure**: Constitution, Article 2(6) prohibits compelled key disclosure and prohibited backdoors. Component 1 carries encrypted data through migration with encryption intact. The Data Migration Lead has no authority to demand keys.
- **Proprietary lock-in via migration target format**: Constitution, Article 2(7)(b) requires machine-readable, interoperable formats accessible without proprietary software. Component 6's publication step enforces this requirement. The cutover plan records the target format and its conformance to the statutory standard.
- **Cutover rushed to defeat validation**: the four validation gates must all pass before cutover. The cutover plan in Component 5 records the gate results. A cutover attempted without gate passage is void and triggers Audit Office review.
- **Audit trail defeated by silent rollback**: rollback events are recorded under step 13 and published. The Data Migration Lead has no authority to roll back without a record.
- **Insider asset stripping through theft of customer or operational data**: where data has commercial value (customer lists, operational data of a privatized enterprise), the data is migrated to the acquirer only on the Transfer Date and only against the consideration in the privatization-transaction contract. Early or unauthorized transfer is treated as misappropriation and referred to the prosecutor under Organic Statute 701.

## Citations

- Constitution, Article 2(6) (encryption rights and prohibition of compelled key disclosure)
- Constitution, Article 2(7) (digital rights, machine-readable government data, data portability)
- Constitution, Article 2(16) (transparency, public by default, narrow exemptions)
- Constitution, Article 12 (transition authority)
- Constitution, Article 12(3) (tiered transition review and essential operational rules)
- Constitution, Article 12(4) (transition commission oversight)
- Constitution, Article 12(8) (mandatory privatization as a migration trigger)
- Organic Statute 701 (prosecutor referral for alleged criminal conduct)

## Completeness checklist

- [ ] Title, category, governing provisions, and jurisdiction block present
- [ ] Purpose and scope paragraph completed
- [ ] Purpose of this instrument stated in one or two sentences connected to Annex 14 phase
- [ ] When to use section identifies the triggering event and prerequisite steps
- [ ] The instrument itself is fully provided with all components, tables, gates, and cutover sections
- [ ] All country-specific values marked [TO BE DETERMINED BY ADOPTING COUNTRY]
- [ ] Step-by-step application presents every step with deadlines
- [ ] Citation basis lists every governing provision with a one-line contribution description
- [ ] Recordkeeping lists every generated record with storage, retention, and publication status
- [ ] Incentive and loophole guardrails section addresses at least three risks with counter-mechanisms
- [ ] At least one guardrail addresses anti-asset-stripping or anti-fire-sale undervaluation
- [ ] Citations section lists every referenced provision by exact number
- [ ] No acronyms, no country references, no Latin terms, no em dashes, no en dashes
- [ ] Normal prose used throughout; no operative legal language outside quotation marks
- [ ] Numbers written out as words in narrative text
- [ ] Country-specific blanks marked [TO BE DETERMINED BY ADOPTING COUNTRY]
