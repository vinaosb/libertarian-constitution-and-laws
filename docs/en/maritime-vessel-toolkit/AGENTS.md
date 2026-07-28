# docs/en/maritime-vessel-toolkit/

Production-ready documents for vessel registration, maritime liability, port operations, flag-state obligations, salvage and wreck handling, and marine pollution response. Maritime regulators, port authorities, and vessel registry staff use these to administer maritime activities under the constitutional framework.

## What this directory is for

The framework operates an open vessel registry with continuous electronic database access. Maritime security, port operations, and marine environmental protection each have dedicated statutes. This directory provides the operational documents that administer those functions.

The framework treats marine pollution as aggression against the commons, not merely a regulatory violation. Vessel registration is open and non-discriminatory, and registry errors carry strict liability. Each document here operationalizes those principles with specific procedures, deadlines, and liability allocations.

## Structure

```
docs/en/maritime-vessel-toolkit/
├── _template.md                      Structural skeleton for all documents here
├── vessel-registration.md            Registry procedures and standards
├── maritime-liability-framework.md   Liability allocation for maritime harm
├── port-operations-standards.md      Port entry, docking, and operations
├── flag-state-obligations.md         Flag state responsibilities
├── salvage-and-wreck.md             Salvage rights and wreck removal
└── marine-pollution-response.md      Pollution incident response
```

## Conventions

Follow the parent `docs/en/AGENTS.md` conventions. Additional rules for this category:

- Vessel registration affirms open registry and non-discrimination.
- Maritime liability follows strict liability for registry errors per Ordinary Statute 7005.
- Marine pollution is framed as aggression against the commons, not a routine regulatory matter.
- Each document cites its governing provisions: vessel registry and transport (Ordinary Statute 7005), maritime security (Ordinary Statute 7007), marine ecosystems (Ordinary Statute 6007).
- Use `[TO BE DETERMINED BY ADOPTING COUNTRY]` for all country-specific values (port names, authority names, territorial sea coordinates).

## What lives elsewhere

- Legal text governing maritime: `en/national/statutes/07-property-transport-admin.md` (Ordinary Statutes 7005, 7007)
- Marine environmental statutes: `en/national/statutes/06-environmental-and-natural-resources.md` (Ordinary Statute 6007)
- International treaty obligations: `en/national/treaties/`
- Parent index: `docs/en/README.md`
- Template skeleton: `_template.md` in this directory

## Gotchas

- The vessel registry is open, meaning no nationality restriction on vessel owners. Do not add restrictions the statute does not contain.
- Strict liability for registry errors is a deliberate design choice. Do not soften it with immunity clauses.
- Marine pollution response overlaps with environmental compliance in `docs/en/regulatory-compliance/`. Keep operational response here and compliance guidance there.
- Flag-state obligations reference international treaties. Verify treaty citations against `en/national/treaties/` before publishing.
