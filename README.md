# kerpo-skills

Personal daily-driver skill collection for AI coding agents — works with
**Claude Code**, **Cursor**, and **OpenCode** (and any other Agent
Skills-compatible harness). All skills use the `kerpo-` prefix. MIT licensed.

## Install

Requires [apm](https://microsoft.github.io/apm/) 1.x (the Agent Package Manager).
Maintainers and consumers both need APM 1.x:

```bash
brew install apm          # macOS
curl -sSL https://aka.ms/apm-unix | sh   # Linux / macOS without Homebrew
```

### Install for one project (workspace/repo scope)

Run in your project root — skills land in the project and are shared by all
harnesses:

```bash
apm install KerpoOrg/kerpo-skills
```

This adds the package to your project's `apm.yml` (commit it and
`apm.lock.yaml`) and deploys skills to:

| Harness | Project location |
| ------- | ---------------- |
| Claude Code | `.claude/skills/` |
| Cursor | `.agents/skills/` |
| OpenCode | `.agents/skills/` |

### Install globally (user scope)

Install once into your home folder and the skills are available in every
project. On a clean machine:

```bash
apm install -g KerpoOrg/kerpo-skills
```

| Harness | Global location APM writes |
| ------- | -------------------------- |
| Claude Code | `~/.claude/skills/` |
| Cursor | `~/.agents/skills/` |
| OpenCode | `~/.agents/skills/` |

OpenCode also reads `~/.claude/skills/` and any leftover
`~/.config/opencode/skills/` copy from an older install. A leftover native
copy in `~/.config/opencode/skills/` wins over `~/.agents/skills/` for the
same skill id. Leave unmanaged leftovers in place, including Claude-only
copies and an edited `~/.config/opencode/skills/` skill.

A full global install reconciles every package in `~/.apm/apm.yml`, not only
the package named on the command line. This package declares no MCP servers.
A machine that also has `rfhub-skills` can still fail if Cursor already has a
different `rf-hub` MCP connection. APM preserves that user connection;
neither `--force` nor `--frozen` takes ownership of it. Leave the existing
Cursor connection alone. When a full global install fails on that collision,
update the skill files and skip MCP wiring:

```bash
apm install -g --only apm KerpoOrg/kerpo-skills
```

An older user-scope install that has no APM 1.x deployment receipts can fail
with `no trustworthy local deployment baseline`. APM's recovery is to move
the named files aside and reinstall. On one workstation the one-time recovery
was `--force`. `--force` is not the default consumer install command. After
receipts exist, later updates should not need that recovery.

### Update

```bash
# project scope
apm update KerpoOrg/kerpo-skills && apm install

# user scope
apm update -g
# non-interactive user-scope update:
apm update -g --yes
```

`apm install -g ... --update` is the deprecated alias for a user-scope
update.

## Packs

`KerpoOrg/kerpo-skills` installs everything. To take less, install only the
packs you need. Every optional pack brings in `core`.

| Pack | What it adds |
| ---- | ------------ |
| `core` | Always-on rules, repository policy setup, git and worktree skills, feedback |
| `ghi` | GitHub issues: assign, start work, close out, find duplicates |
| `gh` | GitHub pull requests, dependency-bot PRs, GitHub and GitLab content policy |
| `gha` | GitHub Actions workflows and action libraries |
| `t3c` | T3 Code setup |
| `mise` | mise tasks |
| `tdd` | Test-driven development, unit test review, and the `kerpo-unit-reviewer` agent |
| `docs` | Decision records: find earlier ADRs and TDRs when refining, record new ones when a pull request is ready |
| `authoring` | Writing and evaluating skills, and the `kerpo-skill-author` agent |

```bash
# core only
apm install KerpoOrg/kerpo-skills/packages/core

# one optional pack; core comes with it
apm install KerpoOrg/kerpo-skills/packages/tdd

# everything
apm install KerpoOrg/kerpo-skills
```

Add `-g` to install any of these for your user. All packs are released together
under one version. If you pin versions, pin every pack to the same one: with
mixed versions APM installs a single `core`, which may be the older one, and
does not warn you.

### Moving from 1.x

