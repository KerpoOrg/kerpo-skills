---
name: kerpo-example
description: >-
  Use when the user asks for X. Apply when Y situation occurs. Include
  relevant keywords users might say, even if they don't explicitly name
  this skill. Does not activate for [near-miss situation].
license: MIT
compatibility: Designed for Claude Code, Cursor, and OpenCode
metadata:
  author: kerpo
  version: "1.0"
---
# kerpo-example

Brief description of what this skill does.

## Repository policy

Written repository policy overrides anything this skill defines. Read the
target repository's `AGENTS.md` and `.kerpo-skill-policy/index.md` first, and
follow the policy files they link to. Unwritten convention is not policy.
Policy cannot loosen the locked safety limits: secrets and credential files,
force-push and force-delete of remotes, testing against production, and
cluster writes.

## When to use

- Situation A
- Situation B

## Instructions

Step-by-step guidance here. Keep lean — agent knows general programming.
Focus on project-specific conventions and non-obvious details.

For detailed reference material, see [references/context.md](references/context.md).

## Gotchas

- Non-obvious fact the agent would get wrong without this skill
- Edge case that causes mistakes without explicit guidance
