# Cadastral Survey Standards

**Category**: property-land-administration
**Governing provisions**: Constitution, Article 2(3); Ordinary Statute 7004
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document sets the technical standards every cadastral survey follows when a parcel is first registered, subdivided, consolidated, or has its boundary adjusted. It defines the coordinate reference system, the accuracy classes, the monument requirements, the field procedures, and the digital submission format. Surveyors, registry officials, and landowners use these standards so that every parcel shown on the cadastral map traces back to a measurement whose origin, method, and tolerance are on record.

The standards apply to all surveys submitted to the property registry maintained under the Property Registration Act. They cover the measurement and recording of parcel boundaries on the surface of the earth. They also cover the relationship between the field survey, the cadastral map, and the certificate of title issued under Ordinary Statute 7004(3).

This document does not cover property taxation, which is handled in the financial-fiscal-instruments category. It does not cover zoning ordinances, which are handled in the local model ordinances. It does not cover the valuation of market value for takings compensation, which is governed by Ordinary Statute 7004(5) and Ordinary Statute 7004(7).

## Property administration framework

### Purpose

The purpose of these standards is to ensure that every parcel boundary on the cadastral map is reproducible, verifiable, and tied to a common coordinate reference. When boundaries are reproducible, disputes resolve quickly because two independent surveyors measuring the same line arrive at the same answer within a published tolerance. When boundaries are tied to a common reference, the registry can detect overlaps and gaps automatically.

### When to use

A cadastral survey under these standards is used in the following circumstances:

1. First registration of a parcel that has never been recorded in the property registry.
2. Subdivision of an existing parcel into two or more new parcels.
3. Consolidation of two or more adjacent parcels into a single parcel.
4. Adjustment of a shared boundary between two or more registered parcels.
5. Reinstatement of boundary monuments that have been lost, destroyed, or displaced.
6. Court-ordered boundary determination under Ordinary Statute 7004(6), where a licensed surveyor appointed by the court conducts a field survey and issues a written determination within sixty days.

### Instrument, standard, or worksheet

The standard below is the production-ready cadastral survey specification. An adopting country fills the bracketed fields and applies the standard immediately.

**Coordinate reference system**

All cadastral surveys use a single national coordinate reference system. The system is [TO BE DETERMINED BY ADOPTING COUNTRY], a geocentric reference frame consistent with international terrestrial reference standards. All coordinates are expressed in projected map coordinates using the national map projection [TO BE DETERMINED BY ADOPTING COUNTRY]. Elevations are expressed relative to the national vertical datum [TO BE DETERMINED BY ADOPTING COUNTRY]. Every survey submission records the epoch and the transformation parameters used to convert field observations into the national reference frame.

**Accuracy classes**

Surveys are classified into four accuracy classes based on the positional tolerance of boundary points relative to the national reference frame.

| Class | Positional tolerance (ninety-five percent confidence) | Application |
|---|---|---|
| A | plus or minus ten millimeters | Urban parcels, high-value commercial parcels, strata title unit boundaries |
| B | plus or minus thirty millimeters | Suburban and developed rural parcels |
| C | plus or minus one hundred millimeters | Agricultural and undeveloped rural parcels |
| D | plus or minus five hundred millimeters | Large pastoral and remote parcels exceeding one thousand hectares |

The surveyor selects the class based on the land use of the parcel at the time of survey. The registry rejects any survey whose reported positional confidence does not meet the tolerance for the declared class. A survey that fails the class tolerance is returned to the surveyor for correction before the cadastral map is updated.

**Monument requirements**

Every boundary corner point is marked with a physical monument at the time of survey. Monuments are classified as permanent or temporary. Permanent monuments are required for all class A, B, and C surveys. Temporary monuments are permitted only for class D surveys where the corner falls in terrain that prevents permanent installation.

A permanent monument consists of a durable marker, such as a metal rod driven to a minimum depth of three hundred millimeters below the surface, or a concrete pillar of at least one hundred millimeters square set flush with the ground. Each permanent monument bears a stamped or engraved identifier that links it to the survey submission number in the registry.

A temporary monument consists of a wooden stake or a painted rock cairn. The surveyor records the coordinates of every temporary monument and notes the reason a permanent monument could not be installed.

**Field procedures**

The surveyor follows these field procedures for every cadastral survey:

1. Recover all existing monuments on the parcel and on adjacent parcels that share a boundary.
2. Measure the position of every recovered monument using the national reference frame.
3. Compare the measured position of each recovered monument against its previously recorded coordinates. If the difference exceeds the tolerance for the parcel class, the surveyor records the discrepancy and flags it in the submission.
4. Set new monuments at every boundary corner that has no existing monument.
5. Measure the position of every new monument using the national reference frame.
6. Measure all boundary lines as the straight-line distance and direction between consecutive corner monuments, except where a boundary follows a natural feature such as a river or ridge.
7. Where a boundary follows a natural feature, the surveyor records offset points at intervals not exceeding ten meters along the feature and traces the boundary through those points.

