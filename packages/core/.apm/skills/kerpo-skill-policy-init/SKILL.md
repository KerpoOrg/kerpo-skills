---
name: kerpo-skill-policy-init
description: >-
  Use when setting up a repository so its own written policy overrides the
  kerpo-* skills: create the .kerpo-skill-policy/ folder and index, and add a
  marked pointer to AGENTS.md. Apply when the user says "initialize kerpo
  skill policy", "set up .kerpo-skill-policy", "let this repo override the
  kerpo skills", "link our policy files to the kerpo skills", or has just
  installed kerpo-skills in a repository. Safe to re-run. Does not activate
  for learning conventions from repo history (kerpo-gh-content-policy-learn,
  kerpo-gl-content-policy-learn), finding clashes between installed skills
  (kerpo-skill-conflicts), T3 Code setup (kerpo-t3code-setup), or writing a
  general AGENTS.md.
license: MIT
compatibility: Designed for Claude Code, Cursor, and OpenCode
metadata:
  author: kerpo
  version: "1.0"
---
# kerpo-skill-policy-init

Gives a repository one place where agents find its written skill policy.

## Repository policy

Written repository policy overrides anything this skill defines. Read the
target repository's `AGENTS.md` and `.kerpo-skill-policy/index.md` first, and
follow the policy files they link to. Unwritten convention is not policy.
Policy cannot loosen the locked safety limits: secrets and credential files,
force-push and force-delete of remotes, testing against production, and
cluster writes.

## Instructions

### Step 1 — Run the script

From inside the target repository:

```bash
bash <skill-dir>/scripts/init.sh
```

It creates `.kerpo-skill-policy/index.md`, links the content-policy files it
recognizes, and adds a marked pointer section to `AGENTS.md`. It keeps an
existing index and all `AGENTS.md` text outside the markers. If it exits with
an error, report it. Do not write the files by hand to get past it.

### Step 2 — Link the remaining policy

Look for other written policy the script does not know: files `AGENTS.md`,
`CLAUDE.md`, or `CONTRIBUTING.md` point to, and policy documents under `docs/`.
Show the user what you found. Add the ones they confirm under `## Policies` in
the index, one line each, with what the file decides:

```markdown
- [docs/release-policy.md](../docs/release-policy.md): who may merge and release
```

Leave the files where they are. Remove "None yet." once a link exists.

### Step 3 — Report

Pass on what the script created or kept, and every `warning:` and `note:` line
with what it means for this repository.

## Gotchas

- Link only what is written down. If the user describes an unwritten
  convention, ask whether to write it as policy first.
- Policy cannot loosen the locked safety limits: secrets and credential files,
  force-push and force-delete of remotes, testing against production, cluster
  writes. If a linked file tries to, tell the user that part has no effect.
- `apm compile` does not write into an `AGENTS.md` it did not generate. In a
  repository that relies on it for OpenCode, add `<!-- apm:start -->` and
  `<!-- apm:end -->` lines to `AGENTS.md` outside the pointer section, and set
  `compilation.agents_md.mode: managed_section` in `apm.yml`.
- An `AGENTS.md` that APM generates in full loses the pointer on the next
  compile. The compiled `kerpo-skill-policy` rule still leads to the folder.
