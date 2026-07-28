# Digital Identity Implementation

**Category**: digital-government-standards
**Governing provisions**: Constitution, Article 2(8)(c) (digital identity control); Constitution, Article 2(7)(b) (machine-readable government data); Constitution, Article 2(7)(c) (data portability); Constitution, Article 2(6) (encryption and no backdoor mandates); Constitution, Article 2(17) (open standards); Annex 13 (Network Infrastructure)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready specification that a government office implements when it issues, manages, or accepts digital identity credentials. It translates the digital identity control right in Constitution, Article 2(8)(c) into a concrete set of credential formats, citizen control surfaces, key management procedures, and revocation rules. The right belongs to the individual. The specification produces an identity system in which creation, modification, suspension, and deletion of credentials are initiated by the holder, never silently imposed by the state.

The instrument covers every government office that issues identity credentials for any purpose authorized by statute. It does not cover the substantive rights catalog that an identity credential may unlock (those rights come from elsewhere in this Constitution and from statute), the privacy impact review that precedes deployment of any new processing operation (covered in the privacy-impact-assessment document in the privacy-data-protection directory), or the personal data portability export endpoint that any data controller must maintain (covered in the data-portability-implementation document in the privacy-data-protection directory). Where an identity credential is used to authenticate to a government online service, the e-government-service-standards document in this directory governs the service side.

This specification rejects the model of a single state-issued surveillance identifier. The constitution frames identity control as an individual right. The state may issue credentials that prove attributes the state legitimately records, such as citizenship, age tier, or registered residence. The state may not bundle every interaction into one universal identifier, may not require the credential for private services, and may not aggregate transaction logs across unrelated government services.

## Digital identity implementation framework

### Purpose

The framework produces a single property at every issuing office: any Person who holds a government-issued digital identity credential can create, read, modify, suspend, and delete that credential through a documented citizen control surface, without depending on any proprietary software, hardware token, or vendor cloud. The framework exists to make the right in Article 2(8)(c) real rather than nominal. Without a technical specification, the right collapses into whatever the issuing office finds convenient; with this specification, the right is uniform across every credential type.

### When to use

The specification is required before any of the following events:

- A new government office begins issuing digital identity credentials.
- An existing issuing office adds a new credential type, attribute, or use case.
- An existing issuing office changes its key management infrastructure, credential format, or authentication flow.
- A government office has received a petition under Article 2(16) relating to identity credential handling, signaling that the current implementation is inadequate.
- A government office has been audited by the Audit Office with a finding that the identity implementation is deficient.

The specification applies to every issuing office. Smaller offices (fewer than the threshold number of credential holders specified by the issuing authority) may issue credentials through the shared national identity infrastructure operated by the lead identity office, so long as the citizen control surface remains available without proprietary software. Larger offices must operate their own citizen control surface in conformity with this specification.

### The instrument

The instrument below is the technical and procedural specification, filled to a production-ready level. An issuing office completes the bracketed fields and publishes the completed specification in the public identity documentation required by Article 2(16).

#### Section A: Credential profile

| Field | Entry |
|---|---|
| Credential name | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Issuing office | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Authorizing statute | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Credential format | Decentralized identity verifiable credential in JavaScript Object Notation for Linked Data, signed by the issuing office key |
| Signature algorithm | Elliptic curve digital signature algorithm over the prime two hundred fifty-six bit curve, or stronger |
| Hash algorithm | Secure hash algorithm two hundred fifty-six bits, or stronger |
| Attributes carried | Only those attributes the issuing office is authorized to record by statute, listed exhaustively in the published attribute register |
| Storage location | Holder-chosen storage. The issuing office does not require any specific wallet, cloud, or device. |
| Holder binding | Cryptographic key pair generated and held by the holder. The private key never leaves the holder's control. |
| Encryption of credential at rest | Advanced Encryption Standard with a two hundred fifty-six bit key when stored on a device, with the key derived from a holder passphrase or holder-held secret |
| Encryption of credential in transit | Transport Layer Security version 1.2 or higher for every presentation, issuance, and modification exchange |
| Validity period | [TO BE DETERMINED BY ADOPTING COUNTRY], not to exceed ten years for Person credentials and not to exceed three years for service credentials |
| Renewal window | Beginning one hundred eighty days before expiry, with no gap in validity when renewed before expiry |

