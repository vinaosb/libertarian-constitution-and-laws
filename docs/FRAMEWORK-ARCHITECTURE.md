# Framework Architecture

> Part of the Libertarian Legal Framework.

## Overview

The modular framework generates governance charters from parameterized content modules. A charter is a complete, self-contained document that a region or locality can adopt as its governing instrument. The framework produces two output files:

- **Regional Charter** (`en/regional/model-charter.md`): the charter for the intermediate level of government, generated only under the standard configuration.
- **Local Charter** (`en/local/model-charter.md`): the charter for the lowest level of government, generated under both configurations.

Two configurations control the output:

| Configuration | Levels | Regional charter | Local charter |
|---|---|---|---|
| Standard (3-level) | national, regional, local | yes | yes |
| Compact (2-level) | national, local | no | yes |

The compact configuration exists for small countries that do not need a regional level. When regional government is removed, its framework functions are absorbed by the national level and its delivery functions move to the local level.

Modules define reusable governance templates with configurable parameters. The build script substitutes real values from a YAML configuration file into each module's placeholders, then assembles the modules into a complete charter document.

## Architecture

```
en/
  configs/                          # YAML configuration files
    standard-3level.yml
    compact-2level.yml
  modules/
    governance/                     # Regional governance modules (standard only)
      amendment-process.md
      budget-framework.md
      council-procedures.md
      personnel-framework.md
      transparency-rules.md
    governance-local/               # Local governance modules (both configs)
      amendment-process.md
      budget-framework.md
      council-procedures.md
      personnel-framework.md
      relationship-to-higher-level.md
    services/                       # Service delivery modules (both configs)
      education-delivery.md
      fire-response.md
      healthcare-delivery.md
      transport-coordination.md
      waste-collection.md
      water-supply.md
    floor/                          # Floor acceptance modules (both configs)
      economic-floor.md
      local-floor-acceptance.md
      procedural-floor.md
      regional-floor-acceptance.md
      rights-floor.md
    delegation-table.md             # Service delegation matrix (both configs)
tools/
  generate-framework.ps1           # Assembly script
build/
  generation-report.md             # Generated report (output of build)
```

### Directory roles

**`en/modules/governance/`**: Regional governance modules. These are used only when the standard configuration is active. Each module addresses one aspect of regional government (council procedures, budget, personnel, amendment, and transparency). The parameters in these modules reference values from the `regional:` section of the config YAML.

**`en/modules/governance-local/`**: Local governance modules. These are the active governance set when the compact configuration is used, because the compact config has no regional level. When the standard configuration is active, the `relationship-to-higher-level.md` module from this directory is still pulled into the local charter as an appendix.

**`en/modules/services/`**: Service delivery modules. Used in both configurations. Each module covers one service (education, healthcare, water, waste, fire, and transport). These modules carry their own parameters for service-specific thresholds and standards, which are substituted from the config YAML.

**`en/modules/floor/`**: Floor acceptance modules. Used in both configurations. These declare the minimum rights and protections that subordinate governments must accept. Floor modules have few or no parameters because they state constitutional minimums that do not vary by configuration.

**`en/modules/delegation-table.md`**: The service delegation matrix. Included in both charters. Shows which level is responsible for each service under the active configuration. This module has no parameters.

**`en/configs/`**: YAML configuration files. Each file defines the parameter values for one governance configuration. The build script reads the config file, extracts parameters, and substitutes them into modules.

**`tools/generate-framework.ps1`**: The assembly script. Reads a config, loads modules, applies the template engine, and writes the assembled charters plus a generation report.

## Template Engine

The build script processes each module through a two-pass template engine. First, conditional sections are resolved. Then, simple substitution is applied, so tokens inside kept conditional branches are substituted.

Unresolved tokens (those with no value in the active configuration) are left in the output. The generation report lists them so they can be caught during review.

### Simple substitution

Syntax: `{{parameter_name}}`

The token is replaced with the value from the active YAML config. If the parameter has no value in the active scope, the token is left as-is in the output.

Example module text:

```
The {{council_name}} shall convene at least {{meeting_frequency}} regular sessions per year.
```

With the standard config, this renders as:

```
The Regional Council shall convene at least 4 regular sessions per year.
```

### Conditional sections

Syntax:

```
{{#if condition}}content when true{{else}}content when false{{/if}}
```

The `{{else}}` block is optional. If omitted, the false case produces nothing.

Supported conditions:

