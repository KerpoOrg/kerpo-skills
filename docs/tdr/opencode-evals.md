---
status: accepted
date: 2026-12-28
summary: Run skill evals with OpenCode and a free or cheap model, isolated to one skill
applies-to: scripts/run-evals.sh, scripts/test-triggers.sh, skills-evals workflow, docs/evals.md
adr: quality-gates
recorded: later
---
## Decision
Trigger and output evals run in a throwaway OpenCode project that can see only
the skill under test, with other tools and MCP servers turned off. `EVAL_MODEL`
sets the model. They are run by hand, one skill at a time, before a release. How
to run them is in `docs/evals.md`.

## Why
Free models cost nothing per request and need no Anthropic key. Isolation makes
the run without the skill a fair comparison.

## Tried and failed
- Claude CLI as the eval runner: in use until 2026-09-13, then replaced by
  OpenCode with free models.
- One fixed free model as the default: `muse-spark-1.3-contributor-free` was gone
  from OpenCode's list by 2026-12-28, and the scripts counted its errors as
  results. Four other free models timed out at 50 seconds. Claude Haiku 5.5
  through OpenCode worked, but is not the default yet.
- A nightly run of all skills in CI: the last one, on 2026-11-19, passed with 0
  prompts tested, because the task that lists the skills finds none. GitHub then
  turned the schedule off for inactivity. It stays off for now to save tokens.

## Guarded by
- Nothing.
