# en/modules/

Parameterized content modules used by the framework generation system to compose regional and local charters. This is a **template authoring domain**, not operative legal text. The rules here are different from and complementary to the rest of `en/`.

## What this directory is for

Modules contain reusable legal text with parameter placeholders. A YAML configuration in `en/configs/` supplies parameter values. `tools/generate-framework.ps1` substitutes parameters and resolves conditionals to produce a finished charter (for example, a regional charter or a local ordinance code).

A module is a fragment that will be assembled into a deliverable. The deliverable must obey all the universal drafting rules in root `AGENTS.md`. The fragment, while sitting here, must obey the template syntax below.

## Structure

```
en/modules/
├── README.md                     # Module index
├── delegation-table.md           # Which governance level holds which power
├── floor/                        # Mandatory minimums every level must meet or exceed
│   ├── economic-floor.md
│   ├── procedural-floor.md
│   ├── rights-floor.md
│   ├── regional-floor-acceptance.md
│   └── local-floor-acceptance.md
├── governance/                   # Regional governance modules (standard 3-level config)
│   ├── amendment-process.md
│   ├── budget-framework.md
│   ├── council-procedures.md
│   ├── personnel-framework.md
│   └── transparency-rules.md
├── governance-local/             # local governance modules (compact 2-level config)
│   ├── amendment-process.md
│   ├── budget-framework.md
│   ├── council-procedures.md
│   ├── personnel-framework.md
│   └── relationship-to-higher-level.md
└── services/                     # Service delivery modules shared across levels
    ├── education-delivery.md
    ├── healthcare-delivery.md
    ├── transport-coordination.md
    ├── waste-collection.md
    ├── water-supply.md
    └── fire-response.md
```

The four subdirectories map to the framework architecture. Floor modules set minimums. Governance modules produce regional charters under the standard 3-level configuration. Governance-local modules produce local charters under the compact 2-level configuration. Services modules supply shared service delivery language composed into both.

## Template syntax

Three constructs, all double-brace. No whitespace inside the braces.

| Construct | Meaning | Example |
|---|---|---|
| `{{parameter_name}}` | Variable substitution from the YAML config | `{{council_name}}` |
| `{{#if parameter_name}}...{{/if}}` | Conditional section, included only when parameter is truthy | `{{#if has_regional}}...{{/if}}` |
| `{{#regional}}...{{/regional}}` | Region-scoped conditional, included only under the standard 3-level configuration | `{{#regional}}...{{/regional}}` |

Parameter names use lowercase with underscores (`minimum_enrollment_age`, never `MinimumEnrollmentAge`). They must match the keys in `en/configs/*.yml`.

## Two configurations

| Configuration | File | Levels | Uses |
|---|---|---|---|
| Standard 3-level | `en/configs/standard-3level.yml` | National, regional, local | `floor/`, `governance/`, `services/`, `delegation-table.md` |
| Compact 2-level | `en/configs/compact-2level.yml` | National, local only | `floor/`, `governance-local/`, `services/`, `delegation-table.md` |

Under the compact configuration, all regional parameters are null and every `{{#regional}}...{{/regional}}` block is omitted. The `relationship-to-higher-level.md` module in `governance-local/` exists specifically because there is no regional layer to defer to.

## Generation

```powershell
pwsh -File tools/generate-framework.ps1 -Config en/configs/standard-3level.yml
pwsh -File tools/generate-framework.ps1 -Config en/configs/compact-2level.yml
```

Output goes to `build/` and includes a generation report listing every substitution made and every conditional resolved.

## What lives elsewhere

- Full template engine spec, parameter reference, and assembly order: `docs/FRAMEWORK-ARCHITECTURE.md`. Read it before adding or modifying a module.
- Configuration parameter values: `en/configs/` and `en/configs/README.md`.
- Generator implementation: `tools/generate-framework.ps1` (624 lines, see `tools/AGENTS.md`).
- Universal drafting rules that the rendered output must obey: root `AGENTS.md`.

## Gotchas

- A parameter referenced in a module but missing from a YAML config is a generation error, not a silent skip. Verify new parameters against both configuration files.
- Floor modules are mandatory minimums. A higher level may exceed them but must not undercut them. Modules in `services/` and `governance/` must not contradict `floor/`.
- The compact configuration does not include regional modules. Do not add a regional-only parameter to a governance-local module.
- After editing a module, regenerate both configurations and inspect `build/generation-report.md` for unexpected substitutions.