**Digital submission format**

Every survey is submitted to the registry as a digital package. The package contains the following files:

| File | Format | Contents |
|---|---|---|
| Survey plan | Portable document format | Scaled drawing showing parcel boundaries, dimensions, monument identifiers, adjacent parcel references, and the surveyor seal |
| Coordinate file | Machine-readable geographic data format | List of every boundary point with its class, monument type, monument identifier, and coordinate triple (eastings, northings, elevation) in the national reference frame |
| Metadata file | Machine-readable structured data format | Survey submission number, surveyor license number, date of field work, equipment used, accuracy class, coordinate reference epoch, and transformation parameters |
| Discrepancy log | Plain text | Any recovered monument whose measured position differs from its recorded position by more than the class tolerance |

The registry accepts the package through its machine-readable application programming interface. The submission is time-stamped to the second upon receipt, consistent with the priority recording standard in Ordinary Statute 7004(4)(c).

**Surveyor qualifications**

Only a surveyor licensed by a competing private certification body under the framework of the Conformity Assessment and Accreditation Act (Ordinary Statute 3010) conducts a cadastral survey. No government surveyor monopoly exists. The registry maintains a public list of all licensed surveyors and their certification body. Every survey submission bears the digital signature of the licensed surveyor and the seal of the certification body that issued the license.

### Step-by-step application

1. **Engage a surveyor.** The landowner or the party seeking registration contracts a licensed surveyor from the public list maintained by the registry. The surveyor confirms the parcel class and the scope of work.

2. **Conduct the field survey.** The surveyor visits the site, recovers existing monuments, measures positions, sets new monuments, and records all observations against the national reference frame. The field work follows the procedures in the field procedures section above.

3. **Process and check observations.** The surveyor converts field observations into the national coordinate reference frame, computes the positional tolerance for each boundary point, and verifies that the tolerance meets the declared accuracy class. If any point fails, the surveyor re-measures or adjusts the network until the class tolerance is met.

4. **Prepare the digital submission package.** The surveyor assembles the survey plan, coordinate file, metadata file, and discrepancy log into the digital package described above.

5. **Submit to the registry.** The surveyor submits the package through the registry application programming interface. The registry time-stamps the submission to the second.

6. **Registry validation.** The registry runs automated checks on the submission. It verifies that the coordinate reference frame and epoch match the national standard, that every boundary point meets its declared class tolerance, that no boundary overlaps an existing registered parcel, and that the surveyor signature and certification body seal are valid. The registry completes validation within one business day of submission, consistent with Ordinary Statute 7004(4)(c).

7. **Acceptance or rejection.** If the submission passes all checks, the registry updates the cadastral map within ten business days, consistent with the cadastral map update standard in Ordinary Statute 7004(6)(e). If any check fails, the registry returns the submission to the surveyor with a written explanation of the failure. The surveyor corrects and resubmits.

8. **Certificate of title update.** Once the cadastral map is updated, the registry issues or amends the certificate of title under Ordinary Statute 7004(3) to reflect the new or adjusted parcel.

### Citation basis

| Step | Legal authority |
|---|---|
| Step 1, engage a licensed surveyor | Constitution, Article 2(3) (right to property); Ordinary Statute 7004(6)(a) (licensed surveyor appointed for boundary determination) |
| Step 2, conduct field survey using cadastral map and monuments | Ordinary Statute 7004(6)(b) (surveyor conducts field survey using the cadastral map and survey monuments) |
| Step 4, prepare digital submission | Ordinary Statute 7004(3)(d) (registry is fully digital with machine-readable interfaces) |
| Step 5, submit and time-stamp to the second | Ordinary Statute 7004(4)(c) (time of registration recorded to the second) |
| Step 6, registry validation within one business day | Ordinary Statute 7004(4)(c) (registration completed within one business day of submission) |
| Step 7, update cadastral map within ten business days | Ordinary Statute 7004(6)(e) (cadastral map updated within ten business days) |
| Step 8, issue or amend certificate of title | Ordinary Statute 7004(3)(b) (registration of title is conclusive evidence of ownership) |
| Accuracy classes and tolerance rejection | Constitution, Article 2(3) (property rights protected, boundaries must be definite) |
| Surveyor licensing by competing certification bodies | Ordinary Statute 3010 (Conformity Assessment and Accreditation Act); Constitution, Article 2(3) |

### Recordkeeping

The registry retains every digital survey submission package permanently. The cadastral map, as updated by each accepted survey, is itself a permanent record. Every change to the cadastral map is versioned, so the historical state of the map at any past date is recoverable.

