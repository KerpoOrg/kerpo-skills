---
name: kerpo-docs-decision-find
description: >-
  Use when refining or planning a work item and the question is which earlier
  decisions (ADRs and TDRs) it must respect. Apply when the user says "refine
  this issue", "which decisions affect this", "check the ADRs for this",
  "have we decided this already", or "does this collide with an ADR". Read-only:
  lists relevant decisions, approaches that already failed, and collisions. Does
  not activate for assigning, closing, or coding an issue, recording decisions when a pull request is ready
  (kerpo-docs-decision-capture), or writing one record (kerpo-docs-adr,
  kerpo-docs-tdr).
license: MIT
compatibility: Designed for Claude Code, Cursor, and OpenCode
metadata:
  author: kerpo
  version: "1.0"
---
# kerpo-docs-decision-find

Finds the decisions a work item must respect. It looks back, never ahead:
refining does not make new decisions.

## Repository policy

Written repository policy overrides anything this skill defines. Read the
target repository's `AGENTS.md` and `.kerpo-skill-policy/index.md` first, and
follow the policy files they link to. Unwritten convention is not policy.
Policy cannot loosen the locked safety limits: secrets and credential files,
force-push and force-delete of remotes, testing against production, and
cluster writes.

## Instructions

### Step 1 — Read the summary lines

Records are in `docs/adr/` and `docs/tdr/` unless the repository keeps them
elsewhere. List them without opening them:

```bash
grep -rE '^(status|summary|applies-to):' docs/adr docs/tdr
```

Records in another format: use the title and status line instead. No records:
say so in one line and stop.

### Step 2 — Pick and read

Skip superseded records. Pick a record when the work touches what it applies
to, or when its summary limits how the work can be done. Read only those in
full. When unsure, read it.

### Step 3 — Report

For each relevant decision, give:

- the record and its decision in one line
- what it means for this work
- approaches under "Tried and failed" that this work might repeat

Then name any collision: the record, and the part of the work that goes against
it. The user chooses to change the work or replace the decision. A replacement
is recorded when the pull request is ready, not now.

If the user asked you to refine an issue, add the result to it as a short
"Decisions to respect" list. Otherwise only report it. Nothing relevant: leave
the issue alone.

## Gotchas

- Do not propose, draft, or ask for new decisions. Open choices stay open until
  the work is done. A technical approach in the plan is a working assumption.
- Do not report missing records. That comes up when a pull request is ready.
- A product mentioned in the plan is not a collision with an ADR unless it goes
  against the guideline itself.
- "Considered, not tried" is an opinion and may be tried now. "Tried and
  failed" is evidence; repeat it only if the cause of the failure is gone.
