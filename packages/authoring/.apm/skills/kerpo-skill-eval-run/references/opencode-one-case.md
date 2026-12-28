# One eval case on the OpenCode harness

Run from the kerpo-skills repo root. Source of truth:
`scripts/lib/opencode-eval.sh` and `docs/evals.md`.

## Prerequisites

Same as `eval_require_tools`:

- `opencode` on PATH (`EVAL_OPENCODE_BIN` if the binary is elsewhere)
- `jq` and `python3`
- `EVAL_MODEL` (default is the free OpenCode Zen model in the helper)

If OpenCode is missing, stop and say so. Do not fall back to Claude CLI.

## Isolation

For each pass the helper:

1. Creates a throwaway project directory.
2. Writes `opencode.json` that denies every skill except the one under test
   (with_skill) or denies all skills (without_skill).
3. Disables every tool except `skill`.
4. Disables globally configured MCP servers.
5. Runs `opencode run --pure --model "$EVAL_MODEL"`.

The helper's EXIT trap removes those throwaway projects when the sourcing
shell exits. Keep the whole case in one shell.

## Steps

1. Slug the prompt: lowercase, non-alphanumerics → `-`, max 40 chars, strip
   trailing `-`. Folder: `eval-<slug>/`.
2. Source the helper, require tools, then make two projects:

```bash
# shellcheck source=scripts/lib/opencode-eval.sh
. ./scripts/lib/opencode-eval.sh
eval_require_tools || exit 1

eval_make_project "packages/<pack>/.apm/skills/kerpo-<name>"
WITH_PROJECT="$EVAL_PROJECT_DIR"
eval_make_project -
WITHOUT_PROJECT="$EVAL_PROJECT_DIR"
```

3. For `with_skill` then `without_skill`:
   - `mkdir -p` `<workspace>/eval-<slug>/<mode>/outputs`
   - Record a portable millisecond start (`python3`)
   - `eval_run "$project" "$prompt" "$out_dir/events.json" "$out_dir/opencode.log" || true`
   - Record end time and duration
   - Tokens and cost from `eval_total_tokens` / `eval_total_cost`
   - Write `timing.json`: `{total_tokens, duration_ms, cost}`
   - `eval_extract_text` into `outputs/response.txt`

4. Print one line per mode: tokens and duration.

Do not grade. Do not run other cases. Both passes use the same
`EVAL_MODEL`.
