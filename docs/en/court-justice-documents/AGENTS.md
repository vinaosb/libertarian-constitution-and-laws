# docs/en/court-justice-documents/

Judicial operation tools covering criminal and civil procedure, arbitration accreditation, sentencing, and court record management. These documents help court staff and justice officials apply the procedural statutes day to day.

## What this directory is for

The constitution creates a court system with private arbitration as the default dispute resolution mechanism. This directory provides quick-reference guides, worksheets, and standards that court clerks, judges, and arbitration bodies need to operate. The sentencing guidelines worksheet, for example, maps the penalty ranges in Article 7 of the constitution to concrete calculations.

These are practical tools, not legal texts. They reference specific articles and statutes by number and explain how to apply them in routine situations.

## Structure

```
docs/en/court-justice-documents/
  _template.md                              Structural skeleton for all documents
  AGENTS.md                                This file
  criminal-procedure-quick-reference.md     Step-by-step criminal case flow
  civil-procedure-quick-reference.md       Step-by-step civil case flow
  arbitration-body-accreditation-standards.md  Standards for private arbitrators
  sentencing-guidelines-worksheet.md         Maps Article 7 penalty ranges
  court-record-sealing-unsealing.md          Procedures for sealed records
  juvenile-procedures.md                     Age-specific justice procedures
  victim-notification.md                     Victim rights and notification steps
  restitution-calculation-worksheet.md       Quantifiable harm calculations
  private-investigator-reporting.md          Requirements for investigator reports
```

## Conventions

Follow the general conventions in `docs/en/AGENTS.md`. In addition:

- Cite Constitution, Article 7 for criminal procedure and penalty ranges.
- Cite Ordinary Statutes 2001 and 2003 for civil procedure, and Ordinary Statute 2002 for criminal procedure.
- Cite Constitution, Article 6(12) for arbitration provisions.
- The sentencing guidelines worksheet must map directly to the ranges specified in Article 7.
- Include an "Incentive and loophole guardrails" section addressing prosecutorial overreach and plea-pressure risks.

## What lives elsewhere

- Constitutional criminal and judicial provisions: `en/national/constitution/07-criminal-justice-punishment.md`
- Procedural statutes: `en/national/statutes/02-criminal-civil-procedural.md`
- Constitution, Article 6(9) (freedom of contract, arbitration default): `en/national/constitution/06-citizenship-emergency-secession.md`
- Branch operations manual for the Constitutional Court: `docs/en/branch-operations-manuals/constitutional-court.md`
- Staff procedures for court clerks: `docs/en/staff-procedures/court-clerk.md`
- Parent conventions: `docs/en/AGENTS.md`

## Gotchas

- Arbitration is the default, not an exception. The framework treats private arbitration as the primary dispute mechanism, with state courts as a backup. Do not write documents that assume state courts are the default.
- The sentencing worksheet interacts with the criminal procedure quick reference. Penalty ranges and procedural timelines must stay consistent between the two documents.
- Record sealing interacts with the privacy and data protection toolkit. Ensure sealing criteria align with the data subject access procedures in `docs/en/privacy-data-protection/`.