| Condition | Resolved by |
|---|---|
| `regional` | The `has_regional` flag in the config YAML (true when standard, false when compact) |
| Any parameter name | The parameter value in the active scope. Empty string or `false` means the condition is not met. Any other value means it is met. |

The conditional markers (`{{#if ...}}`, `{{else}}`, `{{/if}}`) are removed from the output. Only the content of the matched branch remains.

Example from `relationship-to-higher-level.md`:

```
{{#if regional}}
## Relationship to Regional Government

The {{locality_name}} acknowledges the authority of the {{regional_name}} Region.
{{else}}
## Relationship Directly to National Government

In the absence of a regional level, the {{locality_name}} coordinates directly with national authorities.
{{/if}}
```

Under the standard config, the first branch is kept. Under the compact config, the second branch is kept. The markers are stripped.

### Inline conditionals

Conditionals can appear inline within a sentence:

```
Disputes between this locality and the {{#if regional}}regional{{else}}national{{/if}} government shall be resolved through binding arbitration.
```

Under standard: "...and the regional government..." Under compact: "...and the national government..."

Nested conditionals are supported by the build script (up to ten levels of nesting), but no shipped modules use them.

## Configuration Files

Configuration files live in `en/configs/` and use YAML format. Each file has three sections.

### Top-level keys

| Key | Required | Description |
|---|---|---|
| `config_name` | yes | Identifier for the configuration. Used in the generated header and report. |
| `description` | yes | Human-readable description of the configuration. |
| `has_regional` | yes | `true` for standard, `false` for compact. Controls which governance set is used and which conditional branches are kept. |
| `include_floor` | yes | Whether to include floor modules. Always `true` in shipped configs. |

### Regional section

```yaml
regional:
  name: "Regional"
  council_name: "Regional Council"
  meeting_frequency: 4
  # ... more parameters
```

These parameters populate the `{{...}}` tokens in `en/modules/governance/` modules. In the compact configuration, all regional parameters are set to `null`, which causes the build script to skip them. The tokens stay unresolved and the regional charter is not generated.

### Local section

```yaml
local:
  name: "Local"
  council_name: "Local Council"
  meeting_frequency: 12
  # ... more parameters
```

These parameters populate the `{{...}}` tokens in `en/modules/governance-local/` modules and in the local charter.

### Parameter scoping

The build script constructs two parameter maps.

- **Regional scope**: top-level keys plus regional section keys. Used to render the regional charter.
- **Local scope**: top-level keys plus local section keys. Used to render the local charter.

Both scopes also receive a `regional_name` alias when `regional.name` has a value, so that local modules can reference the region by name (for example, in `relationship-to-higher-level.md`).

## Adding a New Module

### 1. Create the module file

Place a `.md` file in the appropriate subdirectory under `en/modules/`:

- `governance/` for regional-only governance content
- `governance-local/` for local governance content (used when compact is active)
- `services/` for service delivery content
- `floor/` for floor acceptance content

### 2. Use parameter placeholders

Write the module content using `{{parameter_name}}` for any value that should come from the configuration. Use `{{#if regional}}...{{else}}...{{/if}}` for content that differs between standard and compact.

### 3. Reference the parameter in config YAML

Add the parameter to `en/configs/standard-3level.yml` and `en/configs/compact-2level.yml` under the appropriate section (`regional:` or `local:`). If the parameter is only relevant to one configuration, set it to `null` in the other.

### 4. Test

Run the build script with each configuration and inspect the generation report for unresolved tokens:

```powershell
.\tools\generate-framework.ps1 -Config standard-3level -Verbose
.\tools\generate-framework.ps1 -Config compact-2level -Verbose
```

The build script automatically picks up new `.md` files in the module directories. There is no registration step. However, the preferred ordering arrays in the build script (`$governanceOrder`, `$governanceLocalOrder`, `$servicesOrder`) control the sequence of modules in the assembled charter. If the new module should appear at a specific position, add its filename to the appropriate ordering array in `tools/generate-framework.ps1`. If it is not listed there, it is appended alphabetically after all preferred modules.

## Adding a New Configuration

### 1. Create the config file

Add a new `.yml` file in `en/configs/`. The filename becomes the configuration identifier.

### 2. Set the regional flag

Set `has_regional` to `true` or `false`. This determines which governance module set is used and which conditional branches are kept in the output.

### 3. Define all parameters

Include values for every parameter used by any module. If a parameter is missing, the token will remain unresolved in the output. The generation report will list it under "Unresolved Placeholders."

