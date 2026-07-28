# Software Module Design Doc Template

> Copy this template for each module design document. Replace all `[MODULE]` placeholders. Delete this instruction block. This template EXTENDS the catalog entry in software/README.md; it does not restate it.

# Module Design Document: [MODULE NAME]

## Catalog Reference

- **Catalog entry**: software/README.md, Section [N] ([module name])
- **Legal mandates**: [list the constitutional/statutory citations from the catalog entry]
- **Build priority phase**: [Phase 1/2/3/4 per the catalog]

## Overview

Two to three sentence description of what this module does, extending (not restating) the catalog entry. Focus on the operational purpose and the primary user roles.

## Architecture

Describe the module's position in the overall system architecture:

- **Platform layer**: How this module interacts with k0s, PostgreSQL, Keycloak
- **Framework layer**: How this module extends the Frappe/ERPNext framework
- **Integration layer**: Which other modules this one depends on or feeds

Include a text-based architecture description (not a diagram file). Describe data flow in prose.

## Data Model

Extend the catalog's DocType list with field-level detail for the most critical DocTypes:

### [Primary DocType Name]
- **Purpose**: One line
- **Key fields**: List the five to ten most important fields with their fieldtype and purpose
- **Permissions**: Who can read, write, create, delete
- **Workflow states**: List the named states and transitions

Do NOT restate every DocType from the catalog. Focus on the DocTypes that have non-obvious behavior or legal significance.

## Workflows

Describe the key business processes this module implements. For each workflow:

1. **Workflow name**: [name]
2. **Trigger**: What event starts this workflow
3. **Steps**: Numbered list of steps with role assignments
4. **Legal basis**: Which statute or article this workflow implements
5. **Edge cases**: What happens when things go wrong

Limit to the three to five most legally significant workflows.

## Integration Points

List the other modules, Frappe products, and external systems this module integrates with:

- **[Module/Product name]**: What data flows between them, direction, frequency
- **Keycloak**: Authentication and role mapping
- **Audit log**: What events this module logs

## Security Considerations

Describe the security-relevant aspects:

- **Data classification**: Which data categories (public, personal, national security, etc.) this module handles
- **Access control**: Role-based permissions summary
- **Audit requirements**: What the legal framework requires to be logged

## Deployment Notes

Describe any deployment-specific considerations:

- **Database**: Does this module need PostgreSQL extensions or special schema
- **Configuration**: Key configuration values that affect behavior
- **Performance**: Known performance considerations for large datasets

## Edge Cases

List the edge cases and error conditions that implementers should handle:

1. Edge case 1 and how the module should respond
2. Edge case 2

## Legal Mandate Traceability

For each major feature, trace back to the specific legal provision:

| Feature | Legal Provision | Description |
|---|---|---|
| [Feature name] | Constitution, Article X(Y) | How the feature implements this provision |
| [Feature name] | Organic Statute NNN(M) | How the feature implements this provision |
