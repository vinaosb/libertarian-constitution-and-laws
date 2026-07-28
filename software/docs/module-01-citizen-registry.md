# Module Design Document: Citizen Registry

## Catalog Reference

- **Catalog entry**: software/README.md, Section 4, Domain A (Identity and Civil Registry, Citizen Registry)
- **Legal mandates**: Constitution, Article 2(7)(a) (digital signatures), Article 2(7)(c) (data portability), Article 2(8)(c) (digital identity control), Article 5(8) (border registration), Article 5(11)(i) (civil registration of marriages, births, and deaths), Article 6(25) (no centralized biometric database); Organic Statute 700(3) (voter registration, biometric de-duplication, polling-station verification), Organic Statute 711(3) (individual registration, Population Registry, access restrictions), Organic Statute 711(3)(j) (prohibition on biometric collection at registration)
- **Build priority phase**: Phase One (Day zero to Day ninety)

## Overview

The Citizen Registry is the single source of truth for every person lawfully present in the national territory. It is the spine of the national identity system and the primary person reference for every other government module. Its operational purpose is to register births, marriages, partnerships, and deaths; to assign each registered individual a unique national identifier; to issue digital identity credentials through Keycloak; and to export personal data to the data subject on request. Two distinct user populations interact with it: civil servants who record and verify civil-status events, and citizens who view, correct, and export their own records. The registry deliberately excludes any centralized biometric database. Biometric templates, where an adopting country has issued credentials with embedded templates, live on the credential itself and on a civil-registry store retained solely for de-duplication under strict access controls.

## Architecture

The Citizen Registry sits at the center of the Frappe application suite and is the first custom ERPNext module deployed. Every other government module references the Citizen record as the canonical person link.

