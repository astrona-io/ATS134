#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-134-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/orbit-134-010-01-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
commit_file "$workspace" survey.md "Nova Reyes" nova@starfleet.example 2026-08-03T09:00:00+00:00 "Add the survey plan" <<'FILE'
# Survey plan

Target: crater Tycho
FILE
student_git "$workspace" branch old-sketch
commit_file "$workspace" crew.md "Kai Okafor" kai@starfleet.example 2026-08-04T10:00:00+00:00 "Add the crew list" <<'FILE'
# Crew

- Nova Reyes
- Kai Okafor
FILE
commit_file "$workspace" survey.md "Nova Reyes" nova@starfleet.example 2026-08-05T11:00:00+00:00 "Set the survey date" <<'FILE'
# Survey plan

Target: crater Tycho
Date: 2026-09-14
FILE