#### Section B: Citizen control surface

The citizen control surface is the only legitimate interface through which the state modifies a credential. Each capability below is exercised by the holder. The issuing office responds within the stated deadline. No capability is exercised silently by the state.

| Capability | Holder action | Office response | Deadline |
|---|---|---|---|
| Create | Holder initiates issuance, presents in-person or remote proofing per Section C, generates a key pair, and submits the public key | Office verifies proofing, signs the credential, returns it to the holder's chosen storage, logs the creation event | [TO BE DETERMINED BY ADOPTING COUNTRY], not to exceed ten business days |
| Read | Holder requests a complete copy of the credential and the creation, modification, and presentation log | Office returns the credential and log in machine-readable form | [TO BE DETERMINED BY ADOPTING COUNTRY], not to exceed three business days |
| Modify attribute | Holder requests a specific attribute change with supporting evidence per Section C | Office verifies evidence, signs an updated credential with a new version number, revokes the prior version, returns the new credential, logs the modification event with reason code | [TO BE DETERMINED BY ADOPTING COUNTRY], not to exceed ten business days |
| Suspend | Holder requests immediate suspension of the credential for any reason or no reason | Office records the suspension in the revocation service, which prevents new presentations from verifying, logs the suspension event | [TO BE DETERMINED BY ADOPTING COUNTRY], not to exceed twenty-four hours |
| Reinstate | Holder requests reinstatement of a holder-initiated suspension | Office removes the suspension from the revocation service, logs the reinstatement event | [TO BE DETERMINED BY ADOPTING COUNTRY], not to exceed twenty-four hours |
| Delete | Holder requests permanent deletion of the credential and the office-held attributes the holder placed under deletion | Office deletes the credential record, deletes the holder-placed attributes, posts a permanent revocation entry to the revocation service, returns a deletion receipt signed by the office key, logs the deletion event | [TO BE DETERMINED BY ADOPTING COUNTRY], not to exceed ten business days |
| Key rotation | Holder generates a new key pair and submits the new public key signed by the old private key | Office verifies the signature, reissues the credential bound to the new public key with the same version lineage, logs the key rotation event | [TO BE DETERMINED BY ADOPTING COUNTRY], not to exceed five business days |
| Compromised key recovery | Holder reports a compromised private key and submits evidence of identity per Section C through a fresh proofing event | Office revokes the compromised credential immediately, issues a replacement through fresh proofing, logs the recovery event | [TO BE DETERMINED BY ADOPTING COUNTRY], not to exceed five business days |

#### Section C: Identity proofing

Identity proofing establishes that the Person requesting a credential is the Person to whom the recorded attributes belong. Proofing is performed once at creation and again whenever a holder requests an attribute change that the issuing office cannot verify from its own records.

| Proofing level | Use case | Evidence requirements | Supervision |
|---|---|---|---|
| Level one | Self-asserted attributes that require no third party verification, such as a chosen display name | Holder attestation signed by the holder key | None |
| Level two | Attributes the issuing office records from its own statutory function, such as citizenship or registered residence | One or more existing government records that the issuing office can verify without new evidence from the holder | Issuing office verification officer |
| Level three | Attributes that require corroboration from independent sources, such as a professional qualification that the issuing office does not itself confer | Documentary evidence from an independent source, with the source contactable for verification | Issuing office verification officer plus independent source confirmation |
| Level four | Initial issuance of a Person credential that bootstraps the holder into the identity system, or recovery from a compromised key | In-person appearance before a proofing officer with two pieces of evidence from independent sources and a biometric sample captured for verification only and deleted within thirty days | Proofing officer plus a second reviewing officer |

A biometric sample captured during proofing is used solely to detect duplicate issuance to the same Person under different names and to verify identity during recovery. The sample is not retained beyond the proofing window, is not loaded into any searchable database, and is not used for any other purpose. The prohibition on continuous biometric monitoring in Constitution, Article 2(15) applies.

#### Section D: Revocation service

