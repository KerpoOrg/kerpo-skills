---
status: accepted
date: 2026-12-28
summary: A repository's written policy overrides the skills, except the locked safety limits
applies-to: skills, always-on rules, adding a skill, AGENTS.md, .kerpo-skill-policy
recorded: later
---
## Decision
Skills and always-on rules are defaults. Policy written in a repository, and
reachable from its `AGENTS.md` or `.kerpo-skill-policy/index.md`, overrides them.
Unwritten convention overrides nothing.

Policy cannot loosen the locked safety limits: secrets and credential files,
force-push and force-delete of remotes, testing against production, and cluster
writes. It may make them stricter.

## Why
Repositories that use these skills work differently, and some want much looser
rules. Before 1.14.0 the skills and rules read as absolute, so a repository with
its own policy gave agents two conflicting instructions.

## Guarded by
- `tests/mise-tasks/skill-policy.bats` checks that every skill carries the same
  policy section. Nothing tests that agents follow it.