The full install line has not changed, and neither have the skill names. What
changed is `--skill`: `KerpoOrg/kerpo-skills` no longer holds skills itself, so
`apm install KerpoOrg/kerpo-skills --skill kerpo-tdd` now fails. Install the
pack that has the skill instead. To keep the filter, use it on the pack, for
example `apm install KerpoOrg/kerpo-skills/packages/tdd --skill kerpo-tdd`.
`core` is still installed in full.

## Let a repository override the skills

The skills and always-on rules are defaults. A repository's written policy
overrides them. Set it up once per repository by asking your agent to
"initialize kerpo skill policy", or run the script behind that skill:

```bash
# project install; for a global install use ~/.agents/skills/...
bash .agents/skills/kerpo-skill-policy-init/scripts/init.sh
```

The script:

- creates `.kerpo-skill-policy/index.md`, the list of this repository's policy
  files. Existing files such as `.github/content-policy.md` stay where they are
  and are linked from it.
- adds a section between `<!-- kerpo-skill-policy:start -->` and
  `<!-- kerpo-skill-policy:end -->` in `AGENTS.md`, or creates the file. Text
  outside the markers is not changed.

It is safe to re-run. Commit both files. Agents read `AGENTS.md`, then the
index, then the files they link to.

**Policy and convention.** Policy is written down, and it overrides. Convention
is an unwritten way of working, and it does not override anything. To turn
convention into policy, write it down and link it, or use
`kerpo-gh-content-policy-learn` or `kerpo-gl-content-policy-learn`.

For example, only Jouni moves a plan.kerpo.org card to Done by default. A
linked policy file can change that:

```markdown
An agent may move a Chore card to Done after its pull request has merged and
CI on main has passed.
```

**Locked safety limits.** No repository policy can loosen these:

- reading or printing secrets and credential files
- force-push and force-delete of remotes
- testing against production
- cluster write commands; cluster changes go through GitOps

**With `apm compile`.** APM does not write into an `AGENTS.md` it did not
generate. If you use `apm compile -t opencode` in the repository, add
`<!-- apm:start -->` and `<!-- apm:end -->` lines to `AGENTS.md` outside the
policy section, and set this in `apm.yml`:

```yaml
compilation:
  agents_md:
    mode: managed_section
```

If APM generates the whole `AGENTS.md`, the next compile removes the pointer
section. Agents still find the folder, because the compiled
`kerpo-skill-policy` rule names it.

---

## Development (maintainer)

Requires [mise](https://mise.jdx.dev). Tools (apm, jq, shellcheck, bats,
opencode) are pinned in `mise.toml` and installed automatically.

```bash
# Create a new skill
./scripts/new-skill.sh kerpo-my-skill <pack>

# Validate all skills (unicode/structure, no evals)
mise run skills -- audit

# Test trigger accuracy on a free OpenCode model (after filling eval_queries.json)
./scripts/test-triggers.sh kerpo-my-skill

# Run output quality evals on a free OpenCode model (after filling evals.json)
./scripts/run-evals.sh kerpo-my-skill 1

# Deploy locally to this repo (pack → install project scope)
mise run skills -- install

# Deploy globally to user scope (pack → install -g)
mise run skills -- install --global

# Remove deployed kerpo-* skills (scoped, never touches other skills)
mise run skills -- uninstall --yes
mise run skills -- uninstall --yes --global

# Lint/test mise file tasks
mise run ci -- lint
mise run ci -- test
```

## Repo structure

```
apm.yml                         # full install: depends on every pack
packages/<pack>/apm.yml         # one pack; optional packs depend on ../core

packages/<pack>/.apm/skills/kerpo-<name>/
├── SKILL.md                    # skill instructions (max 500 lines / 5000 tokens)
├── references/                 # detailed reference material (loaded on demand)
├── scripts/                    # executable code bundled with the skill
├── assets/                     # templates, static resources
└── evals/
    ├── evals.json              # output quality test cases
    ├── eval_queries.json       # trigger accuracy test queries
    └── trigger-results.json    # generated by test-triggers.sh

packages/core/.apm/instructions/  # always-on instructions (not trigger-based)
└── *.instructions.md           # rules that apply to all projects (applyTo: "**", alwaysApply: true)

packages/<pack>/.apm/agents/    # agent personas (see Agents below)
└── kerpo-<name>.agent.md
```

