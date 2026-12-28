---
description: When a pull request is ready, ask whether it made or uncovered architectural or technical design decisions
applyTo: "**"
alwaysApply: true
---

## Decisions when a pull request is ready

Just before you mark a pull request ready for review, or open one without a draft, ask yourself:

> Did we make any new architectural or technical design decisions, or did we notice undocumented ones?

Answer from the finished change and the work you did, using `kerpo-docs-decision-capture`. Tell the user the answer in one line, also when it is `Decisions: none`. Ask the user only when a reason is missing or you are unsure whether a choice was a lasting decision. This never blocks a merge.
