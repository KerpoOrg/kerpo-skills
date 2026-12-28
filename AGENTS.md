# AGENTS.md

Read [.claude/CLAUDE.md](.claude/CLAUDE.md) for how to work in this repository.
The always-on rules this package ships are in
[packages/core/.apm/instructions/](packages/core/.apm/instructions/); they apply here too.

<!-- kerpo-skill-policy:start -->
## Repository skill policy

Written policy in this repository overrides the `kerpo-*` skills. Start at
[.kerpo-skill-policy/index.md](.kerpo-skill-policy/index.md) and follow its links.
<!-- kerpo-skill-policy:end -->

<!-- kerpo-docs-decisions:start -->
## Decisions

- Decisions are in `docs/adr/` (guidelines) and `docs/tdr/` (technical
  decisions). Check them when refining work, and do not plan new ones then.
- When a pull request is ready, ask: did we make any new architectural or
  technical design decisions, or did we notice undocumented ones? Record them
  in the same pull request.
- Ask before going against an ADR. A plan may be changed freely.
- When code breaks an ADR, report it and do not copy the break.
- When you drop an approach and no test run is stored, say so in the commit
  message: "Tried X, dropped: broke test_name."
<!-- kerpo-docs-decisions:end -->