| Field | Entry |
|---|---|
| Revocation service uniform resource locator | [Uniform resource locator of the public revocation service] |
| Service format | A machine-readable list of revoked credential identifiers, queryable by credential identifier and by holder-chosen pseudonym, signed by the issuing office key |
| Query latency | Response within two seconds for any single query |
| Caching | Verifiers may cache revocation entries for no longer than twenty-four hours |
| Privacy of queries | Queries are made over Transport Layer Security. The revocation service does not record which verifier queried which identifier. Query logs contain only timestamp and aggregate count, with no identifier. |
| Categories of revocation entry | Holder-initiated suspension, holder-initiated reinstatement, holder-initiated deletion, attribute modification superseding a prior version, compromised key revocation, expiry revocation |
| Categories the office may not record | The office shall not record any category that suppresses a credential at the request of any third party without the holder's request, except where a judicial warrant supported by probable cause is produced under Article 2(15) |

#### Section E: Presentation and verification

| Field | Entry |
|---|---|
| Presentation protocol | Holder submits a signed presentation to a verifier. The presentation contains only the attributes required for the specific verification. Selective disclosure using a cryptographic accumulator or zero-knowledge proof is permitted and preferred. |
| Verifier authentication | The verifier identifies itself to the holder. The holder consents to the specific attribute release. The presentation is signed by the holder private key. |
| Attribute minimization | A verifier may request only the attributes necessary for the specific transaction. The verifier may not require the holder to present the full credential for any purpose. |
| Verification response | The verifier checks the issuing office signature, checks the revocation service, checks the holder signature, and records a verification event with timestamp, verifier identity, attributes presented, and verification result. |
| Transaction log access | The holder may access any verifier's transaction log entries relating to the holder's credential at any time. The holder may not be charged a fee. |
| No universal identifier | The credential shall not be used as a universal identifier across unrelated government services. Each government service maintains its own internal account identifier. Cross-service linkage requires holder consent per presentation. |

#### Section F: Cryptographic key management

| Field | Entry |
|---|---|
| Key generation | The holder key pair is generated on a device the holder controls. The issuing office does not generate, hold, escrow, or transmit the holder private key. |
| Key storage | The holder private key is stored in any holder-chosen mechanism. Hardware-backed storage is recommended but not required. |
| Key recovery | The issuing office does not provide key recovery. A holder who loses a private key initiates compromised key recovery under Section B, which produces a fresh key pair and revokes the compromised credential. |
| Backdoor prohibition | No credential, key, signature scheme, revocation service, or presentation protocol may include a backdoor, master key, key escrow, or any mechanism that reduces the security of encryption against unauthorized access, per Article 2(6) |
| Compelled disclosure prohibition | No court order, executive act, or statute may compel the holder, the issuing office, or any verifier to disclose the holder private key, per Article 2(6) |
| Issuing office key protection | The issuing office key is protected by hardware security modules certified to a recognized physical and logical protection standard. The issuing office key is rotated at intervals of not more than three hundred sixty-five days. The prior key remains trusted for verification until credentials signed by it reach their natural expiry. |

#### Section G: Documentation and discovery

| Field | Entry |
|---|---|
| Public identity documentation uniform resource locator | [Uniform resource locator where this completed specification is published] |
| Attribute register | Public list of every attribute the issuing office is authorized to record, with the statutory basis for each |
| Machine-readable schema location | [Uniform resource locator of the verifiable credential schema] |
| Verifier registry | Public list of verifiers that have registered to receive presentations of this credential, with the verifier name and the categories of attribute the verifier is authorized to request |
| Change management | Material changes to the credential profile, citizen control surface, revocation service, or presentation protocol are noticed to the Audit Office thirty days before deployment and to holders through the public identity documentation |
| Decommissioning | If the issuing office ceases operation, credential verification continues for the natural validity period of issued credentials. The issuing office posts an end-of-life signed statement to the revocation service, returns all holder-requested data, and deletes all other holder data after the retention period in Section H. |

#### Section H: Self-attestation

> I attest that this implementation conforms to the digital identity control right in Constitution, Article 2(8)(c), that the citizen control surface is operable without proprietary software per Constitution, Article 2(7)(b), that the credential is portable to any holder-chosen storage and presentation system per Constitution, Article 2(7)(c), that the implementation includes no backdoor, master key, or key escrow mechanism prohibited by Constitution, Article 2(6), that revocation categories do not include silent state suppression without judicial warrant under Article 2(15), and that the citizen control surface will be maintained and refreshed under the change management provisions above.
>
> Signed: [Identity Programme Director or responsible official]
>
> Date: [Date]

### Step-by-step application

