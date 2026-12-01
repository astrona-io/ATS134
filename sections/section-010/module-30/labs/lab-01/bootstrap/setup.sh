#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-134-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/beacon-134-010-03-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
commit_file "$workspace" signals.md "Nova Reyes" nova@starfleet.example 2026-08-20T09:00:00+00:00 "Add the signal settings" <<'FILE'
# Signal settings

Volume: 5
Tone: medium

Repeat: every 10 seconds
FILE
student_git "$workspace" switch --quiet -c quiet-hours
commit_file "$workspace" signals.md "Kai Okafor" kai@starfleet.example 2026-08-21T21:00:00+00:00 "Lower the volume for quiet hours" <<'FILE'
# Signal settings

Volume: 2
Tone: low

Repeat: every 10 seconds
FILE
student_git "$workspace" switch --quiet main
commit_file "$workspace" signals.md "Nova Reyes" nova@starfleet.example 2026-08-22T08:00:00+00:00 "Make the signal louder and higher" <<'FILE'
# Signal settings

Volume: 9
Tone: high

Repeat: every 10 seconds
FILE
commit_file "$workspace" signals.md "Nova Reyes" nova@starfleet.example 2026-08-22T09:00:00+00:00 "Repeat the signal more often" <<'FILE'
# Signal settings

Volume: 9
Tone: high

Repeat: every 5 seconds
FILE
