#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-134-lab-010-01-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/orbit-134-010-01-01
as_student sh -c "cd '$workspace' && git switch -c add-antenna"
as_student sh -c "cd '$workspace' && printf '# Antenna\n\nType: dish\n' > antenna.md && git add antenna.md && git commit -m 'Describe the antenna'"
as_student sh -c "cd '$workspace' && git switch main"
as_student sh -c "cd '$workspace' && git branch -d old-sketch"
