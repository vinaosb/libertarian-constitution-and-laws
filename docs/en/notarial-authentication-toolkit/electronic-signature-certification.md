# Electronic Signature Certification

**Category**: Notarial and Authentication Toolkit
**Governing provisions**: Constitution, Article 2(7)(a) (digital signature legal effect); Constitution, Article 2(6) (right to encryption, no backdoor mandates, no compelled key disclosure); Constitution, Article 2(7)(b) (machine-readable, interoperable, no proprietary software); Constitution, Article 2(8)(c) (digital identity control); Ordinary Statute 2007 (Notarial Acts and Authentication Act, Section 6, Electronic Notarization)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the operational standard for certifying electronic signatures, electronic notarial acts, and the cryptographic tools that support them. It covers the legal equivalence of a digital signature to a handwritten signature, the technical requirements for electronic notarial acts, the tamper-evidence and identity-verification standards, and the constitutional prohibitions on backdoor mandates, master keys, key escrow, and compelled key disclosure. It does not cover general digital identity issuance (covered in `docs/en/digital-government-standards/digital-identity-implementation.md`), nor the broader execution of notarial acts (covered in `notarial-acts-procedures.md`). The standard operates within the open-standards, no-vendor-lock-in framework the constitution mandates: any provider that meets the open technical standards may issue the cryptographic tools, and no Person may be required to use the products of a particular vendor.

## Toolkit framework

### Purpose

Electronic signature certification answers two questions at once: did the identified Person sign this electronic record, and has the record been altered since? The procedure answers both by binding a cryptographic signature to the record at the moment of signing and by anchoring that signature to a verifiable identity. Constitution, Article 2(7)(a) provides that "A digital signature that meets the standards prescribed by statute shall have the same legal effect as a handwritten signature for all purposes under law." The procedure produces a tamper-evident record that downstream recipients, including courts, registries, and foreign authorities, may verify independently, without trusting the signer, the certifier, or any single vendor.

### When to use

Use this standard whenever a Person, a Notary Public, or an institution signs an electronic record that must carry the legal effect of a handwritten signature. Specific cases include electronic execution of contracts and deeds under `docs/en/government-contracts/` and `docs/en/private-legal-instruments/`; electronic filing of court documents under `docs/en/court-justice-documents/`; electronic notarial acts under Ordinary Statute 2007(6); electronic submission of regulatory filings under `docs/en/regulatory-compliance/`; and electronic recording of property instruments under `docs/en/property-land-administration/`. Use it wherever a recipient requires assurance of signer identity and record integrity, and wherever the volume or distance of transactions makes handwritten signing impractical.

### The instrument

- Instrument type: digital signature certificate issued under the open technical standards the legislature establishes under Constitution, Article 2(7)(b), and electronic notarial act record produced under Ordinary Statute 2007(6).
- Certifier (for the cryptographic signature of a Notary Public): a provider approved by the Administrative Court under Ordinary Statute 2007(6)(b). Approval is open to any provider that meets the published open standards; there is no single-accreditor requirement and no state monopoly on cryptographic signature issuance for private Persons.
- Certifier (for the cryptographic signature of a private Person): a provider of the Person's choosing, operating under open standards. No Person may be required to use a government-issued digital identity to sign a private instrument, per Constitution, Article 2(8)(c).
- Accreditation body: [TO BE DETERMINED BY ADOPTING COUNTRY] Administrative Court, which approves providers of cryptographic signatures for Notaries Public under Ordinary Statute 2007(6)(b) and is established by Organic Statute 708.
- Legal effect: identical to a handwritten signature. Constitution, Article 2(7)(a) provides that "No Person or government authority may refuse to accept a valid digital signature on the ground that it is not handwritten." Ordinary Statute 2007(6)(a) provides that "An electronic notarial act has the same legal effect as a paper notarial act."
- Cryptographic signature requirements (Ordinary Statute 2007(6)(b)): the signature is unique to the Notary Public; the signature can be verified independently; the signature is issued by a provider approved by the Administrative Court.
- Open standards requirement (Constitution, Article 2(7)(b)): all cryptographic signatures and electronic records are maintained in machine-readable, interoperable format accessible without proprietary software. The legislature establishes the specific technical standards by statute.
- Tamper-evidence requirement (Ordinary Statute 2007(6)(c)): the Notary Public creates a tamper-evident recording of every electronic notarial act, including the document, the cryptographic signature, the identity verification data, and a timestamp. The recording is stored for ten years.
- Identity verification for electronic notarization (Ordinary Statute 2007(6)(d)): two-factor authentication using at least two of the following three factors:
    - Presentation of a government issued identification document, verified by video or photographic means
    - Knowledge-based authentication, consisting of questions based on information in the Person's credit or identity history
    - Biometric verification, including fingerprint or facial recognition
