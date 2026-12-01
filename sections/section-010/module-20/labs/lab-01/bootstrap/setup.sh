#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-134-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/relay-134-010-02-01
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
commit_file "$workspace" relay.md "Nova Reyes" nova@starfleet.example 2026-08-10T09:00:00+00:00 "Add the relay notes" <<'FILE'
# Relay

Band: S-band
FILE
commit_file "$workspace" frequencies.md "Kai Okafor" kai@starfleet.example 2026-08-11T09:30:00+00:00 "List the frequencies" <<'FILE'
# Frequencies

- 2.2 GHz downlink
- 2.0 GHz uplink
FILE
student_git "$workspace" branch add-contacts
student_git "$workspace" switch --quiet -c add-schedule
commit_file "$workspace" schedule.md "Kai Okafor" kai@starfleet.example 2026-08-12T10:00:00+00:00 "Add the pass schedule" <<'FILE'
# Pass schedule

- 06:10 UTC
- 18:40 UTC
FILE
student_git "$workspace" switch --quiet add-contacts
commit_file "$workspace" contacts.md "Nova Reyes" nova@starfleet.example 2026-08-12T14:00:00+00:00 "Add the ground contacts" <<'FILE'
# Ground contacts

- Svalbard station
- Kiruna station
FILE
student_git "$workspace" switch --quiet main
