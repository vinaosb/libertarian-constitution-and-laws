# docs/en/notarial-authentication-toolkit/

Production-ready documents for notarial acts procedures, document authentication, apostille and legalization, oaths and affirmations, and electronic signature certification. Notarial staff, authentication officers, and legal technology teams use these to administer authentication services under the constitutional framework.

## What this directory is for

The framework has a dedicated notarial-acts statute and mandates digital signature support. Notarial services operate through competing private certification rather than a state notary monopoly. This directory provides the operational documents that administer authentication and notarization.

Each document covers a specific authentication function. The documents enforce fraud prevention, tamper-evidence, and competing private notary certification. Electronic signature standards align with the constitutional digital rights provisions, ensuring that authentication does not become a backdoor for surveillance or key disclosure.

## Structure

```
docs/en/notarial-authentication-toolkit/
├── _template.md                           Structural skeleton for all documents here
├── notarial-acts-procedures.md            Notarial act execution procedures
├── document-authentication.md             Document verification standards
├── apostille-and-legalization.md          International document legalization
├── oath-and-affirmation.md                Oath administration procedures
└── electronic-signature-certification.md  Digital signature standards
```

## Conventions

Follow the parent `docs/en/AGENTS.md` conventions. Additional rules for this category:

- Notarial services use competing private certification, not a state licensing monopoly.
- Every document affirms tamper-evidence and fraud prevention.
- Electronic signature standards align with Constitution, Article 2(7)(a) and reject backdoor mandates or compelled key disclosure.
- Each document cites its governing provisions: notarial acts (Ordinary Statute 2007), digital signatures (Constitution, Article 2(7)(a)), international authentication (treaty guide in `en/national/treaties/`).
- Use `[TO BE DETERMINED BY ADOPTING COUNTRY]` for all country-specific values (authority names, certificate formats, fee schedules).

## What lives elsewhere

- Legal text governing notarial acts: `en/national/statutes/02-criminal-civil-procedural.md` (Ordinary Statute 2007)
- Digital rights provisions: `en/national/constitution/01-foundations-and-rights.md` (Article 2(7))
- International treaty obligations: `en/national/treaties/`
- Parent index: `docs/en/README.md`
- Template skeleton: `_template.md` in this directory

## Gotchas

- Notarial certification is competing and private. Do not introduce a state notary monopoly or single-accreditor requirement.
- Electronic signature certification interacts with digital government standards in `docs/en/digital-government-standards/`. Coordinate the two to avoid conflicting technical requirements.
- Apostille and legalization reference international treaties. Verify treaty citations against `en/national/treaties/` before publishing.
- Oath and affirmation procedures serve both civil and military contexts. Coordinate with `docs/en/defense-military-operations/` for military-specific oath administration.