### 4. Run the build

```powershell
.\tools\generate-framework.ps1 -Config your-config-name -Verbose
```

The output goes to `en/regional/model-charter.md` and `en/local/model-charter.md` (regional only if `has_regional` is `true`). A generation report is written to `build/generation-report.md`.

## Assembly Order

The build script assembles each charter from modules in a defined order. Modules are separated by horizontal rules (`---`) in the output. Module headings are demoted by one level (H1 becomes H2, H2 becomes H3, and so on) so the charter itself has a single H1 title.

### Regional charter (standard only)

1. Charter header (generated, includes config name and timestamp)
2. Regional floor acceptance (`floor/regional-floor-acceptance.md`)
3. Governance modules from `governance/` in preferred order:
   - council-procedures
   - budget-framework
   - personnel-framework
   - amendment-process
   - transparency-rules
4. Service modules from `services/` in preferred order:
   - education-delivery
   - healthcare-delivery
   - water-supply
   - waste-collection
   - fire-response
   - transport-coordination
5. Delegation table (`delegation-table.md`)

### Local charter (both configs)

1. Charter header (generated, includes config name and timestamp)
2. Local floor acceptance (`floor/local-floor-acceptance.md`)
3. Governance modules:
   - Standard config: modules from `governance/` (same set as the regional charter)
   - Compact config: modules from `governance-local/` in preferred order:
     - council-procedures
     - budget-framework
     - personnel-framework
     - amendment-process
     - transparency-rules (if present)
     - relationship-to-higher-level
4. Relationship to higher level (`governance-local/relationship-to-higher-level.md`):
   - Under standard config, appended separately (not part of the governance/ set)
   - Under compact config, already included as the last governance-local module
5. Service modules from `services/` (same set for both configs)
6. Delegation table (`delegation-table.md`)

## Migration Between Configs

Switching from standard to compact (or vice versa) changes which modules are included and how conditionals are resolved.

| Aspect | Standard (3-level) | Compact (2-level) |
|---|---|---|
| Regional governance modules | Included in regional charter, also in local charter | Not included anywhere |
| Regional floor acceptance | Included in regional charter | Not included anywhere |
| Local governance set | Uses `governance/` modules with regional scope | Uses `governance-local/` modules with local scope |
| Relationship to higher level | References regional government | References national government directly |
| Regional service parameters | Regional scope values | Not applicable (regional scope does not exist) |
| Delegation table | Shows regional responsibility for framework services | Shows national responsibility for framework services |

When migrating from standard to compact, several changes occur:

- The regional charter is no longer generated. Any content specific to the regional level is dropped.
- Regional framework services (education, healthcare, water, transport coordination) have their framework-setting authority moved to the national level. Delivery remains at the local level.
- The local charter switches from the `governance/` module set to the `governance-local/` module set. The content of these modules is similar but the parameter values are drawn from the local section of the config instead of the regional section.
- Floor acceptance in the local charter changes from acknowledging both the constitution and the regional charter to acknowledging only the constitution and national statutes.
- Mutual aid and coordination functions (fire, transport) that were regional responsibilities are absorbed by the local level or handled directly between local authorities.

When migrating from compact to standard, the reverse applies:

- A new regional charter is generated. The regional governance modules receive regional-scope parameter values.
- The local charter switches to the `governance/` module set with regional-scope values.
- A relationship-to-regional-government section replaces the relationship-directly-to-national section in the local charter.
- Service delegation moves framework functions from national back to regional, keeping delivery at local.

## Generation Report

Every run of the build script produces `build/generation-report.md`. This report contains:

- The configuration used and its description
- The `has_regional` flag value
- A list of all modules included (floor, governance, services, other)
- The output file paths
- A table of all parameters available in each scope
- A list of unresolved placeholders (tokens left in the output because no value was found)

Check the unresolved placeholders section after every build. Any token listed there is either missing from the config YAML or was intended for a different scope.

## Module Reference

### Floor modules (`en/modules/floor/`)

