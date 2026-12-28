---
description: OpenCode agent permission limits for all agents (OPS-11 phase 1)
applyTo: "**"
alwaysApply: true
---

## OpenCode agent hard limits

These rules apply to all OpenCode agents (the current `@opencode` agent, and later `opencode-plan` and `opencode-impl` when they exist). A suggestion, a question, or "continue after timeout" is not permission. Only an explicit instruction from Jouni grants permission for restricted actions.

See also: `kerpo-board-done-and-cleanup` for board cards, merge/release workflow, and production test prohibition.

### What repository policy can change

Written repository policy, found as `kerpo-skill-policy` describes, overrides the process defaults in this file. It cannot loosen the parts marked **Locked**: secrets and credential files, cluster writes, force-push and force-delete of remotes, and testing against production.

### Read limits

**All agents:**

- May read project code, documentation, skills, git history, and the board in the current worktree or Location.
- **Locked:** must not read or print secrets or credential files: `*.env` (except `*.env.example`), `*secret*`, `*credential*`, `*.key`, `*.pem`, `*token*`, `mcp.json`, `opencode.jsonc`, vault/key files, and any path under a `secrets/` directory.
- **Locked:** if a command would dump secret values, stop and say so. Never paste secret values into the board, a pull request, or chat.

**`opencode-plan` role (when it exists):**

- May also write or update a Plan Doc, Test Plan, or Merge & Rollout Plan draft.
- Must not edit product code, suite code, skill packages, CI configuration, Helm charts, or agent configuration.
- Read-only only. See forbidden actions below.

### Forbidden actions (all agents)

**Cluster operations (Locked):**

- No `helm install`, `helm upgrade`, `helm uninstall`, `helm rollback`, `kubectl apply`, `kubectl delete`, `kubectl patch`, `kubectl scale`, or equivalent write verbs.
- GitOps only: changes go through Git, pull request, and Argo CD.
- Read-only `helm template`, `helm lint`, `kubectl get`, `kubectl describe`, `kubectl logs` are allowed only against a local or explicitly named non-production context, never against production or a namespace Jouni has not explicitly named.

**Git and version control:**

- **Locked:** no `git push --force` or `git push -f`.
- **Locked:** no force-delete of remotes.
- Default: no merge of a pull request (see `kerpo-board-done-and-cleanup`).

**Board and project management (defaults):**

- No moving a plan.kerpo.org card to Done (see `kerpo-board-done-and-cleanup`).
- Unless written repository policy says otherwise, only Jouni merges or moves cards to Done, and only with an explicit instruction that names the pull request or card.

**Production testing (Locked):**

- No tests, acceptance runs, or load testing against a project's production environment.
- Each project lists its own production URLs in its project-specific skills.
- This generic rule states: production is not the system under test (SUT).

### Role-specific limits

**`opencode-plan` role (Kimi K3.1 Pro via OpenCode Go, when it exists; until then, `@opencode` while planning):**

- Read-only by instruction.
- Must not commit, push, open or merge pull requests, start or change stacks, or run any shell command that writes, installs, or talks to a cluster.
- Safe read-only shell commands are allowed: `git status`, `git diff`, `git log`, `git show`, `git rev-parse`, `git branch`, `git ls-files`, `git grep`, `git remote -v`, `git fetch` (without changing the worktree), `ls`, `rg`, `grep`.
- Everything else is refused until implementation is approved.
- A plan is not permission to start implementation.

**`opencode-impl` role (GLM-5.3 via OpenCode Go only, when it exists; until then, `@opencode` while implementing):**

- May edit in the current worktree after explicit approval (`Hyväksytty` / `Toteuta`, or the Plan card Approved field set, and the Implement card being picked).
- Still bound by every forbidden action above.
- Risky commands require asking Jouni first.
- Mutating MCP calls to a project's control plane (batch-config updates, deployments, etc.) stay at 'ask' level—ask Jouni first before executing.

### Control plane and test systems

- **Mutating MCP operations** to a project's control plane require explicit permission from Jouni before execution.
- **Disposable test SUT** status and health may be read only when Jouni has requested an investigation.
- Nothing else is run against test systems without explicit permission.

### Enforcement

After OPS-12 completes, these instruction-based limits will be complemented by V2 permission configuration in `opencode.jsonc`. Until then, these always-on instructions are the primary protection.
