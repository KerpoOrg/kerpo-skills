---
status: accepted
date: 2026-12-28
summary: Skill names carry a kerpo- prefix instead of a kerpo: namespace
applies-to: packages, skill names, adding or renaming a skill
recorded: later
---
## Decision
Every skill is named `kerpo-<name>`, in lowercase letters, numbers, and hyphens.
The folder has the same name.

## Why
A prefix keeps our skills apart from others in every agent tool. A colon
namespace does not: the Agent Skills standard does not allow a colon in a name,
and of the tools we ship to, only Claude Code is known to support it, through
plugins. Look at this again if the standard adds namespaces.

## Tried and failed
- A colon in the folder name, in a throwaway package on 2026-12-28: APM 1.0.1
  installed `kerpo:demo` as `kerpodemo`.

## Considered, not tried
- A Claude Code plugin named `kerpo`: skills would show as `kerpo:<name>` there,
  but would lose the prefix in other tools and could clash with other skills.
  Every skill would also be renamed, which is a breaking change.

## Guarded by
- `scripts/new-skill.sh` refuses a name without the prefix. Nothing checks
  skills that are added by hand.
