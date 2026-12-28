---
status: accepted
date: 2026-12-28
summary: Ship a small core with optional packs, all in one repository under one shared version
applies-to: packages, releases, installation, adding a skill
recorded: later
---
## Decision
Skills, rules, and agents are split into packs. Every optional pack depends on
the core pack. All packs live in this repository and are released together under
one version. The full set stays installable as one package.

## Why
Consumers should be able to take a small core and add only what they need. One
repository means one release pipeline and no core versions to keep compatible
across repositories, which one maintainer can keep up.

## Tried and failed
- One package with a skill filter: it was in use until 2.0.0, but the filter
  still installed every rule and agent.

## Considered, not tried
- One repository per pack: packs could be released on their own, at the cost of
  a release pipeline per pack and keeping core versions compatible.

## Guarded by
- `tests/mise-tasks/packs.bats`