The surveyor retains the original field observations and computation files for a period of fifteen years from the date of submission. The certification body that licensed the surveyor retains a record of the license and the surveyor seal for the same period.

All records are stored in machine-readable digital format. The public can access the cadastral map, the certificate of title, and the survey plan of any registered parcel online at no cost, consistent with Ordinary Statute 7004(3)(d). The coordinate file and metadata file are also publicly accessible. The discrepancy log is publicly accessible unless it contains information subject to a judicial sealing order.

Access to records is governed by the transparency default in Constitution, Article 2(16). Any restriction on access traces to a specific legal exemption listed in that article.

## Incentive and loophole guardrails

- **Perverse incentive**: A surveyor could set accuracy tolerances too loose to reduce field work time and cost, producing boundary disputes that generate later litigation. **Counter-mechanism**: The accuracy classes in this standard are fixed and published. The registry rejects any survey whose reported positional confidence does not meet the tolerance for the declared class. Surveys below the threshold are returned before the cadastral map is updated, so no loose survey enters the record.

- **Perverse incentive**: A surveyor could fabricate monument placements or coordinate values to avoid visiting the site. **Counter-mechanism**: Every survey bears the digital signature of the surveyor and the seal of the certification body. The registry runs automated overlap checks against existing parcels, which catch fabricated coordinates that conflict with registered neighbors. The competing certification body framework means a body that certifies dishonest surveyors loses credibility and market share.

- **Perverse incentive**: A government surveyor monopoly could capture the surveying market, raising prices and delaying registrations. **Counter-mechanism**: No government surveyor monopoly exists. Surveyors are licensed by competing private certification bodies under Ordinary Statute 3010. The registry maintains a public list of all licensed surveyors, so landowners choose freely among them.

- **Perverse incentive**: A party could file a survey that deliberately overlaps a neighbor parcel to extort a settlement. **Counter-mechanism**: The registry runs automated overlap detection on every submission. An overlapping survey is rejected before the cadastral map is updated. Boundary disputes that reach court follow the procedure in Ordinary Statute 7004(6), where an independent court-appointed surveyor resolves the conflict within sixty days.

- **Perverse incentive**: The registry could delay cadastral map updates to favor certain landowners or developers. **Counter-mechanism**: Ordinary Statute 7004(6)(e) requires the cadastral map to be updated within ten business days of a final boundary determination. Ordinary Statute 7004(4)(c) requires registration within one business day of a complete submission. Both deadlines are operative and enforceable. The registry is fully digital with machine-readable interfaces, so delays are visible in the submission time-stamp.

- **Perverse incentive**: A surveyor could manipulate the date of a survey submission to gain priority over a competing claim. **Counter-mechanism**: The registry time-stamps every submission to the second upon receipt, consistent with Ordinary Statute 7004(4)(c). Priority among competing encumbrances is determined by the date and time of registration, not by the date of the field survey. The time-stamp is tamper-evident.

## Citations

- Constitution, Article 2(3) (right to property)
- Ordinary Statute 7004 (Property Registration Act), Sections 2(a), 2(f), 3(b), 3(d), 4(c), 6(a), 6(b), 6(e), 7
- Ordinary Statute 3010 (Conformity Assessment and Accreditation Act), for competing surveyor certification

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction fields are filled in
- [x] Purpose and scope section covers what the document does and does not cover in at least two paragraphs
- [x] Framework section includes all six subsections: purpose, when to use, the instrument itself, step-by-step application, citation basis, and recordkeeping
- [x] Each framework subsection contains the production-ready content for this instrument
- [x] All country-specific blanks use the exact placeholder [TO BE DETERMINED BY ADOPTING COUNTRY]
- [x] Incentive and loophole guardrails section lists at least five perverse incentives with concrete counter-mechanisms
- [x] Citations section lists every governing constitutional article, annex, and statute by exact number
- [x] Completeness checklist is present with all items ticked
- [x] No operative legal language (shall, may, must not) appears outside quotation marks
- [x] No acronyms, country references, Latin legal terms, em dashes, or en dashes
- [x] Numbers written out as words except structural section numbers
- [x] The purpose section identifies the specific documents produced by this category
- [x] The scope section names at least one related category that covers excluded topics
- [x] Each guardrail names a specific perverse incentive paired with a concrete counter-mechanism
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The instrument itself is production-ready with all fields filled except country-specific values
- [x] Country-specific values use only the exact placeholder text without variation
- [x] The step-by-step application proceeds in chronological order from initiation to completion
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] No template content is operative legal language; guidance text uses normal prose
- [x] The framework body type (standards) is consistent throughout the document
- [x] Cross-references follow the format: Constitution, Article X(Y); Ordinary Statute NNNN; Annex N(M)
