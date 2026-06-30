# Parameterized Content Modules

> Part of the Libertarian Legal Framework.

Parameterized content modules used to generate regional charters and local ordinances through the framework composition system. Modules contain variables (such as `{{disposal_site_standards}}`) that are resolved at generation time using configuration files from [`en/configs/`](../configs/).

## Structure

Four module categories:

- `floor/`: Mandatory minimum standards that every governance level must meet or exceed
- `governance/`: Regional governance modules (charters, councils, inter-regional coordination)
- `governance-local/`: local governance modules (councils, service districts, local charters)
- `services/`: Service delivery modules (education, healthcare, transport, utilities)

## How to use

See [docs/FRAMEWORK-ARCHITECTURE.md](../../docs/FRAMEWORK-ARCHITECTURE.md) for the composition model and variable resolution rules.

To regenerate charters and ordinances from modules:

```powershell
pwsh tools/generate-framework.ps1 -Config standard-3level
```

## Cross-references

- Back to: [English Index](../README.md)
- [Framework Architecture](../../docs/FRAMEWORK-ARCHITECTURE.md)
- [Governance Configs](../configs/)
