---
status: accepted
date: 2026-12-28
summary: Packs depend on each other through relative paths in APM manifests, and the root package holds no skills
applies-to: apm.yml, packages, local install, release workflow
adr: small-core-optional-packs
recorded: later
---
## Decision
Each pack has its own `apm.yml`. Optional packs depend on `../core`, and the
root package depends on every pack by relative path.

## Why
APM fetches relative dependencies at the commit the package was installed from,
so a pack always gets the core it was released with. The full install line did
not change.

The cost: `--skill` no longer works on the root package. Packs pinned to
different versions can get the older core without a warning.

## Tried and failed
- `apm pack` on the root package for local installs: APM refuses to pack in-repo
  path dependencies. The install task bundles the packs as one flat package.

## Guarded by
- `tests/mise-tasks/packs.bats`
