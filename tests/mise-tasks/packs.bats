#!/usr/bin/env bats

setup() {
  PROJECT_ROOT="$(cd "$BATS_TEST_DIRNAME/../.." && pwd)"
  cd "$PROJECT_ROOT"
}

# Install a pack into an empty project and leave the shell in that project.
install_pack() {
  mkdir -p "$BATS_TEST_TMPDIR/home" "$BATS_TEST_TMPDIR/app"
  cd "$BATS_TEST_TMPDIR/app"
  printf 'name: app\nversion: 1.0.0\ntargets: [claude]\ndependencies: {apm: [], mcp: []}\n' > apm.yml
  HOME="$BATS_TEST_TMPDIR/home" APM_HOME="$BATS_TEST_TMPDIR/home/.apm" apm install "$1"
}

@test "every pack is in the full install and shares its version" {
  version="$(sed -n 's/^version: //p' apm.yml)"
  for p in packages/*/; do
    p="$(basename "$p")"
    grep -qx "    - ./packages/$p" apm.yml || { echo "not in apm.yml: $p"; false; }
    grep -qx "name: kerpo-skills-$p" "packages/$p/apm.yml"
    grep -qx "version: $version" "packages/$p/apm.yml" || { echo "version differs: $p"; false; }
    [ "$p" = core ] || grep -qx '    - ../core' "packages/$p/apm.yml"
  done
  [ "$(grep -c '^    - \./packages/' apm.yml)" -eq "$(find packages -mindepth 1 -maxdepth 1 -type d | wc -l)" ]
}

@test "skill, agent, and instruction names are unique across packs" {
  dupes="$(for f in packages/*/.apm/{skills,agents,instructions}/*; do [ -e "$f" ] && basename "$f"; done | sort | uniq -d)"
  [ -z "$dupes" ] || { echo "$dupes"; false; }
}

@test "core installs without the optional packs" {
  install_pack "$PROJECT_ROOT/packages/core"
  [ "$(ls .claude/skills | wc -l)" -eq "$(ls "$PROJECT_ROOT/packages/core/.apm/skills" | wc -l)" ]
  [ "$(ls .claude/rules | wc -l)" -eq 3 ]
  [ ! -e .claude/agents ]
}

@test "an optional pack brings core and nothing else" {
  install_pack "$PROJECT_ROOT/packages/tdd"
  [ -f .claude/skills/kerpo-tdd/SKILL.md ]
  [ -f .claude/skills/kerpo-git-context/SKILL.md ]
  [ -f .claude/rules/kerpo-agent-hard-limits.md ]
  [ -f .claude/agents/kerpo-unit-reviewer.md ]
  [ ! -e .claude/agents/kerpo-skill-author.md ]
  [ ! -e .claude/skills/kerpo-mise-task-create ]
}

@test "the root package installs every skill" {
  install_pack "$PROJECT_ROOT"
  [ "$(ls .claude/skills | wc -l)" -eq "$(ls -d "$PROJECT_ROOT"/packages/*/.apm/skills/*/ | wc -l)" ]
  [ "$(ls .claude/agents | wc -l)" -eq 2 ]
}

@test "new-skill needs an existing pack and a new name" {
  run ./scripts/new-skill.sh kerpo-something
  [ "$status" -ne 0 ]
  [[ "$output" == *"Packs: "*core* ]]
  run ./scripts/new-skill.sh kerpo-something nope
  [ "$status" -ne 0 ]
  run ./scripts/new-skill.sh kerpo-tdd core
  [ "$status" -ne 0 ]
  [[ "$output" == *"already exists"* ]]
}