- **Platform layer.** The module runs on ERPNext installed on the k0s container platform. All Citizen records are stored in the shared PostgreSQL instance with the PostGIS extension enabled for any spatial attributes (birth location polygon, residential address geocoding). Keycloak is the identity provider. ERPNext authenticates through Keycloak via OpenID Connect, and every citizen-facing portal session is a Keycloak session. Press manages the registry as an isolated Frappe site, sharing the PostgreSQL database with other departmental sites through Frappe multi-tenancy. Wazuh monitors access events.
- **Framework layer.** The module extends the Frappe Framework through DocTypes for each civil-status record type, a workflow for each lifecycle event, role-based access control mapped to Keycloak groups, and Frappe's native representational state transfer application programming interface exposed for machine-readable access as required by Constitution, Article 2(7)(b). Print Designer produces the printable certificates. Frappe Drive stores the source documents (parental identity proofs, medical death certificates) attached to each record.
- **Integration layer.** The registry feeds voter eligibility data to the Electoral Commission (Decidim and the Electoral Commission's own systems), identity references to every other ERPNext module (Tax, Property, Court, Pension, Healthcare, Police, Prison, Military, Customs, Procurement), and structured personal-data exports directly to the citizen through the portal. It consumes judicial orders from the Court Case Management module when a court orders a record correction, name change, or death registration contested by next of kin.

Data flows inward at registration (civil servant enters a birth, marriage, or death), flows outward continuously (every other module reads the Citizen record by national identifier), and flows outward on request (data export per Article 2(7)(c)). The registry holds the master record. Downstream modules hold foreign-key references and never duplicate personal data, which is what makes a single correction propagate everywhere.

## Data Model

The catalog lists seven DocTypes. The four below have non-obvious behavior or carry distinct legal significance.

### Citizen

- **Purpose**: The canonical record for one registered individual. Every other module's foreign key points here.
- **Key fields**:
  - `national_identifier` (Data, unique, indexed): the unique identification number assigned under Organic Statute 711(3)(b). Used exclusively for the purposes enumerated in that subsection and the tax statutes. Must not be displayed, disclosed, or carried as a condition of movement, employment, or commerce per Organic Statute 711(3)(b).
  - `full_legal_name` (Data): name as recorded at registration or as corrected by court order.
  - `date_of_birth` (Date): sourced from the linked Birth Record where one exists.
  - `citizenship_status` (Select: Citizen, permanent resident, lawful temporary resident): per Organic Statute 711(3)(c)(3).
  - `residential_address` (Data, geocoded to PostGIS point): change must be notified within thirty days per Organic Statute 711(3)(d).
  - `digital_identity_credential_ref` (Link to Keycloak subject identifier): the binding between the Citizen record and the Keycloak account that authenticates the citizen across all government systems. The credential itself is governed by Constitution, Article 2(8)(c).
  - `digital_signature_certificate_ref` (Data): reference to the public-key certificate used to verify that citizen's digital signatures under Constitution, Article 2(7)(a).
  - `biometric_template_hash` (Data, encrypted at rest, restricted field): a salted hash of the biometric template retained solely for de-duplication under Organic Statute 700(3)(f) and Organic Statute 700(6)(f). The plaintext template is not stored here. The original template is embedded in the credential and is not queryable centrally. This implements the prohibition on a centralized biometric database in Constitution, Article 6(25).
  - `voter_registration_ref` (Link to Voter Registration): auto-populated at the age of majority per Organic Statute 700(3)(c).
  - `status` (Select: active, archival, deceased): drives the ninety-day archival deletion schedule in Organic Statute 711(3)(m) and the death-handling workflow.
- **Permissions**:
  - The registered individual may read their own full record through the citizen portal and request corrections.
  - Civil registry officials (Keycloak group `civil_registry_clerk`) may create, read, and update records within their assigned region.
  - The civil registry supervisor (Keycloak group `civil_registry_supervisor`) may approve corrections and revocations.
  - Government entities specifically authorized by statute (Organic Statute 711(3)(i)) may read a defined subset of fields through a scoped application programming interface. Courts may read any field pursuant to judicial order.
  - Military, intelligence, and law enforcement entities have no access to Population Registry functions per Organic Statute 711(3)(n). This is enforced at the Keycloak group level by excluding those groups from the module's roles.
  - The `biometric_template_hash` field has additional field-level permission restricting reads to civil registry supervisors and to the de-duplication job's service account.
- **Workflow states**: `draft` (created by clerk, awaiting supporting documents) to `verified` (supervisor confirmed supporting documents) to `active` (live record). `active` transitions to `archival` upon loss of lawful residence (Organic Statute 711(3)(m)) or to `deceased` upon death registration. `archival` records are permanently deleted five years after the archival transition.

### Identity Credential

- **Purpose**: Tracks the lifecycle of each digital identity credential issued to a citizen. One citizen may hold multiple credentials over time (renewal, revocation, reissue).
- **Key fields**:
  - `citizen_ref` (Link to Citizen): the credential holder.
  - `keycloak_subject_id` (Data, unique): the identifier Keycloak uses to bind the credential to an authentication subject.
  - `credential_type` (Select: standard, voter_pre_validated): a standard credential is issued at registration. A voter pre-validated credential is issued after in-person pre-validation under Organic Statute 700(6)(f) and carries an embedded cryptographic voting token.
  - `embedded_biometric_template` (Small Text, encrypted, never exposed through the application programming interface): the template embedded on the physical or digital credential for local polling-station verification under Organic Statute 700(3)(f) and Organic Statute 700(6)(f). This template is queried only by the credential itself during local verification. It is never queried by any central service.
  - `issued_date`, `expiration_date` (Date): voter pre-validated credentials follow the ten-year cycle in Organic Statute 700(6)(f).
  - `status` (Select: active, revoked, expired): drives authentication behavior in Keycloak.
  - `revocation_reason` (Data, required on transition to `revoked`): court order, reported theft, or death registration.
- **Permissions**: The citizen may read their own credential's status and expiration. Civil registry clerks may issue and renew. Only supervisors may revoke. Keycloak reads credential status through a scoped service account to enable or disable authentication.
- **Workflow states**: `requested` to `issued` (Keycloak subject created, credential delivered) to `active`. `active` transitions to `revoked` (with reason) or `expired` (automatic at `expiration_date`).

### Birth Record

- **Purpose**: Civil registration of a birth under Constitution, Article 5(11)(i). Serves as the source of truth for date of birth, parentage, and citizenship status at birth. Triggers Voter Registration at the age of majority.
- **Key fields**:
  - `citizen_ref` (Link to Citizen): the record created for the newborn.
  - `date_of_birth` (Date), `location_of_birth` (Geolocation via PostGIS), `registration_date` (Date).
  - `parent_one_ref`, `parent_two_ref` (Link to Citizen): both parents where recorded.
  - `certificate_number` (Data, unique): anti-forgery sequential number generated by Print Designer.
  - `supporting_documents` (Attach): parental identity proofs.
- **Permissions**: Clerks create and read. Supervisors amend only by court order. The registered individual may read their own Birth Record for life.
- **Workflow states**: `draft` to `registered` (within the statutory deadline set by regulation) to `certified` (certificate printed and signed). No transition backward; corrections require a new Birth Record Correction record linked to a court order.

### Biometric Template Store

- **Purpose**: Holds biometric templates for the sole purpose of de-duplication as authorized by Organic Statute 700(3)(f) and Organic Statute 700(6)(f). This is the only place in the system where biometric templates are retained centrally, and only as hashes for matching.
- **Key fields**:
  - `citizen_ref` (Link to Citizen): the citizen whose template was captured for de-duplication.
  - `template_hash` (Data, encrypted, salted): the one-way salted hash of the captured template. The raw biometric image is never stored.
  - `capture_purpose` (Select: voter_registration_dedup, voter_prevalidation_dedup): strictly limited to the two statutory purposes.
  - `capture_date` (Date).
  - `access_log` (Long Text, append-only): every read of this record, including reader identity, timestamp, and purpose, is appended. Implements the access-logging requirement implied by the strict access controls in Organic Statute 700(3)(f) and Article 6(25).
- **Permissions**: Field-level access restricted to civil registry supervisors and the de-duplication service account. No other role, including system administrators, can read `template_hash` or `access_log`. Law enforcement, military, and intelligence have no access, implementing Organic Statute 711(3)(n) and Article 6(25)'s prohibition on a centralized biometric database.
- **Workflow states**: `captured` (template hashed and stored after de-duplication match returned negative or after a duplicate resolution) to `purged` (automatically purged on a schedule set by regulation). There is no `active` query path from any polling station or external system.

## Workflows

### Birth Registration

1. **Trigger**: A parent, medical facility, or designated registrar submits a birth notification with supporting documents within the statutory deadline set by regulation under Constitution, Article 5(11)(i).
2. **Steps**:
   1. Civil registry clerk receives the notification and supporting documents through the portal or at a registry office.
   2. Clerk verifies parent identity by checking the linked Citizen records or, for first-time parents, by triggering individual registration under Organic Statute 711(3).
   3. Clerk creates a Birth Record in `draft` state with parent references, date, and location of birth.
   4. Clerk creates a Citizen record in `draft` state for the newborn, populating `date_of_birth` and `citizenship_status` from the Birth Record.
   5. Supervisor reviews and transitions both records to `registered` and `verified` respectively.
   6. Print Designer generates the birth certificate with sequential numbering and cryptographic signing.
   7. The system schedules a background job to trigger Voter Registration on the citizen's eighteenth birthday per Organic Statute 700(3)(c).
3. **Legal basis**: Constitution, Article 5(11)(i) (civil registration of births); Organic Statute 711(3) (individual registration, unique identifier assignment).
4. **Edge cases**:
   - Foundlings with no known parentage: a Birth Record is created with parent fields left null. Citizenship status defaults to Citizen until evidence otherwise is established by court order.
   - Home births without medical certification: a designated registrar's attestation substitutes for the medical certificate. The Birth Record is flagged for supervisor review.
   - Late registration past the statutory deadline: registration proceeds without penalty per Organic Statute 711(3)(l). The late registration flag is retained for audit.

### Credential Issuance and Revocation

1. **Trigger**: A citizen requests a digital identity credential at registration, requests renewal before expiration, or a supervisor initiates revocation upon court order, reported theft, or death.
2. **Steps**:
   1. Citizen authenticates to the portal (for renewal) or appears at a registry office (for first issuance).
   2. Clerk or the portal initiates a credential request, creating an Identity Credential record in `requested` state.
   3. The module calls the Keycloak administrative application programming interface to create a Keycloak subject and bind it to the Citizen record's `digital_identity_credential_ref`.
   4. For voter pre-validation credentials under Organic Statute 700(6)(f), the citizen appears in person at a designated Electoral Commission office or accredited facility. The clerk captures biometric data for de-duplication only. The captured template is hashed and written to the Biometric Template Store. The original template is embedded in the credential and never stored centrally in plaintext.
   5. The de-duplication job runs the new template hash against existing hashes. If a match is found, the workflow suspends and routes to a supervisor for manual duplicate resolution before the credential is issued.
   6. On successful issuance, the Identity Credential transitions to `active`. Keycloak enables authentication for the subject.
   7. Revocation: a supervisor transitions the credential to `revoked` with a reason. The module calls Keycloak to disable the subject. If the reason is death, the linked Citizen record transitions to `deceased` and all linked Voter Registrations are removed per Organic Statute 700(3)(e).
3. **Legal basis**: Constitution, Article 2(8)(c) (digital identity control); Organic Statute 700(6)(f) (in-person pre-validation, ten-year cycle); Organic Statute 711(3)(h) (registration confirmation).
4. **Edge cases**:
   - Reported theft of a credential: the supervisor revokes immediately on citizen report. A reissue requires fresh in-person verification. The revocation reason is retained for audit.
   - Court-ordered revocation: a court issues an order revoking a credential (for example, upon a finding of fraud in the registration process). The Court Case Management module issues the order. The registry revokes the credential and records the court order reference in the audit trail. Voter Registration removal remains governed by Organic Statute 700(3)(e), which permits removal only upon death, loss of citizenship, or written request; a criminal conviction does not, by itself, remove a Citizen from the voter roll.
   - Keycloak subject deletion: revocation disables the subject but does not delete it, preserving the audit trail. Deletion of the Keycloak subject happens only when the Citizen record transitions to `deceased` and the statutory archival period expires.

### Polling-Station Identity Verification

1. **Trigger**: A voter presents themselves at a polling station and presents a national identity credential.
2. **Steps**:
   1. The polling station verifier reads the credential using a local reader.
   2. The reader performs a local one-to-one match between the captured biometric and the template embedded on the credential itself.
    3. No query is made to any central database. The Biometric Template Store is not consulted. The Citizen record is not consulted for biometric data. This implements the local-only verification requirement in Organic Statute 700(3)(f) and the prohibition on centralized biometric queries in Constitution, Article 6(25).
    4. On a positive local match, the verifier confirms the voter's name against the polling-station voter roll (a snapshot provided by the Electoral Commission).
    5. The voter casts a ballot. Indelible ink is applied per Organic Statute 700(5)(f).
 3. **Legal basis**: Organic Statute 700(3)(f) (local-only biometric verification at the polling station); Organic Statute 700(5)(f) (indelible ink requirement); Constitution, Article 6(25) (no centralized biometric database).
4. **Edge cases**:
   - Credential lost or damaged before polling day: the voter may cast a provisional paper ballot per Organic Statute 700(6)(c). The provisional ballot is counted after manual identity verification against the Birth Record and other civil-registry evidence.
   - Local reader failure: the polling station falls back to manual verification against the voter roll and supporting identity documents. Biometric verification is permitted, not required, under Organic Statute 700(3)(f).
   - Biometric mismatch on a working credential: the voter is offered a provisional ballot. The mismatch is logged for post-election review by the Electoral Commission. The credential is not automatically revoked on the strength of a single mismatch.

### Data Export Request

1. **Trigger**: A citizen requests a structured machine-readable copy of all personal data held by the registry, per Constitution, Article 2(7)(c).
2. **Steps**:
   1. Citizen authenticates to the portal and submits a data export request.
   2. The module assembles a structured export (JavaScript Object Notation by default, Comma-Separated Values on request) containing the Citizen record, all linked Birth, Marriage, Partnership, Death, Border Registration, Identity Credential, and Voter Registration records, and an access log summary for the requesting citizen's records.
   3. The Biometric Template Store entry is excluded from the export. The template hash is not personal data in the sense of Article 2(7)(c) because it is not intelligible to the data subject, and exporting it would expose the de-duplication mechanism. The citizen receives a notice that biometric data was processed solely for de-duplication and is retained under strict access controls.
   4. The export is delivered through the portal with a signed delivery receipt.
3. **Legal basis**: Constitution, Article 2(7)(c) (data portability); Organic Statute 711(3)(e) (data protection under Ordinary Statute 3004).
4. **Edge cases**:
   - Export request from an unauthorized party: denied. The access log records the attempt.
   - Export of a deceased citizen's records: available to the executor of the estate upon presentation of a court-issued grant of representation, for a period not exceeding the statutory archival retention.

## Integration Points

- **Electoral Commission and Decidim**: The registry pushes voter eligibility data (citizen identifier, electoral district derived from residential address, registration status) to the Electoral Commission daily and on every change. The push triggers automatic voter registration at the age of majority per Organic Statute 700(3)(c). Decidim receives the same eligibility feed for referendum voting. The registry never receives ballot choices back. Data flows one way: registry to Electoral Commission.
- **Tax authority (Tax and Revenue module)**: Reads the Citizen record by national identifier to validate filer identity. The national identifier is used exclusively for the purposes authorized in Organic Statute 711(3)(b) and the tax statutes.
- **Court Case Management module**: Courts issue orders that the registry must execute: record corrections, name changes, court-ordered death registrations, and revocation of voting rights upon certain convictions under Constitution, Article 2(1)(i). Orders flow inbound. The registry records execution in its audit log.
- **Property and Land Administration module**: Reads the Citizen record to validate property title holders. The Property module holds a foreign key to Citizen, never a duplicate of personal data.
- **Police Records Management, Prison Labor Management, Military Service Tracking**: These modules read the Citizen record under the restrictions in Organic Statute 711(3)(i) and (n). The Population Registry function is never delegated to these entities. They receive a defined subset of fields through a scoped application programming interface and never receive biometric data of any kind.
- **Keycloak**: The registry calls the Keycloak administrative application programming interface to create, enable, and disable authentication subjects bound to Citizen records. Keycloak also serves as the public-key distribution point for any citizen digital signature certificate, supporting Constitution, Article 2(7)(a).
- **Print Designer**: Generates printable birth, marriage, partnership, and death certificates with sequential numbering and cryptographic signing.
- **Audit log**: Every create, read, update, and delete on every DocType is logged with timestamp, user identity (from Keycloak), action, field changed, previous value, and new value. Reads of the Biometric Template Store append to that record's `access_log` in addition to the global audit log. The audit log is itself a Frappe DocType, queryable and exportable, satisfying Constitution, Article 2(16). Wazuh consumes the audit log stream for security monitoring.

## Security Considerations

- **Data classification**:
  - Citizen records are personal data protected under Ordinary Statute 3004 (Data Protection and Privacy Act). Access requires consent or another lawful basis specified in that statute.
  - Biometric data is sensitive personal data. The Biometric Template Store is field-level encrypted and role-restricted. The strict access controls required by Organic Statute 700(3)(f) and Article 6(25) are implemented as a separate role not assignable to any law enforcement, military, or intelligence group.
  - Birth, marriage, partnership, and death records are personal data with the same protection.
  - The audit log is itself a government record subject to proactive publication in aggregate, but individual access entries revealing who queried what are restricted to the Audit Office and the Fiscal Council for oversight.
- **Access control**: All permissions are role-based and assigned through Keycloak group membership. The four primary roles are `citizen_self` (read and export own records, request corrections), `civil_registry_clerk` (create and update within assigned region), `civil_registry_supervisor` (approve corrections, revoke credentials, read biometric hashes), and `statutory_consumer` (a scoped application-programming-interface-only role for other modules reading defined subsets). The `statutory_consumer` role is further subdivided by consuming module so that, for example, the Tax module cannot read fields the Property module can read unless both are statutorily entitled. No administrator role has access to biometric data.
- **Audit requirements**: Constitution, Article 2(16) requires proactive publication of government information, which the registry supports through aggregate statistics published to CKAN. Ordinary Statute 3004 requires logging of all processing of personal data. Organic Statute 700(3)(f) requires strict access controls on biometric data. Organic Statute 711(3)(i) restricts access to individual records. Every read of a Citizen record is logged with reader identity, timestamp, and purpose. Every read of a Biometric Template Store record is additionally appended to that record's `access_log`. The Audit Office has standing read access to the audit log for oversight.

## Deployment Notes

- **Database**: The module uses the shared PostgreSQL instance with the PostGIS extension enabled. The `biometric_template_hash` and `embedded_biometric_template` fields are encrypted at rest using PostgreSQL's `pgcrypto` extension, with keys managed outside the database in a hardware security module or equivalent. No special schema changes beyond standard Frappe DocType tables are required. Indexes on `national_identifier`, `keycloak_subject_id`, and `template_hash` are mandatory for query performance and for the de-duplication job.
- **Configuration**: Key configuration values that affect behavior:
  - The statutory deadline for birth registration, set by regulation, drives the late-registration flag.
  - The archival deletion period for non-citizens who cease lawful residence (five years after removal per Organic Statute 711(3)(m)) drives a scheduled purge job.
  - The ten-year voter credential cycle (Organic Statute 700(6)(f)) drives credential expiration and renewal reminders.
  - The de-duplication match threshold for biometric hashes is set by regulation. The threshold trades false positives (which delay credential issuance and trigger manual review) against false negatives (which let duplicates through). The threshold is reviewable by the Electoral Commission.
- **Performance**: The Citizen table is the largest in the system and the most queried. Every other module joins to it. Performance considerations for large datasets include partitioning the Citizen table by registration region for query locality, keeping the `national_identifier` index in memory at all times, and running the de-duplication job as a nightly batch rather than inline at registration to avoid latency on the citizen-facing portal. The polling-station verification path is deliberately local-only and never touches the central database, so polling-day load does not affect registry performance.

## Edge Cases

1. **Duplicate national identifier detection at registration**: The unique constraint on `national_identifier` rejects the insert. The clerk is prompted to verify whether the citizen is already registered. If the existing record is in `draft` state and never completed, the supervisor may merge the drafts. If the existing record is `active`, the new registration is rejected and the citizen is directed to the existing record.
2. **Biometric de-duplication match during voter pre-validation**: The de-duplication job returns a positive match against an existing hash. The workflow suspends issuance. A supervisor reviews both Citizen records. If they are the same person, the duplicate registration is voided and the original credential is retained. If they are different persons with similar biometrics (a false positive), the supervisor overrides the match, records the override reason in the audit log, and issuance proceeds. If the match indicates attempted fraud, the supervisor refers the case to the Electoral Commission and, where fraud is evident, to the police under the criminal code.
3. **Court-ordered record correction**: A court issues an order correcting a Birth Record (for example, parentage established by deoxyribonucleic acid evidence years later). The registry does not overwrite the original record. It creates a Birth Record Correction record linked to the court order, and the Citizen record reflects the corrected values with a pointer to the correction. The original Birth Record is retained unaltered for audit, satisfying the immutability principle in the design rules.
4. **Death registration contested by next of kin**: A Death Record is filed with medical certification. A next of kin contests the death (for example, a missing-person case where a body was not recovered). The Death Record is held in `contested` state. A court order is required to finalize or to void the record. While contested, the Citizen record remains `active` for purposes that do not depend on vital status, and Voter Registration is not removed.
5. **Loss of lawful residence by a non-citizen**: The Citizen record transitions to `archival` within ninety days per Organic Statute 711(3)(m). The archival record is retained for five years and then permanently deleted. During the archival period, the record is queryable only by the Audit Office and by court order. Linked Voter Registrations are removed immediately on transition to `archival` because voter eligibility depends on citizenship and residence.
6. **Compulsion attempt against registry staff**: Organic Statute 711(3)(n) forbids delegating Population Registry functions to military, intelligence, or law enforcement entities. Any attempt by such an entity to coerce access is logged and reported to the Ombudsman through Frappe Helpdesk as a restricted-access ticket type per Statute 7001, Section 9(g). The registry design enforces this at the Keycloak group level: those groups are not members of any registry role, and field-level permissions on biometric data deny them by default.

## Legal Mandate Traceability

| Feature | Legal Provision | Description |
|---|---|---|
| Unique national identifier assignment | Organic Statute 711(3)(b) | Each registered individual receives a unique identification number used only for the purposes enumerated in the statute and the tax statutes. |
| Prohibition on biometric collection at registration | Organic Statute 711(3)(j) | No biometric data is collected or stored as part of individual registration. Biometric capture occurs only at voter pre-validation under Organic Statute 700(6)(f). |
| Automatic voter registration at age of majority | Organic Statute 700(3)(c); Constitution, Article 3 | A scheduled background job creates the Voter Registration record on the citizen's eighteenth birthday using civil-registry data. |
| Biometric de-duplication for the voter roll | Organic Statute 700(3)(f) | Biometric data is captured solely for detecting duplicate registrations, retained as hashes in the Biometric Template Store under strict access controls, and never retained in the active voter roll. |
| Local-only polling-station biometric verification | Organic Statute 700(3)(f); Constitution, Article 6(25) | Verification at the polling station matches the captured biometric against the template embedded in the credential. No central database is queried. |
| Prohibition on a centralized biometric database | Constitution, Article 6(25) | No single database aggregates biometric data for general query. The Biometric Template Store holds hashes solely for de-duplication and is access-logged and role-restricted. |
| Digital identity control | Constitution, Article 2(8)(c) | The government may assign a digital identity credential only as authorized by statute. A citizen cannot be required to use it to access private services or to exercise constitutional rights. |
| Digital signature equivalence | Constitution, Article 2(7)(a) | The Citizen record carries a digital signature certificate reference. Signatures verified against that certificate have the same legal effect as handwritten signatures. |
| Data portability export | Constitution, Article 2(7)(c) | A citizen may request and receive a structured machine-readable copy of all personal data held by the registry. |
| Machine-readable application programming interface | Constitution, Article 2(7)(b) | Every public view has a parallel structured data endpoint. The registry exposes its data through the Frappe representational state transfer application programming interface. |
| Civil registration of births, marriages, deaths | Constitution, Article 5(11)(i) | The registry records births, marriages, partnerships, and deaths as administrative records. |
| Border registration prerequisite | Constitution, Article 5(8) | Registration with the Republic is a prerequisite for employment, property acquisition, and participation in statutory programs, though not a condition of entry. |
| Access restriction to individual records | Organic Statute 711(3)(i) | The registry is not publicly accessible. Access is restricted to the registered individual, statutorily authorized government entities, and courts pursuant to judicial order. |
| Prohibition on delegation to security entities | Organic Statute 711(3)(n) | No function of the registry is delegated to military, intelligence, or law enforcement entities. Enforced at the Keycloak group level. |
| Archival deletion for non-citizens | Organic Statute 711(3)(m) | A non-citizen who ceases lawful residence is removed from the active registry within ninety days, with the record retained in archival status for five years before permanent deletion. |
| Data protection compliance | Organic Statute 711(3)(e); Ordinary Statute 3004 | All personal data is subject to the Data Protection and Privacy Act. Retention periods and access controls follow that statute. |
| Voter credential ten-year cycle and pre-validation | Organic Statute 700(6)(f) | A voter pre-validated credential follows a ten-year cycle, requires in-person pre-validation once per cycle, and carries an embedded non-exportable cryptographic voting token. |
| In-person pre-validation biometric capture | Organic Statute 700(6)(f) | Biometric data captured at pre-validation is retained solely by the civil registry under strict access controls consistent with Article 6(25). |
| Removal from voter roll on death | Organic Statute 700(3)(e) | On death registration, the linked Voter Registration is removed. No voter is removed except on death, loss of citizenship, or written request. |
| Indelible ink at the polling station | Organic Statute 700(5)(f) | Applied after the voter casts a ballot, independent of biometric verification, as a physical anti-double-voting measure. |
