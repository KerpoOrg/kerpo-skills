#!/usr/bin/env bash
# Print the directory of a skill, whichever pack it lives in.
# Usage: skill_dir kerpo-<name>   (run from the repo root)
skill_dir() {
  local d
  for d in packages/*/.apm/skills/"$1"; do
    if [[ -d "$d" ]]; then
      echo "$d"
      return 0
    fi
  done
  echo "Error: skill $1 not found in packages/*/.apm/skills/" >&2
  return 1
}
