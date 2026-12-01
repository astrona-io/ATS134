#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-134-lab-010-04-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/lander-134-010-04-01
as_student sh -c "cd '$workspace' && git stash push -m 'sensor work'"
as_student sh -c "cd '$workspace' && git switch main"
as_student sh -c "cd '$workspace' && sed -i 's/Chek the fuel/Check the fuel/' checklist.md && git commit -am 'Fix the checklist typo'"
as_student sh -c "cd '$workspace' && git tag -a v1.0.1 -m 'Hotfix release 1.0.1'"
as_student sh -c "cd '$workspace' && git switch add-sensors && git stash pop"
