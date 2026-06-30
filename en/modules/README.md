# Parameterized Content Modules

> Part of the Libertarian Legal Framework.

Parameterized content modules used to generate regional charters and local ordinances through the framework composition system. Modules contain variables (such as `{{council_name}}`) that are resolved at generation time using configuration files from [`en/configs/`](../configs/).

## Structure

Four module categories, each in its own subdirectory:

### `floor/` (5 modules)

Mandatory minimum standards that every governance level must meet or exceed.

- `economic-floor.md`: Minimum economic rights and property protections
- `procedural-floor.md`: Minimum due process and procedural protections
- `rights-floor.md`: Minimum individual rights that no level may reduce
- `regional-floor-acceptance.md`: Regional-level acceptance of national floors
- `local-floor-acceptance.md`: Local-level acceptance of national and regional floors

### `governance/` (5 modules)

Regional governance modules for the standard 3-level configuration.

- `amendment-process.md`: Regional charter amendment procedures
- `budget-framework.md`: Regional budget and fiscal framework
- `council-procedures.md`: Regional council operating procedures
- `personnel-framework.md`: Regional civil service and personnel rules
- `transparency-rules.md`: Regional transparency and public records rules

### `governance-local/` (5 modules)

Local governance modules for the compact 2-level configuration.

- `amendment-process.md`: Local charter amendment procedures
- `budget-framework.md`: Local budget and fiscal framework
- `council-procedures.md`: Local council operating procedures
- `personnel-framework.md`: Local personnel and staffing rules
- `relationship-to-higher-level.md`: Local relationship to national government (no regional tier)

### `services/` (6 modules)

Service delivery modules shared across both governance levels.

- `education-delivery.md`: Education service delivery standards
- `fire-response.md`: Fire protection and emergency response coordination
- `healthcare-delivery.md`: Healthcare service delivery standards
- `transport-coordination.md`: Transport infrastructure coordination
- `waste-collection.md`: Solid waste collection and disposal
- `water-supply.md`: Drinking water supply and distribution

Also at this level: `delegation-table.md` (which governance level holds which power).

## How to use

See [docs/FRAMEWORK-ARCHITECTURE.md](../../docs/FRAMEWORK-ARCHITECTURE.md) for the composition model and variable resolution rules.

To regenerate charters and ordinances from modules:

```powershell
pwsh tools/generate-framework.ps1 -Config en/configs/standard-3level.yml
pwsh tools/generate-framework.ps1 -Config en/configs/compact-2level.yml
```

## Cross-references

- Back to: [English Index](../README.md)
- [Framework Architecture](../../docs/FRAMEWORK-ARCHITECTURE.md)
- [Governance Configs](../configs/)
- [Module Authoring Guide](AGENTS.md) (template syntax, two-config model, gotchas)
