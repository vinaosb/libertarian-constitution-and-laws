# Official Forms Library Index

**Category**: Records and Standards
**Governing provisions**: Constitution, Article 2(16); Constitution, Article 2(7); Constitution, Article 2(17)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This index is the single machine-readable catalog of every official form used across the thirty-five category directories of the Government Documentation Suite. It translates the transparency default in Constitution, Article 2(16)(a), the machine-readable government data requirement in Constitution, Article 2(7)(b), and the open standards requirement in Constitution, Article 2(17) into one operational reference that any person can search to find, download, complete, and submit the correct form. It covers form identification numbers, form titles, the owning category, the owning institution, the underlying statutory authority, the format, the language of issuance, the submission channel, the fee (if any), and the response deadline. It does not cover the substantive content of any form (which the owning category defines in its own templates, manuals, and worksheets), and it does not cover the records retention period for submitted forms (which the records retention schedule in this category defines). Where a form collects personal data, this index flags that fact and points to the privacy impact assessment that the privacy and data protection category requires.

## Toolkit framework

### Purpose

This instrument solves three problems at once. First, it ends the fragmentation in which each agency publishes its forms on its own site under its own numbering scheme, forcing the public to know which agency to ask before they can find a form. Second, it gives the Audit Office and any requester a single view of every form the government uses, supporting the transparency default. Third, it makes forms machine-readable by requirement, so that third parties (civic technology projects, accessibility tools, automated assistants) can build services on top of the form library without negotiating access with each agency. The cross-cutting outcome is that a person looking for any government form finds it through one entry point, in an open format, with the underlying legal authority stated.

### When to use

Use this index whenever any of the following triggering conditions occurs:

- A new form is added in any of the thirty-five category directories.
- An existing form is revised, renumbered, retired, or moved between categories.
- A statute is amended in a way that changes the authority, the response deadline, or the fee for a form.
- A member of the public asks where to find a form or which form to use for a given purpose.
- The Audit Office conducts a transparency audit under Constitution, Article 2(16) and Ordinary Statute 3004(4)(e).
- A civic technology project requests bulk access to the form library.

### The instrument

The index is structured as a single table plus a small set of governance fields. Fill country-specific values with `[TO BE DETERMINED BY ADOPTING COUNTRY]`.

- Instrument type: forms library index (cross-cutting catalog)
- Index name: [TO BE DETERMINED BY ADOPTING COUNTRY]
- Issuing authority: [TO BE DETERMINED BY ADOPTING COUNTRY]
- Constitutional anchor: Constitution, Article 2(16)(a) (public by default), Constitution, Article 2(7)(b) (machine-readable), Constitution, Article 2(17) (open standards)
- Default classification: public per Constitution, Article 2(16)(a); no form in this index is withheld by default
- Data protection overlay: per Ordinary Statute 3004 for forms that collect personal data
- Format of the index itself: machine-readable, openly licensed, accessible without proprietary software per Constitution, Article 2(17)
- Format of each indexed form: machine-readable, fillable, accessible without proprietary software, meeting the accessibility standards in the digital government standards category
- Languages: at minimum the official language of `[TO BE DETERMINED BY ADOPTING COUNTRY]`, with translation tracked per `docs/TRANSLATION-GUIDE.md`
- Review cycle: continuous, with the index updated within five business days of any form event

**Master form index.** The columns below are the minimum set for each form. The actual table is populated by the owning categories.

| Column | Description | Example value |
|---|---|---|
| Form identifier | The unique code assigned by the owning institution, in the pattern `[TO BE DETERMINED BY ADOPTING COUNTRY]` | `[TO BE DETERMINED BY ADOPTING COUNTRY]` |
| Form title | Plain-language title written to the Flesch-Kincaid grade twelve target | "Application for a building permit" |
| Owning category | One of the thirty-five category directories in `docs/en/` | `property-land-administration` |
| Owning institution | The government body that issued the form | `[TO BE DETERMINED BY ADOPTING COUNTRY]` |
| Statutory authority | The constitutional or statutory provision the form implements | Ordinary Statute 7001 |
| Purpose | One-sentence description of what the form is for | "Request to construct a building on a parcel" |
| Personal data flag | Yes if the form collects personal data as defined in Ordinary Statute 3004(2)(e); otherwise no | Yes |
| Privacy impact assessment | Link to the assessment in the privacy and data protection category if the flag is yes | `docs/en/privacy-data-protection/privacy-impact-assessment.md` |
| Format | Open standard format per Constitution, Article 2(17) | OpenDocument, HyperText Markup Language version five, or comma-separated values |
| Languages available | List of languages the form is published in | Official language of `[TO BE DETERMINED BY ADOPTING COUNTRY]` |
| Submission channels | Acceptable submission methods (electronic portal, paper, in person, postal mail) | Electronic portal preferred; paper accepted at the office counter |
| Fee | The fee, if any, citing the statute that sets it | No fee, or the amount in words per the relevant statute |
| Response deadline | The deadline by which the owning institution responds, citing the statute that sets it | Twenty business days per Ordinary Statute 7001(8)(a) |
| Last revised | Date of the most recent revision | `[TO BE DETERMINED BY ADOPTING COUNTRY]` |
| Status | Active, deprecated, or retired | Active |
| Open data portal link | Direct link to the machine-readable copy | `[TO BE DETERMINED BY ADOPTING COUNTRY]` |

