# docs/en/transition-toolkit/

Migration execution documents for the transition period governed by Constitution, Article 12. Transition managers, valuation specialists, and project leaders use these tools to move state assets to private ownership, transition personnel, migrate data, and adopt the legal code.

## What this directory is for

When a country adopts this framework, Constitution, Article 12 requires mandatory privatization of roads and fire services, reception of existing law, and a phased transition. This toolkit provides the execution documents that make that transition orderly and protected against insider asset stripping, fire-sale undervaluation, and political obstruction.

Each document follows the toolkit body structure: purpose, when to use, the actual instrument (checklist, methodology, matrix, or specification), step-by-step application, citation basis, and recordkeeping. The privatization execution checklist and asset valuation methodology are the highest-risk documents because they handle the transfer of public wealth to private hands.

## Structure

```
docs/en/transition-toolkit/
  _template.md                            Structural skeleton for all documents here
  privatization-execution-checklist.md     Step-by-step privatization process
  asset-valuation-methodology.md           Valuing state assets before transfer
  personnel-transition-matrix.md           Moving public staff to private roles
  data-migration-specification.md          Moving government data systems
  legal-code-reception-guide.md            Adopting existing law under Article 12
  transition-timeline-tracker.md           Tracking milestone completion
  stakeholder-communication-template.md    Public communication during transition
```

## Conventions

Follow the parent docs/en/AGENTS.md conventions. Additional rules for this category:

- Every document names at least one anti-stripping safeguard. Privatization execution defaults to competitive auction, not insider deals.
- Asset valuation methodology uses market-based approaches (comparable sales, discounted cash flow) rather than book value, to prevent fire-sale undervaluation.
- Each document cites Constitution, Article 12 and the relevant Annex on the country adoption path.
- Use [TO BE DETERMINED BY ADOPTING COUNTRY] for asset inventories, personnel counts, and timeline dates.

## What lives elsewhere

- Legal text governing the transition: en/national/constitution/ (Article 12) and en/national/annexes/ (country adoption path)
- Privatization transaction contracts: docs/en/government-contracts/privatization-transaction.md
- Migration roadmap (high-level): docs/MIGRATION-ROADMAP.md
- Parent index: docs/en/README.md
- Template skeleton: _template.md in this directory

## Gotchas

- The privatization-execution-checklist is the single highest-risk document in the entire documentation suite. Insider asset stripping is the most common failure mode in real-world transitions. Every safeguard must be explicit and enforceable.
- The personnel-transition-matrix must respect the employment-separation contract in docs/en/government-contracts/ rather than inventing termination terms.
- Data migration must preserve records that transparency and audit rules require. Do not assume old systems can be discarded immediately.
- The legal-code-reception-guide must distinguish between received law (kept under Article 12) and repealed law (contradicts the new framework).