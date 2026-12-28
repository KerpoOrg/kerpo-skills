---
name: kerpo-skill-eval
description: >-
  Use when the user asks to run output-quality evals, run-evals, or a full
  with_skill vs without_skill iteration for a kerpo skill. Apply to run
  ./scripts/run-evals.sh kerpo-<name> [N] on the OpenCode harness and review
  the workspace it wrote. Does not activate for trigger-accuracy testing
  (eval_queries.json / test-triggers.sh), running a single eval case, grading
  one existing response, summarizing an existing workspace, converting a
  script into a skill, or creating a new skill scaffold.
license: MIT
compatibility: Designed for Claude Code, Cursor, and OpenCode
metadata:
  author: kerpo
  version: "1.1"
---
# kerpo-skill-eval

Drive one output-quality eval iteration for a kerpo skill with the OpenCode
harness. A full iteration is `./scripts/run-evals.sh`; that script already
runs, grades, and writes `benchmark.json`.

If you need prerequisites or the workspace layout, read `docs/evals.md`
in this repo and [references/eval-workspace.md](references/eval-workspace.md).

## Repository policy

Written repository policy overrides anything this skill defines. Read the
target repository's `AGENTS.md` and `.kerpo-skill-policy/index.md` first, and
follow the policy files they link to. Unwritten convention is not policy.
Policy cannot loosen the locked safety limits: secrets and credential files,
force-push and force-delete of remotes, testing against production, and
cluster writes.

## Instructions

1. Resolve `kerpo-<name>` and iteration `N` (default 1). Confirm
   `packages/<pack>/.apm/skills/kerpo-<name>/evals/evals.json` exists. Cases are in `.evals`
   (object with an array — not a top-level array).
2. Require OpenCode and the same prerequisites as `docs/evals.md` /
   `eval_require_tools` (`opencode`, `jq`, `python3`; model from
   `EVAL_MODEL`). If OpenCode is missing, stop and say so. Do not fall back
   to Claude CLI or the current chat turn.
3. Run `./scripts/run-evals.sh kerpo-<name> N` from the repo root. Do not
   re-run each case by hand, and do not send the prompts through Claude CLI
   or the current chat.
4. Review `kerpo-<name>-workspace/iteration-<N>/`. The script already wrote
   `response.txt`, `timing.json`, `grading.json`, and `benchmark.json`.
   Extra debug files (`events.json`, `opencode.log`) are fine.
5. Do not re-grade or rebuild `benchmark.json` after that run. Use
   `kerpo-skill-eval-grade` or `kerpo-skill-eval-benchmark` only when the
   user asked to grade one existing response or summarize an existing
   workspace.
6. Tell the user to review `outputs/response.txt`, add assertions if they
   were empty, then run iteration `N+1`.

## Iteration loop

1. Run this iteration and read timing + grades from the script workspace.
2. Add assertions only after seeing real outputs.
3. Change the skill under test, then run the next iteration.
4. Stop when `delta.pass_rate` stops improving.

## Gotchas

- Not trigger testing — that is `evals/eval_queries.json` /
  `./scripts/test-triggers.sh`.
- Do not chain `kerpo-skill-eval-run` → `kerpo-skill-eval-grade` →
  `kerpo-skill-eval-benchmark` for a full iteration; `run-evals.sh` already
  produced that workspace.
- Do not `jq length` the evals.json root; that counts keys, not cases.
- Keep both passes on the same `EVAL_MODEL` so the baseline stays
  comparable. The script already does this.
- Do not commit `*-workspace/`.