**Category coverage map.** Every category in the Government Documentation Suite owns at least one form for each document it publishes where the document is a fillable instrument (templates, worksheets, applications, request forms, intake forms, registration forms, returns). The index lists at least the following baseline entries per category, with `[TO BE DETERMINED BY ADOPTING COUNTRY]` for the form identifiers and any country-specific values:

- `government-contracts`: contract award notice, contract modification request, contract closeout form
- `citizen-guides`: public records request form (the master transparency request form referenced in `docs/en/staff-procedures/transparency-publication.md`)
- `regulatory-compliance`: operator license application, annual compliance return
- `staff-procedures`: receipt acknowledgment for the transparency publication workflow
- `branch-operations-manuals`: appointment application for each institution's officers
- `anti-corruption-toolkit`: conflict of interest disclosure, whistleblower intake form, lobby meeting log form
- `election-administration`: voter registration, ballot issuance, referendum petition form
- `financial-fiscal-instruments`: annual budget submission, tax return, fee remittance form
- `court-justice-documents`: case filing form, arbitration request form, restitution worksheet
- `property-land-administration`: parcel registration form, title transfer form, encumbrance registration form
- `privacy-data-protection`: data subject access request form, breach notification form, privacy impact assessment cover sheet
- `civil-registration-toolkit`: birth registration, death registration, marriage registration
- `notarial-authentication-toolkit`: notarial act request, apostille request, electronic signature registration
- `records-and-standards`: records destruction certificate, classification review request, calibration certificate submission form

The remaining categories (international-relations, immigration-border, intellectual-property, financial-sector-licensing, voluntary-sector, education-frameworks, consumer-protection, labor-workplace, digital-government-standards, infrastructure-utility, space-activities, maritime-vessel, energy-sector, defense-military, natural-resource-use, animal-welfare-and-veterinary, emergency-crisis-management, transition-toolkit, legislative-resources) each contribute their own baseline form set per the same pattern.

### Step-by-step application

1. **Identify the form event.** The records officer of the owning category identifies whether a form is being added, revised, renumbered, retired, or moved.
2. **Confirm the statutory authority.** The officer confirms the constitutional or statutory provision the form implements, and verifies that the provision is current. A form without a current statutory authority is retired, not retained.
3. **Apply the transparency default.** The officer classifies the form as public per Constitution, Article 2(16)(a). A form is withheld only if its content falls within one of the three narrow exemptions in Constitution, Article 2(16)(b), and even then the existence of the form remains listed in this index with the exemption noted.
4. **Verify the data protection overlay.** If the form collects personal data as defined in Ordinary Statute 3004(2)(e), the officer sets the personal data flag to yes, links the privacy impact assessment, and confirms that the form collects only the data strictly necessary for the specified purpose per Ordinary Statute 3004(4)(b).
5. **Publish in an open format.** The officer publishes the form in an open standard format per Constitution, Article 2(17), accessible without proprietary software, meeting the accessibility standards, and at no cost.
6. **Update the index within five business days.** The officer updates the master index within five business days of the form event, matching the proactive publication deadline in Constitution, Article 2(16)(e) and Ordinary Statute 7001(8)(e).
7. **Notify bulk users.** The officer notifies registered bulk users (civic technology projects, accessibility services) of the change through the open data portal subscription mechanism.

### Citation basis

Each element of this index traces to a specific provision.

