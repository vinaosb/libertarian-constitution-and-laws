# Relationship to Higher-Level Government Module

> Parameterized module for local charter with compact config support.

{{#if regional}}
## Relationship to Regional Government

The {{locality_name}} acknowledges the authority of the {{regional_name}} Region in matters delegated under national law. The Regional Council may not direct local operations beyond its delegated powers.

{{else}}
## Relationship Directly to National Government

In the absence of a regional level, the {{locality_name}} coordinates directly with national authorities on matters of shared jurisdiction.
{{/if}}

## Section 1. Shared Services

{{#if regional}}
The {{regional_name}} Region provides {{shared_services_regional}} to the {{locality_name}} under intergovernmental agreements.
{{else}}
National agencies provide {{shared_services_national}} directly to the {{locality_name}}.
{{/if}}

## Section 2. Dispute Resolution

Disputes between this locality and the {{#if regional}}regional{{else}}national{{/if}} government shall be resolved through binding arbitration.