- Constitutional prohibitions that govern the cryptographic tools (Constitution, Article 2(6)):
    - No law may compel any Person to disclose an encryption key, password, passphrase, or any other means of decrypting data
    - No court may order the disclosure of encryption credentials as a condition of any proceeding
    - No government authority may require any product or service to be designed with a backdoor, a master key, key escrow, or any other mechanism that reduces the security of encryption against unauthorized access
- No-vendor-lock-in requirement: the open-standards framework of Constitution, Article 2(7)(b) ensures that digital signatures, electronic records, and verification tools interoperate across providers. No recipient may require a signer to use the product of a particular vendor.
- Digital identity control (Constitution, Article 2(8)(c)): every Person controls their own digital identity. No government authority may assign, withhold, revoke, or condition a digital identity credential except as expressly authorized by the constitution or by statute. A Person may not be required to use a government-issued digital identity to access private services or to exercise any right.
- Algorithmic accountability (Constitution, Article 2(7)(e)): no government authority may make a coercive decision affecting the rights, Property, or legal standing of any Person through an automated algorithmic process without providing a meaningful explanation of the decision and access to human review upon request.
- Record of certification: the certifying provider maintains a register of issued cryptographic signatures, with revocation status, for the operational life of each signature plus the period the legislature establishes by statute. The Notary Public maintains the tamper-evident recording of each electronic notarial act for ten years under Ordinary Statute 2007(6)(c).
- Duration and validity: a digital signature remains valid until revoked or until the underlying cryptographic signature expires, per the published life cycle of the issuing provider. A signature that is later revoked does not, by that fact alone, invalidate documents signed before the revocation; the timestamp on the tamper-evident record governs.

### Step-by-step application

1. The signer determines whether an electronic signature is appropriate for the record. For most records, electronic signing is permitted; for a small class where the law requires a handwritten signature, the signer uses the paper procedure.
2. The signer selects a cryptographic signature provider from the open market. For Notaries Public performing electronic notarial acts, the provider is one approved by the Administrative Court under Ordinary Statute 2007(6)(b). For private Persons, the provider is one of the signer's choosing.
3. The provider issues the cryptographic signature after verifying the signer's identity through the published process. The provider records the issuance in its register.
4. At the moment of signing, the signer applies the cryptographic signature to the electronic record. The signature binds to the exact content of the record at that moment, so any later alteration is detectable.
5. For an electronic notarial act, the Notary Public performs identity verification using two-factor authentication per Ordinary Statute 2007(6)(d), selects at least two of the three permitted factors, and records the factors used.
6. For an electronic notarial act, the Notary Public creates the tamper-evident recording required by Ordinary Statute 2007(6)(c), capturing the document, the cryptographic signature, the identity verification data, and a timestamp. The recording is stored for ten years.
7. The recipient verifies the signature against the open standards (independently, without trusting the signer, the certifier, or any single vendor), confirms that the signature was valid at the timestamp recorded, and accepts the record as carrying the legal effect of a handwritten signature under Constitution, Article 2(7)(a).
8. If a recipient refuses a valid digital signature on the ground that it is not handwritten, the signer cites Constitution, Article 2(7)(a), which provides that "No Person or government authority may refuse to accept a valid digital signature on the ground that it is not handwritten."
9. If any law, regulation, or authority purports to compel key disclosure, require a backdoor, require a master key, require key escrow, or require any other mechanism that reduces encryption security, the affected Person cites Constitution, Article 2(6), which prohibits each of these.
10. The signer and the certifying provider retain their respective records (the tamper-evident recording by the Notary Public; the issuance and revocation register by the provider) for the periods specified.

### Citation basis

The legal equivalence of a digital signature to a handwritten signature derives from Constitution, Article 2(7)(a). The machine-readable, interoperable, no-proprietary-software standard derives from Constitution, Article 2(7)(b). The right to use encryption of any strength, and the prohibitions on compelled key disclosure, backdoor mandates, master keys, and key escrow, derive from Constitution, Article 2(6). Digital identity control derives from Constitution, Article 2(8)(c). Algorithmic accountability derives from Constitution, Article 2(7)(e). The electronic notarial act framework, including the cryptographic signature, tamper-evident recording, and two-factor identity verification, derives from Ordinary Statute 2007(6). The Administrative Court that approves cryptographic signature providers for Notaries Public is established by Organic Statute 708.

### Recordkeeping

The Notary Public holds the tamper-evident recording of each electronic notarial act for ten years, per Ordinary Statute 2007(6)(c). The cryptographic signature provider holds the issuance and revocation register for the operational life of each signature plus the period the legislature establishes. The signer holds the signed electronic record, together with the cryptographic signature and timestamp. The recipient holds the verified copy. The Administrative Court holds the approval record of each approved provider. Where an electronic notarial act underlies an apostille, the Administrative Court also holds the corresponding entry in the apostille register described in `apostille-and-legalization.md`. On expiration or revocation of a notarial commission, the tamper-evident recordings are delivered to the Administrative Court for continued retention.

## Incentive and loophole guardrails