| Module | Parameters | Config dependency | Description |
|---|---|---|---|
| `economic-floor.md` | none | none | Economic freedoms that subordinate governments must preserve, including freedom of contract, occupation, commerce, prohibition on protectionist barriers, and sound money. |
| `local-floor-acceptance.md` | `regional_name` | conditional on `regional` | Declaration that the local charter accepts the supremacy of the constitution. When regional is true, also accepts the regional charter as an intermediate level. |
| `procedural-floor.md` | none | none | Procedural protections for criminal proceedings, including fair trial, presumption of innocence, prohibition on retroactive criminal laws and bills of attainder, double jeopardy, right to counsel, search and seizure rules, and government liability. |
| `regional-floor-acceptance.md` | none | none | Declaration that the regional charter accepts the supremacy of the constitution and the non-aggression principle as the floor below which no regional legislation may fall. |
| `rights-floor.md` | none | none | Negative rights that subordinate governments must preserve, including speech, association, religion, property, privacy, and movement. |

### Governance modules, regional (`en/modules/governance/`)

Used in the standard configuration only. Parameters are drawn from the `regional:` section of the config YAML.

| Module | Parameters | Description |
|---|---|---|
| `amendment-process.md` | `amendment_threshold`, `council_name`, `amendment_interval_days`, `amendment_review_days` | Procedure for amending the regional charter (two consecutive votes at a specified supermajority with a minimum interval and public review period). |
| `budget-framework.md` | `council_name`, `budget_deadline_months`, `fiscal_year_start_month`, `revenue_sources`, `audit_days` | Budget cycle, revenue sources, and audit deadline. |
| `council-procedures.md` | `council_name`, `meeting_frequency`, `special_session_petition_threshold`, `executive_title`, `vote_record_days` | Meeting frequency, quorum, special session petition, and vote publication timing. |
| `personnel-framework.md` | `council_name`, `compensation_cap`, `removal_threshold` | Staff appointments, council compensation cap (as a percentage of median income), and removal for cause. |
| `transparency-rules.md` | `council_name`, `records_access_days`, `meeting_notice_days` | Public records access timeline and meeting notice requirements. |

### Governance modules, local (`en/modules/governance-local/`)

Used as the active governance set in the compact configuration. The `relationship-to-higher-level.md` module is also pulled into the standard local charter.

| Module | Parameters | Config dependency | Description |
|---|---|---|---|
| `amendment-process.md` | `amendment_threshold`, `amendment_interval_days`, `amendment_review_days` | none | Local charter amendment procedure (same structure as regional, different parameter values). |
| `budget-framework.md` | `council_name`, `budget_deadline_months`, `revenue_sources`, `audit_days` | none | Local budget cycle, revenue sources, and audit deadline. |
| `council-procedures.md` | `council_name`, `meeting_frequency`, `special_session_petition_count`, `vote_record_days` | none | Local meeting rules. Uses a petition count (number of residents) instead of a percentage threshold. |
| `personnel-framework.md` | `council_name`, `compensation_cap`, `removal_threshold` | none | Local staff, compensation, and removal. |
| `relationship-to-higher-level.md` | `locality_name`, `regional_name`, `shared_services_regional`, `shared_services_national` | conditional on `regional` | Describes the local authority's relationship to the level above it. Under standard, references the regional government. Under compact, references the national government directly. |

### Service modules (`en/modules/services/`)

Used in both configurations. Parameters are service-specific thresholds and standards. These are currently not fully defined in the shipped config YAML files, so some tokens may remain unresolved in the output. The generation report tracks them.

| Module | Parameters | Description |
|---|---|---|
| `education-delivery.md` | `curriculum_minimum_standards`, `certification_body`, `minimum_enrollment_age`, `education_delivery_hours`, `parental_notification_days` | Voucher administration, accreditation, delivery hours, transitional privatization, special needs, parental notification. |
| `fire-response.md` | `response_time_minutes`, `mutual_aid_radius_km`, `training_hours_per_year`, `equipment_standards` | Private fire companies, response times, mutual aid, training, wildfire coordination, transitional fire service, emergency dispatch. |
| `healthcare-delivery.md` | `preventive_care_coverage`, `emergency_response_time_minutes`, `telehealth_permit`, `license_recognition_threshold` | Healthcare savings accounts, safety net, emergency services, response times, telehealth permits, license recognition. |
| `transport-coordination.md` | `road_maintenance_standards`, `public_transport_minimum`, `intermunicipal_routes` | Road maintenance, public transit franchising, inter-municipal routes, ports and airports, user fees. |
| `waste-collection.md` | `collection_frequency`, `separation_requirements`, `disposal_site_standards`, `illegal_dumping_penalty` | Private collection, collection requirements, disposal facilities, illegal dumping penalties, transitional subsidy. |
| `water-supply.md` | `water_quality_standard`, `testing_frequency`, `service_continuity_hours`, `emergency_water_plan` | Private franchise, water quality, service continuity, watershed coordination, monitoring, rates and connection. |