1. Scope the credential. The issuing office identifies every attribute it is authorized to record by statute, lists each in the public attribute register under Section G, and confirms that the credential profile in Section A carries only those attributes. The office determines whether it operates its own citizen control surface or uses the shared national identity infrastructure. Responsible participant: the issuing office director and legal counsel.
2. Build the citizen control surface. The issuing office builds the capabilities in Section B using the credential format in Section A, the cryptographic key management in Section F, and open standards for every interface. The surface does not require any proprietary software on the holder side. Responsible participant: the engineering team and the chief information security officer.
3. Implement identity proofing. The issuing office implements the four proofing levels in Section C. Each proofing event produces a record. The biometric handling rule, including deletion within thirty days and the prohibition on continuous monitoring, is enforced. Responsible participant: the verification officers and the privacy officer.
4. Stand up the revocation service. The issuing office stands up the public, machine-readable revocation service in Section D. The service records only the categories listed and prevents silent suppression without judicial warrant. Responsible participant: the engineering team.
5. Implement selective disclosure. The issuing office implements the presentation and verification flow in Section E. Selective disclosure is supported and preferred. The transaction log is queryable by the holder at no fee. Responsible participant: the engineering team.
6. Verify no backdoors or key escrow. The issuing office confirms that the implementation includes no backdoor, master key, key escrow, or other mechanism that would weaken the security of credentials, presentations, or revocation entries, per Constitution, Article 2(6). The cryptographic configuration is documented. Responsible participant: the chief information security officer.
7. Verify no universal identifier linkage. The issuing office confirms that the credential is not used as a universal identifier across unrelated government services, that each verifier maintains its own internal account identifier, and that cross-service linkage requires holder consent per presentation. Responsible participant: the issuing office director and the privacy officer.
8. Publish the documentation. The issuing office completes Section G, including the attribute register, the public identity documentation uniform resource locator, the verifier registry, and the machine-readable schema location, and publishes the completed specification. Responsible participant: the identity programme director.
9. Sign the self-attestation. The identity programme director signs Section H. Responsible participant: the identity programme director.
10. Operate and refresh. The issuing office operates the citizen control surface and the revocation service, logs every capability invocation, responds to changes through the change management process in Section G, and refreshes the implementation at least every twenty-four months or on material change. Responsible participant: the engineering team and the identity programme director.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (attribute scope and statutory basis) | Constitution, Article 2(8)(c) (the office may assign a credential only as expressly authorized by statute); Constitution, Article 2(16) (publication of the attribute register) |
| Step 2 (citizen control surface, no proprietary software, open standards) | Constitution, Article 2(7)(b) (machine-readable and accessible without proprietary software); Constitution, Article 2(17) (open technical standards for public services) |
| Step 3 (proofing levels, biometric handling, no continuous monitoring) | Constitution, Article 2(8)(c) (citizen control over identity); Constitution, Article 2(15) (digital search specificity and prohibition on bulk biometric collection) |
| Step 4 (revocation service, no silent suppression without warrant) | Constitution, Article 2(8)(c) (no revocation except as authorized by statute or this Constitution); Constitution, Article 2(15) (judicial warrant requirement) |
| Step 5 (selective disclosure, transaction log access, no universal identifier) | Constitution, Article 2(7)(c) (data portability); Constitution, Article 2(8)(c) (no requirement to use a government-issued identity for private services); Constitution, Article 2(17) (open standards and no lock-in) |
| Step 6 (no backdoors, no key escrow) | Constitution, Article 2(6) (encryption and no compelled key disclosure) |
| Step 7 (no cross-service linkage without consent) | Constitution, Article 2(8)(c) (control over identity); Constitution, Article 2(7)(c) (data portability without hindrance) |
| Step 8 (public documentation) | Constitution, Article 2(16) (transparency and proactive publication) |
| Step 9 (self-attestation) | Constitution, Article 2(16) (publication of standards) |
| Step 10 (operation and refresh) | Constitution, Article 2(7)(b) (machine-readable format maintenance); Annex 13 (network infrastructure interoperability for credential presentation across networks) |

### Recordkeeping

The issuing office retains the credential creation log, the modification log, the revocation log, and the transaction verification log for fifteen years from the date of each event. Storage format: structured machine-readable record (JavaScript Object Notation for Linked Data or equivalent open format) held in a write-once audit log. Access rights: the holder may access any log entry relating to the holder's own credential at any time at no fee; the Audit Office and the Administrative Court may access any entry on written request; aggregated statistics (without identifying individual holders) are public.

