---
name: kerpo-docs-adr
description: >-
  Use when writing or replacing one ADR: an architectural guideline without
  product names, such as "use a serverless database, because idle times are
  long". Apply when the user says "write an ADR", "record this guideline",
  "supersede this ADR", or when kerpo-docs-decision-capture finds a guideline.
  Does not activate for a choice of product or technique (kerpo-docs-tdr),
  deciding whether a pull request holds decisions (kerpo-docs-decision-capture),
  or looking up decisions (kerpo-docs-decision-find).
license: MIT
compatibility: Designed for Claude Code, Cursor, and OpenCode
metadata:
  author: kerpo
  version: "1.0"
---
# kerpo-docs-adr

Writes one architectural decision record: a guideline that still holds if every
product is replaced.

## Repository policy

Written repository policy overrides anything this skill defines. Read the
target repository's `AGENTS.md` and `.kerpo-skill-policy/index.md` first, and
follow the policy files they link to. Unwritten convention is not policy.
Policy cannot loosen the locked safety limits: secrets and credential files,
force-push and force-delete of remotes, testing against production, and
cluster writes.

## Instructions

### Step 1 — Check that it is an ADR

Take the product names out. If a useful guideline is left, it is an ADR. If
nothing is left, it is a TDR: use `kerpo-docs-tdr`. The guideline must already
be followed in the code or in the change at hand. A plan is not a decision.

If an accepted ADR already says it, stop and point to it.

### Step 2 — Write it

`docs/adr/<slug>.md`, where the slug names the guideline
(`serverless-database.md`):

```markdown
---
status: accepted
date: YYYY-MM-DD
summary: <the guideline in one line>
applies-to: <topics or paths, comma-separated>
---
## Decision
<The guideline, without product names.>

## Why
<The need or limit behind it. When this stops being true, so does the ADR.>

## Tried and failed
- <approach>: <what failed and why it was dropped>. <link to the test or run>

## Considered, not tried
- <option>: <why not>

## Guarded by
- <test or CI check that fails if this decision is broken>
```

Add `recorded: later` when the decision is older than this pull request.

`date` is the day the record is written. If an older decision has a known date,
say it in the text. Leave out sections that have nothing in them. Keep it under one page.

### Step 3 — Replace a decision

Never rewrite an accepted record. Write a new one, then in the old one change
only `status: superseded` and add `superseded-by: <slug>`. TDRs under it need
a new link or a replacement of their own.

## Gotchas

- Name the need, not the product: "a package manager for skills", not the tool.
  Products belong in a TDR that links here.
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