### Delegation table (`en/modules/delegation-table.md`)

No parameters. No conditional sections. Included in both charters. Shows a matrix of which governance level is responsible for each service under the active configuration.

## Parameter Reference

This table lists every parameter used across all modules, which config section supplies its value, and which modules reference it.

| Parameter | Config section | Modules using it |
|---|---|---|
| `amendment_interval_days` | regional / local | governance/amendment-process, governance-local/amendment-process |
| `amendment_review_days` | regional / local | governance/amendment-process, governance-local/amendment-process |
| `amendment_threshold` | regional / local | governance/amendment-process, governance-local/amendment-process |
| `audit_days` | regional / local | governance/budget-framework, governance-local/budget-framework |
| `budget_deadline_months` | regional / local | governance/budget-framework, governance-local/budget-framework |
| `certification_body` | (not in shipped config) | services/education-delivery |
| `collection_frequency` | (not in shipped config) | services/waste-collection |
| `compensation_cap` | regional / local | governance/personnel-framework, governance-local/personnel-framework |
| `council_name` | regional / local | governance/council-procedures, governance/budget-framework, governance/personnel-framework, governance/transparency-rules, governance/amendment-process, governance-local/budget-framework, governance-local/council-procedures, governance-local/personnel-framework |
| `curriculum_minimum_standards` | (not in shipped config) | services/education-delivery |
| `disposal_site_standards` | (not in shipped config) | services/waste-collection |
| `education_delivery_hours` | (not in shipped config) | services/education-delivery |
| `emergency_response_time_minutes` | (not in shipped config) | services/healthcare-delivery |
| `emergency_water_plan` | (not in shipped config) | services/water-supply |
| `equipment_standards` | (not in shipped config) | services/fire-response |
| `executive_title` | regional | governance/council-procedures |
| `fiscal_year_start_month` | regional | governance/budget-framework |
| `illegal_dumping_penalty` | (not in shipped config) | services/waste-collection |
| `intermunicipal_routes` | (not in shipped config) | services/transport-coordination |
| `license_recognition_threshold` | (not in shipped config) | services/healthcare-delivery |
| `locality_name` | (not in shipped config) | governance-local/relationship-to-higher-level |
| `meeting_frequency` | regional / local | governance/council-procedures, governance-local/council-procedures |
| `meeting_notice_days` | regional | governance/transparency-rules |
| `minimum_enrollment_age` | (not in shipped config) | services/education-delivery |
| `mutual_aid_radius_km` | (not in shipped config) | services/fire-response |
| `parental_notification_days` | (not in shipped config) | services/education-delivery |
| `preventive_care_coverage` | (not in shipped config) | services/healthcare-delivery |
| `public_transport_minimum` | (not in shipped config) | services/transport-coordination |
| `records_access_days` | regional | governance/transparency-rules |
| `regional_name` | regional (aliased to both scopes) | floor/local-floor-acceptance, governance-local/relationship-to-higher-level |
| `removal_threshold` | regional / local | governance/personnel-framework, governance-local/personnel-framework |
| `revenue_sources` | regional / local | governance/budget-framework, governance-local/budget-framework |
| `response_time_minutes` | (not in shipped config) | services/fire-response |
| `road_maintenance_standards` | (not in shipped config) | services/transport-coordination |
| `separation_requirements` | (not in shipped config) | services/waste-collection |
| `service_continuity_hours` | (not in shipped config) | services/water-supply |
| `shared_services_national` | (not in shipped config) | governance-local/relationship-to-higher-level |
| `shared_services_regional` | (not in shipped config) | governance-local/relationship-to-higher-level |
| `special_session_petition_count` | local | governance-local/council-procedures |
| `special_session_petition_threshold` | regional | governance/council-procedures |
| `telehealth_permit` | (not in shipped config) | services/healthcare-delivery |
| `testing_frequency` | (not in shipped config) | services/water-supply |
| `training_hours_per_year` | (not in shipped config) | services/fire-response |
| `vote_record_days` | regional / local | governance/council-procedures, governance-local/council-procedures |
| `water_quality_standard` | (not in shipped config) | services/water-supply |

Parameters marked "(not in shipped config)" are referenced in module templates but have no corresponding value in `standard-3level.yml` or `compact-2level.yml`. These tokens remain unresolved in the generated charters and appear in the generation report under "Unresolved Placeholders." Adding values for these parameters to the config YAML files will resolve them.
