---
name: kerpo-skill-eval-run
description: >-
  Use when running a single output-quality eval case: one prompt executed with
  the skill loaded and again without it, writing response.txt and timing.json.
  Apply when the user wants one with_skill vs without_skill baseline through
  the shared OpenCode isolation harness and EVAL_MODEL. Does not activate for
  a full iteration (kerpo-skill-eval / ./scripts/run-evals.sh), grading
  assertions, writing benchmark.json, or trigger-query testing.
license: MIT
compatibility: Designed for Claude Code, Cursor, and OpenCode
metadata:
  author: kerpo
  version: "1.1"
---
# kerpo-skill-eval-run

Run one eval prompt twice — with the skill and without — through the shared
OpenCode isolation harness, and record output plus timing.

If you need the exact harness steps, read
[references/opencode-one-case.md](references/opencode-one-case.md).

## Instructions

1. Confirm `.apm/skills/kerpo-<name>/` and workspace
   `kerpo-<name>-workspace/iteration-<N>/`. Create the iteration folder if
   missing.
2. Require OpenCode and the same prerequisites as `docs/evals.md` /
   `eval_require_tools`. If OpenCode is missing, stop and say so.
3. Take one case: `id`, `prompt`, folder `eval-<slug>/`.
4. Run the prompt twice with `scripts/lib/opencode-eval.sh`: throwaway
   project, only the skill under test allowed on the with_skill pass, other
   tools off, MCP off, `opencode run --pure --model "$EVAL_MODEL"`.
   with_skill first, then without_skill. Both passes stay on the same
   `EVAL_MODEL`.
5. Write `outputs/response.txt` and `timing.json` under each mode. Print one
   line per mode: tokens and duration.

Do not grade. Do not loop other cases. Do not send the prompt through Claude
CLI or the current chat turn.

## Gotchas

- Comparable timing needs the same `EVAL_MODEL` both times. Cursor or Claude
  chat turns are not an OpenCode baseline.
- On OpenCode failure, still write the files (possibly empty response,
  tokens `0`) so grading can record a miss.
- `run-evals.sh` swallows harness stderr into `opencode.log` — still surface
  the failure in the summary line.
- Do not use this skill to rebuild a full `./scripts/run-evals.sh` iteration.
