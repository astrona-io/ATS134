#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-134-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/beacon-134-010-03-01
as_student sh -c "cd '$workspace' && git merge quiet-hours" || true
as_student sh -c "cd '$workspace' && printf '# Signal settings\n\nVolume: 2\nTone: high\n\nRepeat: every 5 seconds\n' > signals.md"
as_student sh -c "cd '$workspace' && git add signals.md && git commit --no-edit"
