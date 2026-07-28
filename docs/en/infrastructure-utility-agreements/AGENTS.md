# docs/en/infrastructure-utility-agreements/

Production-ready agreement templates for utility interconnection, right-of-way access, network infrastructure, franchises, universal service, and utility easements. Infrastructure regulators, utility operators, and legal staff use these to negotiate and execute binding access agreements under the constitutional framework.

## What this directory is for

The Network Infrastructure Annex requires open access and interoperability across networks. Utilities, roads, and communications infrastructure operate under non-discriminatory access rules rather than monopoly concessions. This directory provides the agreement templates that operationalize those rules.

Each template follows the contract and agreement body structure: parties and recitals, definitions, term and termination, operative clauses, risk allocation, dispute resolution (arbitration default per Constitution, Article 6(9)), transparency triggers, governing-law citation, signature block, and annexes. The agreements enforce cost-based access pricing and prohibit discriminatory terms.

## Structure

```
docs/en/infrastructure-utility-agreements/
├── _template.md                         Structural skeleton for all agreements here
├── utility-interconnection-agreement.md Network connection terms
├── right-of-way-agreement.md            Land access for infrastructure
├── network-infrastructure-access.md     Open access to network facilities
├── franchise-agreement.md              Local service franchise grants
├── universal-service-obligation.md      Baseline service coverage terms
└── easement-for-utilities.md           Utility easement creation
```

## Conventions

Follow the parent `docs/en/AGENTS.md` conventions. Additional rules for this category:

- Every agreement affirms open-access non-discrimination and cost-based pricing.
- Every agreement defaults to private provision over state operation where the framework permits.
- Each document cites its governing provisions: network open access (Annex 13 and Ordinary Statute 6401), property and easements (Constitution, Article 2(3) and Ordinary Statute 7004), roads and infrastructure (Constitution, Article 5(11)(j)).
- Use `[TO BE DETERMINED BY ADOPTING COUNTRY]` for all country-specific values.

## What lives elsewhere

- Legal text governing infrastructure: `en/national/` (constitution, statutes, annexes)
- Government contract templates for procurement: `docs/en/government-contracts/`
- Network infrastructure annex: `en/national/annexes/`
- Parent index: `docs/en/README.md`
- Template skeleton: `_template.md` in this directory

## Gotchas

- These agreements overlap with government contracts in `docs/en/government-contracts/`. Keep infrastructure access agreements here and general procurement contracts there to avoid duplication.
- Right-of-way and easement agreements touch property rights protected by Constitution, Article 2(3). Do not authorize takings beyond what the constitution permits.
- Universal service obligations can create hidden subsidies. The guardrails section addresses perverse incentives around cost-shifting and cross-subsidization.
- Verify Ordinary Statute 6401 numbering against the actual statute file before citing it.
