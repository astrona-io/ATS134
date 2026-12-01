#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-134-lab-010-04-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/lander-134-010-04-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
commit_file "$workspace" checklist.md "Nova Reyes" nova@starfleet.example 2026-08-25T09:00:00+00:00 "Add the landing checklist" <<'FILE'
# Landing checklist

1. Chek the fuel.
2. Lower the legs.
FILE
commit_file "$workspace" legs.md "Kai Okafor" kai@starfleet.example 2026-08-26T10:00:00+00:00 "Describe the landing legs" <<'FILE'
# Landing legs

Count: 4
FILE
student_git "$workspace" tag v1.0.0
student_git "$workspace" switch --quiet -c add-sensors
commit_file "$workspace" sensors.md "Kai Okafor" kai@starfleet.example 2026-08-27T11:00:00+00:00 "Add the sensor list" <<'FILE'
# Sensors

- altimeter
FILE
# The unfinished work: one more sensor, not committed yet.
printf -- '- radar\n' | as_student tee -a "$workspace/sensors.md" >/dev/null
