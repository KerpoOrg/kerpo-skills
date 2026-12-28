---
status: accepted
date: 2026-12-28
summary: GitHub Actions runs the gates as mise tasks, with apm audit, shellcheck, bats, and a real install
applies-to: .github/workflows/ci.yml, .mise/tasks, tests, scripts, mise.toml
adr: quality-gates
recorded: later
---
## Decision
One GitHub Actions job runs these mise tasks in order:

| Gate | Command | Tool |
|---|---|---|
| Hidden characters in skills, rules, and agents | `mise run skills -- audit` | `apm audit` |
| Shell scripts | `mise run skills -- lint`, `mise run ci -- lint` | shellcheck |
| Tasks, scripts, pack wiring, policy section | `mise run ci -- test` | bats |
| Package installs for every target | `mise run skills -- install`, then file checks | APM |

The release workflow runs only the audit again. It does not check that CI passed
on the commit it releases.

## Why
- Audit: a fast check that needs no model.
- Install in CI: added with the upgrade to APM 1.x, to prove that packing and
  installing work.
- GitHub Actions, mise, shellcheck, and bats: unknown. The reasons for choosing
  them were not written down.

## Guarded by
- `tests/mise-tasks/ci.bats` and `tests/mise-tasks/skills.bats` check that the
  tasks exist.
