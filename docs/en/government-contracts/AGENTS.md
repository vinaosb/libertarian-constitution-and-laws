# docs/en/government-contracts/

Production-ready contract templates for government-to-private transactions. Procurement officers, concession managers, and legal staff use these to execute binding agreements with private parties under the constitutional framework.

## What this directory is for

Government needs to buy goods, hire services, grant concessions, and transfer state assets. Each of those interactions requires a contract that protects public funds, prevents favoritism, and enforces competitive selection. This directory provides the templates.

Every template here follows the contract/agreement body structure: parties and recitals, definitions schedule, term and termination, operative clauses (rights, obligations, deliverables, payment, performance standards, deadlines), risk allocation and liability, dispute resolution (arbitration default per Constitution, Article 6(9)), transparency and audit triggers, governing-law citation, signature block, and annexes.

## Structure

```
docs/en/government-contracts/
\u00e2\u009c\u00e2\u009c\u00e2\u009c _template.md                         Structural skeleton for all contracts here
\u00e2\u009c\u00e2\u009c\u00e2\u009c procurement-contract.md              Goods and services purchasing
\u00e2\u009c\u00e2\u009c\u00e2\u009c concession-agreement.md              Granting operational concessions
\u00e2\u009c\u00e2\u009c\u00e2\u009c service-delivery-contract.md          Outsourced service delivery
\u00e2\u009c\u00e2\u009c\u00e2\u009c privatization-transaction.md         State asset transfer to private owners
\u00e2\u009c\u00e2\u009c\u00e2\u009c build-operate-transfer.md             Infrastructure build-operate-transfer
\u00e2\u009c\u00e2\u009c\u00e2\u009c software-procurement.md              Technology acquisition
\u00e2\u009c\u00e2\u009c\u00e2\u009c land-lease-agreement.md              Public land leasing
\u00e2\u009c\u00e2\u009c\u00e2\u009c settlement-agreement.md              Dispute settlement with private parties
\u00e2\u009c\u00e2\u009c\u00e2\u009c public-private-partnership.md         Joint public-private ventures
\u00e2\u009c\u00e2\u009c\u00e2\u009c employment-separation.md             Public employment termination
```

## Conventions

Follow the parent docs/en/AGENTS.md conventions. Additional rules for this category:

- Each contract includes an "Incentive and loophole guardrails" section addressing anti-collusion in bidding, anti-capture, and transparency triggers.
- Dispute resolution defaults to private arbitration per Constitution, Article 6(9) unless a specific statute overrides it.
- Every contract cites its governing constitutional or statutory provision (for example, procurement cites Constitution, Article 2(16) and Ordinary Statute 7001).
- Use `[TO BE DETERMINED BY ADOPTING COUNTRY]` for all country-specific values (jurisdiction, currency, authority names).

## What lives elsewhere

- Legal text governing these contracts: `en/national/` (constitution, statutes, annexes)
- Procurement procedures (how to run the bidding process): `docs/en/staff-procedures/procurement-officer.md`
- Parent index: `docs/en/README.md`
- Template skeleton: `_template.md` in this directory

## Gotchas

- These contracts must not contradict the legal text. If a clause and the legal text conflict, the legal text wins.
- The privatization-transaction and build-operate-transfer templates are the highest-risk documents in this category. They need explicit anti-collusion safeguards to prevent insider asset stripping.
- Do not create new defined terms. Use existing terms from Constitution, Article 1(1) and docs/GLOSSARY.md.
- Every factual claim about statutory requirements must trace to a cited provision.
