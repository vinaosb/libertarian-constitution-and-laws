# docs/en/space-activities-toolkit/

Production-ready documents for space launch licensing, object registration, debris mitigation, resource rights claims, satellite spectrum coordination, and space liability. Space regulatory staff and licensing officers use these to administer space activities under the constitutional framework.

## What this directory is for

The framework has a dedicated space statute and resource provisions. Space activities fall under enumerated national functions, and the framework treats orbital resources through first-use claims rather than sovereign appropriation. This directory provides the operational documents that administer those activities.

Each document covers a specific operational domain: licensing launches, registering objects, mitigating orbital debris, claiming resource rights, coordinating spectrum, and allocating liability for harm. The documents enforce registration deadlines (sixty days for standard objects, thirty days for small satellites) and require debris mitigation as a condition of licensing.

## Structure

```
docs/en/space-activities-toolkit/
├── _template.md                       Structural skeleton for all documents here
├── space-launch-licensing.md          Launch authorization procedures
├── space-object-registration.md       Object registry and deadlines
├── orbital-debris-mitigation.md       Debris prevention standards
├── space-resource-rights-claim.md     First-use resource claims
├── satellite-spectrum-coordination.md Frequency coordination procedures
└── space-liability-framework.md       Liability for space-caused harm
```

## Conventions

Follow the parent `docs/en/AGENTS.md` conventions. Additional rules for this category:

- Resource rights claims use first-use principles, not sovereign appropriation.
- Debris mitigation is treated as anti-negative-externality protection, not optional guidance.
- Each document cites its governing provisions: space activities (Ordinary Statute 7011), space resource rights (Annex 3), registration deadlines per Ordinary Statute 7011.
- Use `[TO BE DETERMINED BY ADOPTING COUNTRY]` for all country-specific values (launch site coordinates, authority names).

## What lives elsewhere

- Legal text governing space activities: `en/national/statutes/07-property-transport-admin.md` (Ordinary Statute 7011)
- Territory and environment annex: `en/national/annexes/`
- Spectrum allocation procedures: `docs/en/digital-government-standards/spectrum-allocation-procedures.md`
- Parent index: `docs/en/README.md`
- Template skeleton: `_template.md` in this directory

## Gotchas

- Registration deadlines (sixty days standard, thirty days small satellites) come from Ordinary Statute 7011. Verify the exact numbers against the statute before publishing.
- Resource rights claims reject sovereign land-grab in space. The framework uses first-use, not territorial assertion.
- Satellite spectrum coordination overlaps with the spectrum allocation procedures in `docs/en/digital-government-standards/`. Coordinate the two documents.
- Space liability follows the general liability-for-harm principle. Do not introduce caps or immunities not present in the statute.