`packages/<pack>/.apm/agents/kerpo-<name>.agent.md` holds agent personas (see
[Agents](#agents) below).

See [.claude/CLAUDE.md](.claude/CLAUDE.md) for the full development workflow.

Evals run against free OpenCode Zen models (`opencode auth login` once); see
[docs/evals.md](docs/evals.md). The `skills-evals.yml` workflow runs them nightly
and on demand.

### How always-on instructions load per harness

Instructions carry `applyTo: "**"` and `alwaysApply: true` so they attach in
every session, not only when a matching file is open.

| Harness | Source of the rules |
| ------- | ------------------- |
| Claude Code | `.claude/rules/` (project install) or `~/.claude/rules/` (user install) |
| Cursor | `.cursor/rules/*.mdc` (project install) or `~/.cursor/rules/` (user install) |
| OpenCode | User: `~/.config/opencode/AGENTS.md` (or `$XDG_CONFIG_HOME/opencode/AGENTS.md` when `XDG_CONFIG_HOME` is set) after `apm compile -g`. Project: `AGENTS.md`, written by `apm compile -t opencode` in the project root |

OpenCode does not read these rules from `.opencode/`. After a global install,
`apm install -g` stages the instructions. Run `apm compile -g` to write
`~/.config/opencode/AGENTS.md`. A hand-authored file at that path is left
alone. Project-scope `apm compile -t opencode` stays the per-repo path: an
OpenCode session in a consumer repo that installed at project scope without
compiling still has **no** OpenCode coverage of these rules.

Re-run `apm compile -t opencode` after each project `apm install`, and
`apm compile -g` after adding or removing global packages, because the
compiled `AGENTS.md` is generated and will not update on its own.

## Agents

`packages/<pack>/.apm/agents/*.agent.md` is the APM agents primitive: a persona markdown file
whose frontmatter declares the agent (`name`, `description` in trigger style,
`mode`). Files deploy **verbatim** to `.claude/agents/`, `.cursor/agents/`,
and `.opencode/agents/` — APM does no per-target transform, so one file must
satisfy every target. For that reason our agents carry no `tools` field:
Claude Code wants a comma-string or YAML list, OpenCode requires a mapping
`{ToolName: bool}`, and no single shape passes both. Read-only enforcement
uses one key per target in the shared frontmatter, each ignored by the others:
Claude's `disallowedTools` (file-editing tools plus `Bash`), Cursor's
`readonly: true`, and OpenCode's `permission` (`edit`/`bash` deny). The body
restates the rule as backstop. Claude's denylist does not cover MCP tools a
parent session exposes; deny write-capable MCP servers in the parent session
if the reviewer must be airtight. Agents skip the skill evals
machinery — `evals/` and the trigger scripts are skill-specific.

Current agents:

- **kerpo-skill-author** — authors and reviews `kerpo-*` skills: scaffold new
  skills via `./scripts/new-skill.sh` (not for reviews or description edits),
  follow `.claude/CLAUDE.md` conventions, iterate on evals until the numbers
  plateau. The scripts exist only in this repo; consumer repos get the agent
  for reading and review guidance only.
- **kerpo-unit-reviewer** — read-only auditor of existing tests for
  anti-patterns; reports findings, never edits files.

## Adding a pack

1. Create `packages/<pack>/` with an `apm.yml` that depends on `../core`, a
   copy of `LICENSE`, and the skills under `.apm/skills/`.
2. Add `./packages/<pack>` to the root `apm.yml`.
3. Add it to the [Packs](#packs) table.

`tests/mise-tasks/packs.bats` checks the wiring, the shared version, and that
names are unique across packs. The release workflow sets the version in every
`apm.yml`. The name `atdd` is reserved for acceptance-test-driven development
skills.

## Git conventions

Commit: `apm.yml`, `packages/`  
Ignore: `apm.lock.yaml` (local install state), `apm_modules/`, `*-workspace/`, `build/`, `.agents/skills/`, `.claude/skills/`,
deployed instruction copies (`.claude/rules/`, generated `.cursor/rules/kerpo-*.mdc`)

## License

[MIT](LICENSE)
