---
description: By default only Jouni moves plan.kerpo.org cards to Done; clean the worktree harness on settle
applyTo: "**"
alwaysApply: true
---

## Board cards and session cleanup

See also: `kerpo-agent-hard-limits` for OpenCode agent permission limits, forbidden actions, and role-specific rules.

These are process defaults. Written repository policy overrides them, found as `kerpo-skill-policy` describes. The exceptions are locked and no policy can loosen them: never run tests against production, never force-delete remotes, and the other limits in `kerpo-agent-hard-limits`.

- Unless written repository policy says otherwise, never move a plan.kerpo.org (It's a Plan) card to Done, or any column that means Done. By default only Jouni moves a card to Done. Policy may let an agent move some cards, for example routine chores after a successful merge. Follow its exact conditions, and use the default for every other card. Without such a policy, report evidence and stop. Do not close or complete the card "to be helpful."
- This rule is about the board card, not a GitHub issue. `kerpo-gh-issue-done` may close a GitHub issue only when Jouni explicitly asked for that closeout.
- Do not claim the work is finished at merge. Each project defines its own Done/release definition as specified in that project's skills and AGENTS.md. Follow the project's own Done/release path (e.g., for Robot Framework Hub: release gate green + `vX.Y.Z` retag landed; for Vercel projects: production deployment, not Preview). A green PR gate, successful merge, or container image tag are necessary earlier links, not Done.
- Locked: never run tests against production. The project's production environment is not the system under test (SUT). Follow the project's own production URL deny-list and control-plane usage rules as defined in that project's skills and AGENTS.md (e.g., RF Hub allows loading batch-config from `https://rfhub.kerpo.org` and uploading run records, but `HUB_BASE` assertions run against the local SUT after `sut up`).
- When Jouni says clean up / settle / wipe, or when closing out merged work for this worktree, wipe this checkout only, in order:
  1. Stop services and teardown: `docker compose down --volumes --remove-orphans` for this id (or the project's documented teardown command); delete leftover containers / volumes / networks; stop services; clear any project-specific session markers.
  2. Prove the harness is gone: filtered `docker ps -a` / `volume ls` / `network ls` for this id must be empty.
  3. From the primary repo: `git worktree remove <path>`, then `git worktree prune`. If the checkout is dirty, stop and show Jouni the uncommitted changes (`git status --short`); use `--force` only after Jouni explicitly approves discarding them. Asking for cleanup, or merge closeout, does not by itself approve discarding uncommitted work. A clean checkout needs no approval.
  4. Prove the worktree is gone: path absent and not in `git worktree list`.
  5. Delete a local branch only if asked; never force-delete remotes unless asked.
- Forbidden: leaving "resume-safe" volumes or the worktree "just in case"; `compose down` without `--volumes` on cleanup; claiming cleanup finished without both proofs; leaving trash for Jouni; deferring cleanup to the next session.
