---
description: Never move plan.kerpo.org cards to Done; clean the worktree harness on settle
applyTo: "**"
---

## Board cards and session cleanup

- Never move a plan.kerpo.org (It's a Plan) card to Done, or any column that means Done. Only Jouni moves a card to Done. Report evidence and stop. Do not close or complete the card "to be helpful."
- This rule is about the board card, not a GitHub issue. `kerpo-gh-issue-done` may close a GitHub issue only when Jouni explicitly asked for that closeout.
- Do not claim the work is finished at merge. For Robot Framework Hub, the change is released only when the release gate is green and the `vX.Y.Z` retag has landed (PR gate + WIP gate green on the same SHA are necessary earlier links, not Done). See the hub repo `AGENTS.md` delivery lifecycle. For other repos, follow that repo's release path; a Vercel Preview is not production.
- Never run tests against production. `https://rfhub.kerpo.org` is not the SUT (`HUB_BASE`). Loading batch-config from production and uploading a run record is allowed; assertions run against the local SUT after `sut up`.
- When Jouni says clean up / settle / wipe, or when closing out merged work for this worktree, wipe this checkout only, in order:
  1. `docker compose down --volumes --remove-orphans` for this id; delete leftover containers / volumes / networks; stop the SUT listener; clear Hub `wave:wip` marks this session set.
  2. Prove the harness is gone: filtered `docker ps -a` / `volume ls` / `network ls` for this id must be empty.
  3. From the primary repo: `git worktree remove <path>` (`--force` only if dirty and cleanup was asked or this is merge closeout), then `git worktree prune`.
  4. Prove the worktree is gone: path absent and not in `git worktree list`.
  5. Delete a local branch only if asked; never force-delete remotes unless asked.
- Forbidden: leaving "resume-safe" volumes or the worktree "just in case"; `compose down` without `--volumes` on cleanup; claiming cleanup finished without both proofs; leaving trash for Jouni; deferring cleanup to the next session; queueing more Hub after settle was requested.
