---
name: kerpo-docs-tdr
description: >-
  Use when writing or replacing one TDR: a technical design decision that names a
  product or technique, such as "use Neon as the serverless database". Apply when
  the user says "write a TDR", "record why we chose this library", "we replaced
  X with Y, update the decision", or when kerpo-docs-decision-capture finds a
  technical choice. Does not activate for a guideline without product names
  (kerpo-docs-adr), deciding whether a pull request holds decisions
  (kerpo-docs-decision-capture), or looking up decisions
  (kerpo-docs-decision-find).
license: MIT
compatibility: Designed for Claude Code, Cursor, and OpenCode
metadata:
  author: kerpo
  version: "1.0"
---
# kerpo-docs-tdr

Writes one technical decision record: the product or technique chosen, and why
it won.

## Repository policy

Written repository policy overrides anything this skill defines. Read the
target repository's `AGENTS.md` and `.kerpo-skill-policy/index.md` first, and
follow the policy files they link to. Unwritten convention is not policy.
Policy cannot loosen the locked safety limits: secrets and credential files,
force-push and force-delete of remotes, testing against production, and
cluster writes.

## Instructions

### Step 1 — Check that it is a TDR

It names a product, library, protocol, or technique, it is costly to reverse,
and it is already in use in the code or in the change at hand. A plan is not a
decision. A rule that holds for any product is an ADR: use `kerpo-docs-adr`.

If an accepted TDR already says it, stop and point to it.

### Step 2 — Write it

`docs/tdr/<slug>.md`, where the slug names the choice (`neon-database.md`):

```markdown
---
status: accepted
date: YYYY-MM-DD
summary: <the choice in one line>
applies-to: <topics or paths, comma-separated>
adr: <slug of the ADR it carries out>
---
## Decision
<What is used, and for what.>

## Why
<Why this one, given the ADR and the limits at the time.>

## Tried and failed
- <approach>: <what failed and why it was dropped>. <link to the test or run>

## Considered, not tried
- <option>: <why not>

## Guarded by
- <test or CI check that fails if this decision is broken>
```

Leave out `adr` when no ADR covers it. That is allowed; do not write an ADR
only to fill the field. Add `recorded: later` when the decision is older than
this pull request.

`date` is the day the record is written. If an older decision has a known date,
say it in the text. Leave out sections that have nothing in them. Keep it under one page.

### Step 3 — Replace a decision

Never rewrite an accepted record. Write a new one, then in the old one change
only `status: superseded` and add `superseded-by: <slug>`. The ADR stays as it
is: a new product does not change the guideline.

## Gotchas

- Do not repeat the guideline. Link the ADR and say why this product meets it.
- Never invent a reason, an attempt, or a rejected option. Ask, or write
  "unknown".
- "Tried and failed" holds only what was really tried, including an earlier
  solution that was in use and did not work out. Link the test or run
  when one is stored, and still say in one sentence why it was dropped.
- Merging the pull request accepts the record. There is no "proposed" status,
  because the decision is already implemented.
- No numbers in file names: parallel branches would take the same one. A
  repository that already numbers its records, or has its own location or
  template, keeps doing so.