| Risk | Counter-mechanism |
|---|---|
| State monopoly on cryptographic signature issuance for private Persons | Open-standards framework of Constitution, Article 2(7)(b); any provider that meets the open standards may issue; no Person may be required to use a government-issued digital identity to sign a private instrument, per Constitution, Article 2(8)(c) |
| Single-accreditor monopoly on providers for Notaries Public | Administrative Court approval is open to any provider that meets the published standards under Ordinary Statute 2007(6)(b); no numerical cap on approved providers |
| Vendor lock-in through proprietary signature formats | Machine-readable, interoperable, no-proprietary-software requirement of Constitution, Article 2(7)(b); no recipient may require a signer to use the product of a particular vendor |
| Backdoor mandated in the signing tool, weakening every signature | Constitution, Article 2(6) prohibits backdoor mandates, master keys, key escrow, and any other mechanism that reduces encryption security, in any product, service, or system |
| Compelled key disclosure used to forge or impersonate signatures | Constitution, Article 2(6) prohibits compelled disclosure of encryption keys, passwords, and passphrases; no court may order disclosure as a condition of any proceeding |
| Digital signature refused on the ground it is not handwritten | Constitution, Article 2(7)(a) provides that "No Person or government authority may refuse to accept a valid digital signature on the ground that it is not handwritten" |
| Electronic notarial act performed without proper identity verification | Two-factor authentication required under Ordinary Statute 2007(6)(d), using at least two of the three permitted factors; failure to verify is disciplinable under Ordinary Statute 2007(10)(a)(2) |
| Tamper-evident recording altered or omitted to conceal fraud | Tamper-evident recording required under Ordinary Statute 2007(6)(c); ten year retention; failure to maintain the record is disciplinable under Ordinary Statute 2007(10)(a)(6) |
| Signature revoked after the fact to invalidate a signed document | The timestamp on the tamper-evident record governs; a later revocation does not by itself invalidate documents signed before the revocation |
| Coercive automated decisions based on signature data | Algorithmic accountability of Constitution, Article 2(7)(e) requires a meaningful explanation of any coercive automated decision and access to human review on request |
| Government-issued digital identity required to access private services or exercise rights | Constitution, Article 2(8)(c) prohibits the requirement; a Person may not be required to use a government-issued digital identity to access private services or to exercise any right |
| Discipline used to remove Notaries Public who choose approved providers outside a favored vendor | Twenty one day written notice and right to counsel under Ordinary Statute 2007(10)(b); Constitutional Court appeal within thirty days under Ordinary Statute 2007(10)(d); sanctions limited to those enumerated in Ordinary Statute 2007(10)(c) |
| Fee for cryptographic signature issuance inflated to deter electronic signing | Provider market is open and competitive under the open-standards framework; Administrative Court fee authority over its own services is capped at cost plus a reasonable margin by Ordinary Statute 2007(9)(a) |

## Citations

- Constitution, Article 2(7)(a) (digital signature legal effect, prohibition on refusal of valid digital signatures)
- Constitution, Article 2(7)(b) (machine-readable, interoperable, no-proprietary-software standard for all government data, including electronic records)
- Constitution, Article 2(7)(e) (algorithmic accountability)
- Constitution, Article 2(6) (right to encryption, prohibition on compelled key disclosure, backdoor mandates, master keys, and key escrow)
- Constitution, Article 2(8)(c) (digital identity control)
- Ordinary Statute 2007 (Notarial Acts and Authentication Act, Section 6 Electronic Notarization, in `en/national/statutes/02-criminal-civil-procedural.md`)
- Organic Statute 708 (Judiciary Organization Act, establishing the Administrative Court)

## Completeness checklist

- [ ] Title block complete with category, governing provisions, and jurisdiction
- [ ] Purpose and scope section written with one paragraph minimum
- [ ] Toolkit framework section includes all six subsections (purpose, when to use, instrument, step-by-step, citation basis, recordkeeping)
- [ ] Instrument fields filled with [TO BE DETERMINED BY ADOPTING COUNTRY] for country-specific values
- [ ] Digital signature legal equivalence to handwritten affirmed with citation to Constitution, Article 2(7)(a)
- [ ] Open standards and no vendor lock-in affirmed with citation to Constitution, Article 2(7)(b)
- [ ] No backdoor, no master key, no key escrow, no compelled key disclosure affirmed with citation to Constitution, Article 2(6)
- [ ] No requirement to use government-issued digital identity for private services affirmed with citation to Constitution, Article 2(8)(c)
- [ ] Competing provider certification (no monopoly, no single accreditor bar) affirmed
- [ ] Two-factor authentication and tamper-evidence requirements cited
- [ ] Incentive and loophole guardrails section enumerates risks with counter-mechanisms
- [ ] Citations section lists every governing provision by exact number
- [ ] No operative legal language outside quotation marks
- [ ] No acronyms, country references, Latin terms, em dashes, or en dashes
- [ ] Numbers written out as words in narrative text
