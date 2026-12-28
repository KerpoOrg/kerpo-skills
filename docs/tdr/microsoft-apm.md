---
status: accepted
date: 2026-12-28
summary: Use Microsoft APM as the package manager for skills, rules, and agents
applies-to: apm.yml, packages, mise.toml, installation, release workflow
adr: skill-package-manager
recorded: later
---
## Decision
Microsoft APM packages and installs everything this repository ships, for Claude
Code, Cursor, and OpenCode. Consumers install from git tags. The APM version is
pinned in `mise.toml`.

## Why
It was the first tool found that does package management for AI agent skills, and
it has been used since the first commit on 2026-08-18. No alternatives were
looked for or compared, so this record is no evidence that APM is the best
option. Compare the alternatives if APM becomes a problem.

## Guarded by
- `tests/mise-tasks/packs.bats`
- `mise run skills -- audit`, which CI runs.
