---
status: accepted
date: 2026-12-28
summary: Only skills that work in any project go in the package
applies-to: packages, adding a skill, skills moved in from other repositories
recorded: later
---
## Decision
A skill in this package is not tied to one project, its infrastructure, or its
rule files. A `kerpo-` prefix does not qualify a skill by itself. A skill that
comes from another project is made agnostic before it is added.

A skill may still be about one tool, such as GitHub or mise. Such skills go in an
optional pack.

## Why
The package is installed into many projects, so its skills must work in all of
them. Skills that fit only one project stay with that project.
