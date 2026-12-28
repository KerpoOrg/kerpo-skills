# kerpo-skills

Public APM skill package for Claude Code, Cursor, and OpenCode. All skills use the `kerpo-` prefix.

## Project board

kerpo-skills work is tracked on the plan.kerpo.org board:
https://plan.kerpo.org/kerpo-productions/kerpo/KS

Only Jouni moves a card to Done by default (see the always-on
`kerpo-board-done-and-cleanup` rule).

## Repo structure

Skills are split into packs. The root `apm.yml` holds no skills; it depends on
every pack. Optional packs depend on `core`. The README lists the packs and how
to add one. A skill may name a skill from another optional pack, but must not
need it.

```
packages/<pack>/.apm/skills/kerpo-<name>/
├── SKILL.md                    # required
├── references/                 # long content (loaded by reference)
├── scripts/                    # executable code
├── assets/                     # templates, resources
└── evals/
    ├── evals.json              # output quality test cases
    └── eval_queries.json       # trigger testing queries
```

## Creating a new skill

```bash
./scripts/new-skill.sh kerpo-<name> <pack>
```

This creates the correct directory structure and a SKILL.md skeleton.

## SKILL.md frontmatter

```yaml
---
name: kerpo-<name>
description: >-
  Use when the user... Apply when... (max 1024 characters)
license: MIT
compatibility: Designed for Claude Code, Cursor, and OpenCode
metadata:
  author: kerpo
  version: "1.0"
---
```

**Description writing guidelines:**
- Start with "Use when" or "Apply when"
- Intent first, technical details last
- Explicitly mention near-miss cases that should NOT trigger
- Test trigger accuracy before deploying

**Repository policy section:** every SKILL.md carries the same
`## Repository policy` section, which `new-skill.sh` adds. Keep it word for
word; `tests/mise-tasks/skill-policy.bats` checks it.

**Progressive disclosure — keep SKILL.md lean:**
- Agents load `name` + `description` always (~100 tokens)
- `SKILL.md` body is loaded only when activated (<5000 tokens)
- `references/`, `scripts/`, `assets/` are loaded only when needed → reference them explicitly

## Testing

### 1. Structural validity
```bash
mise run skills -- audit          # all skills, fast (no evals)
mise run ci -- test                # includes pack wiring and installs
```

### 2. Trigger testing (description)
```bash
./scripts/test-triggers.sh kerpo-<name>   # free OpenCode model
# Add ~20 queries to evals/eval_queries.json: 50% should-trigger, 50% should-not
# Should-not cases: near-misses (same topic, different intent)
```

### 3. Output quality evals
```bash
./scripts/run-evals.sh kerpo-<name> 1   # free OpenCode model
# Runs evals/evals.json test cases with_skill and without_skill baseline
# Results: kerpo-<name>-workspace/iteration-1/
```

Evals use free OpenCode Zen models (`mise` pins `opencode`; run
`opencode auth login` once). See [docs/evals.md](../docs/evals.md).

**Iteration loop:**
1. Run evals → inspect results and timing (tokens, time)
2. Add assertions to `evals.json` only after seeing the first outputs
3. Give eval signals + SKILL.md to the agent → ask for improvement suggestions
4. Run a new iteration → compare benchmark.json delta
5. Stop when improvement plateaus

## Deploy

```bash
mise run skills -- install           # bundles all packs, deploys to this project
mise run skills -- install --global  # deploys to user scope (~/.claude/skills, ~/.agents/skills; OpenCode user skills go to ~/.agents/skills)
```

Targets: `claude`, `cursor`, `opencode` (declared in `apm.yml`). Cursor and
OpenCode read `.agents/skills/` (converged path); Claude reads
`.claude/skills/`; at user scope APM deploys OpenCode skills to
`~/.agents/skills/`. OpenCode also reads `~/.claude/skills/` and leftover
`~/.config/opencode/skills/`; a leftover native copy wins for the same skill
id.

`apm pack` on the root fails, because it refuses in-repo path dependencies. The
install task bundles the packs as one flat package instead. Consumers install
from git tags.

Commit: `apm.yml`, `packages/`  
Gitignore: `apm.lock.yaml`, `apm_modules/`, `*-workspace/`, `build/`, deployed skills/agents/rules

`AGENTS.md` is hand-written and committed here, so `apm compile` leaves it alone.

## Skills interacting with each other

- **Shared skills and rules:** put them in `core`; every pack depends on it
- **Agents:** `packages/<pack>/.apm/agents/*.agent.md` can orchestrate multiple skills. They
  deploy verbatim per target (`.claude/agents/`, `.cursor/agents/`,
  `.opencode/agents/`) — no per-target transform, so avoid a `tools` field
  (Claude wants a list, OpenCode wants a mapping; no shape fits both; use
  `disallowedTools` for read-only agents). Agents reference skills by name
  and skip the skill evals machinery.

<!-- kerpo-gh-content-policy-learn:start -->
## Repository skill policy

This repo's own policy files are linked from `.kerpo-skill-policy/index.md`,
and `AGENTS.md` points there. Add a link when you add a policy file.

## GitHub content policy

Full policy: `.github/content-policy.md` (learned 2026-08-19, re-confirmed
2026-08-23). No human-authored PR exists yet in this repo — issue bodies use
`## Skill` / `## Problem / need` / `## Proposed solution` (Do / Do not) /
`## Use cases` / `## Additional context`; no checkboxes. PR body conventions
are proposed defaults only until real PR history exists — mirror the issue
heading style rather than inventing new sections, and prefer `Closes #N` for
issue links.
<!-- kerpo-gh-content-policy-learn:end -->

## GitHub identity convention

All GitHub API work in this repo (issues, PRs, `gh pr create`) must run as
**jounirajala** — the only identity with push/create-PR rights here. If
another account (e.g. studiokanslia) is gh's active login, commits and pushes
still succeed via SSH, but `gh pr create` fails with a permissions error.

- Verify: `mise run gh-identity -- check` (or `./scripts/ensure-gh-identity.sh`)
- Fix: `mise run gh-identity -- switch --yes` (global active-account switch)
- T3 Code runs the guard automatically on worktree create via `t3.json`
- The pinned account lives in `git config t3code.ghAccount` (common
  `.git/config`, shared by all worktrees); manage the per-repo identity with
  the `kerpo-t3code-setup` skill instead of hardcoding logins

Check the identity before creating PRs or managing issues, and never switch
the active account away from the pinned account while working in this repo.
