#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-134-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/relay-134-010-02-01
as_student sh -c "cd '$workspace' && git merge add-schedule"
as_student sh -c "cd '$workspace' && git merge add-contacts -m 'Merge the contact list'"
as_student sh -c "cd '$workspace' && git branch -d add-schedule add-contacts"
