# docs/en/digital-government-standards/

Production-ready standards for digital government services, digital identity, open data publication, cybersecurity, and spectrum allocation. Government technology staff, data officers, and cybersecurity teams use these to build and operate digital infrastructure under the constitutional framework.

## What this directory is for

The constitution treats digital rights as first-class protections. Machine-readable government data is a mandate, not a convenience. Digital identity control belongs to the individual, not the state. Encryption is protected, and no backdoor is permitted. This directory translates those mandates into operational standards.

Each document here gives an adopting country the technical and procedural baseline for running government digital services. The standards cover identity systems, service delivery, open data, incident response, spectrum, and data formats. They favor open formats, interoperability, and citizen control over vendor lock-in and centralized surveillance.

## Structure

```
docs/en/digital-government-standards/
├── _template.md                            Structural skeleton for all standards here
├── digital-identity-implementation.md      Identity systems under citizen control
├── e-government-service-standards.md       Online service delivery baselines
├── open-data-publication-standards.md      Machine-readable data publishing
├── cybersecurity-incident-response.md      Breach detection and response
├── spectrum-allocation-procedures.md       Radio frequency assignment
└── machine-readable-data-specification.md  Data format and endpoint standards
```

## Conventions

Follow the parent `docs/en/AGENTS.md` conventions. Additional rules for this category:

- Every standard affirms citizen data portability and rejects vendor lock-in.
- Every standard affirms encryption rights and rejects backdoor mandates.
- Each document cites its governing provisions: machine-readable data (Constitution, Article 2(7)), digital identity control (Constitution, Article 2(8)), encryption (Constitution, Article 2(6)), network infrastructure (Annex 13).
- Use `[TO BE DETERMINED BY ADOPTING COUNTRY]` for all country-specific values (domain names, authority names, technical thresholds beyond constitutional minimums).

## What lives elsewhere

- Legal text governing digital rights: `en/national/` (constitution, statutes, annexes)
- Privacy operational tools: `docs/en/privacy-data-protection/`
- Network infrastructure legal framework: Annex 13 in `en/national/annexes/`
- Parent index: `docs/en/README.md`
- Template skeleton: `_template.md` in this directory

## Gotchas

- Do not treat digital identity as a state-issued surveillance identifier. The constitution frames identity control as an individual right, not a government tracking tool.
- Spectrum allocation procedures reference Annex 13 network infrastructure. Verify cross-references before finalizing thresholds.
- Cybersecurity incident response overlaps with the privacy breach notification in `docs/en/privacy-data-protection/`. Coordinate the two documents so they do not contradict each other.
- Open data standards cite the machine-readable mandate. Do not soften the format requirements to accommodate proprietary vendors.
