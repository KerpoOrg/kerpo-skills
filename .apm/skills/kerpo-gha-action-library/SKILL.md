---
name: kerpo-gha-action-library
description: >-
  Use when building, versioning, testing, releasing, or deprecating the org's
  own library of GitHub Actions and reusable workflows — including shared
  build-once, artifact-publish, change-detection, or container-build actions
  that encode pipeline optimization. Apply when the user says "create a shared
  action", "version our actions", "set up the release pipeline for shared
  workflows", "publish a reusable workflow", "deprecate this action", "shared
  build action", "reusable build-and-reuse workflow". Covers distribution
  topology (marketplace vs central org repo vs monorepo), semver tags +
  floating major, release-please wiring, the own-action test stack,
  compatibility/deprecation policy, and baking in build-once / change-scoped /
  no-DinD contracts for shared build actions. Does not activate for consuming
  workflows in a single repo (kerpo-gha-workflow-create/refactor) or auditing
  third-party workflows (kerpo-gha-workflow-validate).
license: MIT
compatibility: Designed for Claude Code, Cursor, and OpenCode
metadata:
  author: kerpo
  version: "1.1"
---
# kerpo-gha-action-library

Own the lifecycle of shared actions and reusable workflows: where they live,
how they are versioned, how they are tested before tagging, and how they are
deprecated. Shared build/test actions must encode the optimization playbook
so every consumer gets build-once and progressive depth by default.

## Repository policy

Written repository policy overrides anything this skill defines. Read the
target repository's `AGENTS.md` and `.kerpo-skill-policy/index.md` first, and
follow the policy files they link to. Unwritten convention is not policy.
Policy cannot loosen the locked safety limits: secrets and credential files,
force-push and force-delete of remotes, testing against production, and
cluster writes.

## When to use

- "Create our first shared composite action."
- "Set up versioning and release automation for our reusable workflows."
- "How do we test a `workflow_call` across repos before tagging v1?"
- "Publish a reusable workflow" / "version our actions".
- "Shared build action that uploads SHA-keyed artifacts for later jobs."
- "We need to deprecate v1 of org/shared-build and give consumers a migration
  path."
- Negative: "add CI to my repo" -> create; "are our actions secure" ->
  validate; "speed up this one repo's CI" -> refactor.

## Instructions

1. Read [references/gha-action-library.md](references/gha-action-library.md)
   for the full lifecycle and
   [references/gha-perf-playbook.md](references/gha-perf-playbook.md) when the
   library includes build, test, or container actions.
2. Choose distribution topology with
   [references/gha-scale-ladder.md](references/gha-scale-ladder.md): one repo
   per action for clean semver, a central `org/shared-workflows` repo for the
   private standard, or a monorepo when the actions ship together.
3. Define the public contract first:
   - Composite action: `action.yml` inputs/outputs (kebab-case), `shell:` on
     every `run:` step, mandatory `description:`.
   - Reusable workflow: `on.workflow_call.{inputs,secrets,outputs}`;
     kebab-case inputs/outputs, UPPER_SNAKE secrets. Adding an optional input
     is patch/minor; removing or retyping is a major.
   - For **build/publish** actions: inputs must accept a content/SHA key;
     outputs must expose artifact names or image digests so callers reuse
     instead of rebuilding. Prefer "build if miss else download" over
     always-build.
   - For **container** actions: build on the runner/BuildKit (no DinD);
     support shared-base + late fan-out when multiple images are produced.
4. Wire release automation (release-please or semantic-release) producing
   `vX.Y.Z` tags plus a force-pushed floating major `vN`. Remember
   `GITHUB_TOKEN`-created tags do not retrigger workflows; chain via
   `workflow_call` or a PAT when a downstream release must run.
5. Test before tagging:
   - Static: `actionlint`, `zizmor`, `shellcheck`, `mpdude/action-validator`.
   - Docs: `npalm/action-docs --update-readme` with a fail-on-diff check.
   - Composite/JS: consumer workflow in the same repo (`uses: ./`) plus
     `check-dist` for bundled `dist/`.
   - Reusable: `act` is smoke-only; the real contract test is a consumer repo
     calling `@main`/`@feature-branch` before tagging.
   - Build-once actions: assert a second invocation with the same SHA is a
     cache/artifact hit (or no-op), not a second compile.
6. Document compatibility and a deprecation policy; find consumers via the
   Dependents graph, org code search, and the audit-log API.
7. Apply names per
   [references/gha-naming-conventions.md](references/gha-naming-conventions.md).

## References

- [references/gha-action-library.md](references/gha-action-library.md)
- [references/gha-perf-playbook.md](references/gha-perf-playbook.md)
- [references/gha-scale-ladder.md](references/gha-scale-ladder.md)
- [references/gha-naming-conventions.md](references/gha-naming-conventions.md)

## Gotchas

- `GITHUB_TOKEN`-created tags do not trigger other workflows; a downstream
  release needs a PAT or a `workflow_call` chain.
- Marketplace publishing requires a public repo with a single root
  `action.yml`; monorepo sub-actions cannot be marketplace entries.
- Environment secrets cannot pass through a reusable workflow; document that
  for callers.
- Reusable workflow nesting is capped at 10.
- Keep reusable refs on floating tags for consumers, but SHA-pin third-party
  actions inside the library.
- Dependabot does not alert on SHA-pinned actions; track drift yourself.
- `secrets: inherit` only for same-org/enterprise callers.
- A shared "build" action that always rebuilds defeats the library — the
  contract is reuse by SHA/content hash.
- This skill owns the library lifecycle, not single-repo CI
  (`kerpo-gha-workflow-create/refactor`).
