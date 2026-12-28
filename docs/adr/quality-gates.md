---
status: accepted
date: 2026-12-28
summary: Repeatable checks gate a change; checks judged by a model inform but never gate
applies-to: CI, pull requests, tests, evals, releases, adding a check
recorded: later
---
## Decision
- Every pull request, and every push to the main branch, runs the checks that
  give the same answer each time: a scan of the skill files, script linting,
  tests, and a real install.
- Checks judged by a language model run separately, on a schedule or by hand.
  They show whether a skill triggers and helps. They do not gate a change.
- Every gate can be run locally with the same command as in CI.

## Why
A check that gates a change must be fast and repeatable. Model-based checks are
slow, and prompts that should almost trigger a skill give noisy results, so as a
required check they would fail at random.

## Guarded by
- Nothing. The main branch has no protection rule, so a pull request can be
  merged while its checks fail. Whoever merges has to look.