- The transparency default that treats every form as public is Constitution, Article 2(16)(a).
- The narrow exemptions that allow the content of a form to be withheld (but never the existence of the form) are the three categories in Constitution, Article 2(16)(b).
- The machine-readable requirement for both the index and each form is Constitution, Article 2(7)(b).
- The open standards requirement is Constitution, Article 2(17).
- The data protection overlay for forms that collect personal data is Ordinary Statute 3004 in full, with the minimization principle in Section 4(b) and the access right in Section 3(a) being the most cited.
- The proactive publication deadline of five business days for newly finalized documents is Constitution, Article 2(16)(e) and Ordinary Statute 7001(8)(e).
- The personal data definition used in the personal data flag column is Ordinary Statute 3004(2)(e).

### Recordkeeping

This instrument produces records that the records officer of each owning category and the central open data office hold.

- The master index itself is retained permanently in machine-readable format on the open data portal.
- A revision history of every change to the index is retained permanently and is publicly accessible.
- Deprecated and retired forms are retained in an archive for the period set in the records retention schedule, with the form identifier marked as retired so that historical submissions remain traceable.
- The list of registered bulk users is retained by the open data office and is accessible to the Audit Office.
- The annual transparency audit report referenced in Ordinary Statute 3004(4)(e) records the count of forms published, revised, and retired during the year.

## Incentive and loophole guardrails

| Risk | Counter-mechanism |
|---|---|
| Each agency publishes forms on its own site, fragmenting the library | Single master index on the open data portal per Constitution, Article 2(7)(b), with one entry point for all thirty-five categories |
| Forms published in proprietary formats that lock the public into specific software | Open standards required by Constitution, Article 2(17), with each indexed form carrying its format in the format column and accessibility enforced by the digital government standards category |
| Forms collect more personal data than necessary | Personal data flag column exposes collection, privacy impact assessment link is mandatory when the flag is yes, and Ordinary Statute 3004(4)(b) prohibits collection beyond what is strictly necessary |
| Forms silently drift out of sync with their statutory authority | Step two requires confirmation that the cited authority is current, and the annual transparency audit cross-checks authority against current statute |
| Index updated slowly after a form event, leaving the public with stale links | Step six fixes the update window at five business days, matching the proactive publication deadline in Constitution, Article 2(16)(e) and Ordinary Statute 7001(8)(e) |
| Forms hidden from the index by treating them as internal | No form is exempt from listing; even exempt-content forms list their existence with the exemption noted per Constitution, Article 2(16)(b) |
| Bulk access restricted to favored users | Bulk access is open to any requester on the open data portal per Constitution, Article 2(16)(a), and the list of registered bulk users is itself accessible to the Audit Office |
| Translation lag leaves non-official-language speakers without forms | Languages available column exposes the gap, and the review cycle in `docs/TRANSLATION-GUIDE.md` drives prioritization |
| Country-specific values (form identifiers, owning institutions, fees) fabricated | All country-specific values use the exact string `[TO BE DETERMINED BY ADOPTING COUNTRY]` until the adopting country fills them |

## Citations

- Constitution, Article 2(16) (transparency default, narrow exemptions, proactive publication, no blanket official secrets)
- Constitution, Article 2(7) (machine-readable government data, including Section 7(b) on laws, budgets, contracts, regulations, court judgments, and other government documents)
- Constitution, Article 2(17) (open standards)
- Ordinary Statute 3004 (Data Protection and Privacy Act, including the personal data definition in Section 2(e), the minimization principle in Section 4(b), the access right in Section 3(a), and the annual audit in Section 4(e), in `en/national/statutes/03-commercial-and-business.md`)
- Ordinary Statute 7001 (referenced for the five-business-day proactive publication deadline in Section 8(e), in `en/national/statutes/07-property-transport-admin.md`)

## Completeness checklist

- [ ] Title block complete with category, governing provisions, and jurisdiction
- [ ] Purpose and scope section written with one paragraph minimum
- [ ] Toolkit framework section includes all six subsections (purpose, when to use, instrument, step-by-step, citation basis, recordkeeping)
- [ ] Instrument table filled with `[TO BE DETERMINED BY ADOPTING COUNTRY]` for country-specific values
- [ ] Forms library tied to the transparency default in Constitution, Article 2(16), the machine-readable requirement in Constitution, Article 2(7), and the open standards requirement in Constitution, Article 2(17)
- [ ] Incentive and loophole guardrails section enumerates risks with counter-mechanisms
- [ ] Citations section lists every governing provision by exact number
- [ ] No operative legal language outside quotation marks
- [ ] No acronyms, country references, Latin terms, em dashes, or en dashes
- [ ] Numbers written out as words in narrative text
