# docs/en/citizen-guides/

Plain-language education guides for citizens. These explain constitutional rights, government procedures, and practical steps in language a typical adult can understand without legal training.

## What this directory is for

Citizens need to know their rights, how to participate in referendums, how to file taxes, how to register property, and how to access government information. The legal text is precise but dense. These guides translate it into step-by-step instructions.

Each guide follows the guide body structure: audience description, what you need before starting, numbered step-by-step process, forms and where to file, fees and deadlines, what to expect and typical timelines, common pitfalls, appeal or correction rights, where to get help, and related documents.

## Structure

```
docs/en/citizen-guides/
  _template.md                       Structural skeleton for all guides here
  know-your-rights.md                Overview of constitutional rights
  referendum-participation.md         How to vote in referendums
  tax-filing-guide.md               How to file taxes
  property-registration.md           How to register property
  starting-a-business.md            How to start a business
  arbitration-guide.md              How private arbitration works
  information-requests.md           How to request government information
```

## Conventions

Follow the parent docs/en/AGENTS.md conventions. Additional rules for this category:

- Target readability: Flesch-Kincaid Grade 10 or below. Run the fk_score.py script after drafting each guide.
- Use short sentences. Prefer active voice. Explain legal terms when they first appear.
- No operative legal language. Explain what a citizen can do, not what the law requires.
- Each guide cites the constitutional or statutory provisions it explains, but the citations appear in parentheses, not as the main text structure.
- Use [TO BE DETERMINED BY ADOPTING COUNTRY] for office addresses, fee amounts, and form names.

## What lives elsewhere

- The legal text these guides explain: en/national/
- Procedural details for government staff: docs/en/staff-procedures/
- Parent index: docs/en/README.md
- Template skeleton: _template.md in this directory

## Gotchas

- Readability is a hard constraint. If simplifying a guide would introduce legal inaccuracy, keep the accurate version and accept a higher grade level for that passage, then note it.
- These guides must not give legal advice. They describe procedures, not strategies.
- The know-your-rights guide is the most referenced document in this category. Other guides cross-reference it rather than repeating rights explanations.
- Do not assume the reader has internet access or speaks a specific language. Note where alternatives exist.