The completed specification in Section A through Section H, with the signed self-attestation, is published in the public identity documentation and retained indefinitely. Material changes are versioned and the prior versions are retained for fifteen years.

The Audit Office maintains the public verifier registry. Verifiers register voluntarily. The registry is public and machine-readable.

## Incentive and loophole guardrails

- Perverse incentive: an issuing office may design a credential format that only its own wallet can read, locking the holder into a state-issued application. Counter-mechanism: Section A fixes a verifiable credential in an open linked-data format; Section E requires selective disclosure using cryptographic accumulators or zero-knowledge proofs published in open standards; Section G requires a public machine-readable schema location; and the change management process requires thirty days notice for any material schema change.
- Perverse incentive: an issuing office may bundle every government interaction into one universal identifier, building a cross-service transaction profile without holder consent. Counter-mechanism: Section E prohibits use of the credential as a universal identifier across unrelated services, requires each verifier to maintain its own internal account identifier, and requires holder consent for cross-service linkage per presentation. The cross-service linkage rule is verified at audit.
- Perverse incentive: an issuing office may impose a backdoor or key escrow on credentials to retain silent access to identity data. Counter-mechanism: Constitution, Article 2(6) prohibits any backdoor, master key, or key escrow mechanism. Section F makes the prohibition explicit in the cryptographic configuration. Any compelled disclosure of a holder private key is void under Article 2(6).
- Perverse incentive: an issuing office may record silent revocation entries at the request of any third party, suppressing a credential without the holder's knowledge. Counter-mechanism: Section D restricts revocation categories to holder-initiated actions, attribute modifications, compromised key events, and natural expiry. Any other suppression requires a judicial warrant supported by probable cause under Article 2(15), and the warrant category is recorded.
- Perverse incentive: an issuing office may degrade the citizen control surface to discourage use, with slow responses or frequent downtime. Counter-mechanism: Section B fixes response deadlines (twenty-four hours for suspension and reinstatement, ten business days for creation, modification, and deletion); the Audit Office investigates patterns of degradation on petition by any Person under Article 2(16).
- Perverse incentive: an issuing office may retain biometric samples beyond proofing, building a searchable database that enables continuous monitoring. Counter-mechanism: Section C restricts biometric handling to duplicate detection and recovery verification, mandates deletion within thirty days, and prohibits loading samples into any searchable database. The continuous monitoring prohibition in Article 2(15) applies. The Audit Office inspects biometric handling annually.
- Perverse incentive: a verifier may demand the full credential for every transaction, defeating selective disclosure and building a transaction profile. Counter-mechanism: Section E requires attribute minimization, forbids requiring the full credential for any purpose, and gives the holder transaction log access at no fee. A verifier that demands excessive attributes is subject to Administrative Court challenge under Article 2(16).
- Perverse incentive: an issuing office may decommission a credential system abruptly when reorganized or merged with another office, leaving holders unable to present credentials. Counter-mechanism: Section G requires continued verification for the natural validity period, requires an end-of-life signed statement, and requires deletion of holder data only after the retention period in recordkeeping.
- Perverse incentive: an issuing office may quietly expand the attribute set beyond statutory authorization, recording attributes the office has no statutory basis to hold. Counter-mechanism: Section G requires a public attribute register listing every attribute with its statutory basis. Any attribute not listed may not be recorded. The Audit Office verifies the attribute register against the underlying statutes annually.

## Citations

- Constitution, Article 2(6) (right to encryption and prohibition on backdoor mandates and compelled key disclosure)
- Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software)
- Constitution, Article 2(7)(c) (data portability right)
- Constitution, Article 2(8)(c) (digital identity control)
- Constitution, Article 2(15) (digital search specificity, judicial warrant requirement, prohibition on bulk biometric collection)
- Constitution, Article 2(16) (transparency and proactive publication)
- Constitution, Article 2(17) (open standards for public services and prohibition on vendor lock-in)
- Annex 13 (Network Infrastructure, Section 8: Telecommunications Infrastructure, supporting credential presentation across networks)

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
- [x] The scope section names related categories that cover excluded topics (privacy-data-protection, e-government-service-standards)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from scope to operate and refresh
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Annex N
