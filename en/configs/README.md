# Governance Configuration Files

> Part of the Libertarian Legal Framework.

Governance configuration files that define which modules are included and how variables are resolved for different governance setups. Each configuration maps module variables to concrete values and selects which modules apply at each level.

## Configurations

- `standard-3level.yml`: Three-level governance (national, regional, local). The default configuration for countries that want regional autonomy with a full local government layer.
- `compact-2level.yml`: Two-level governance (national, local). For small countries that do not need a regional tier; local authorities handle regional-scale functions directly.

## How to use

Pass a configuration file to the generation script:

```powershell
# Three-level (national, regional, local)
pwsh tools/generate-framework.ps1 -Config standard-3level

# Two-level (national, local only)
pwsh tools/generate-framework.ps1 -Config compact-2level
```

## Cross-references

- Back to: [English Index](../README.md)
- [Content Modules](../modules/)
- [Framework Architecture](../../docs/FRAMEWORK-ARCHITECTURE.md)
