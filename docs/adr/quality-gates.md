---
status: accepted
date: 2026-12-28
summary: Repeatable checks gate every change; evals judged by a model are run by hand before a release
applies-to: CI, pull requests, tests, evals, releases, adding a check
recorded: later
---
## Decision
- Every pull request, and every push to the main branch, runs the checks that
  give the same answer each time: a scan of the skill files, script linting,
  tests, and a real install.
- Evals, which a language model runs and judges, are not in CI for now. They are
  run by hand before a release.
- Every gate can be run locally with the same command as in CI.

## Why
Evals use tokens, so running them on every change costs too much for now. They
are also slow, and prompts that should almost trigger a skill give noisy
results, so as a required check they would fail at random. The aim is to
automate them in time.

## Guarded by
- Nothing. The main branch has no protection rule, so a pull request can be
  merged while its checks fail. The release workflow does not ask whether evals
  were run. Whoever merges or releases has to check.
