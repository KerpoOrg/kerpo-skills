---
status: accepted
date: 2026-12-28
summary: Distribute skills, rules, and agents through a package manager
applies-to: distribution, installation, releases, versioning
recorded: later
---
## Decision
Skills, rules, and agents are published as versioned packages and installed with
a package manager. Consumers do not copy the files by hand.

## Why
They have to be redistributable: the same skills are used in many
projects. The repository has worked this way since its first commit on
2026-08-18.

## Guarded by
- `tests/mise-tasks/packs.bats` installs packs into an empty project.
