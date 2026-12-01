#!/usr/bin/env bash
# Checks that the example repository is in place. Grades nothing.
set -euo pipefail
test -d /home/student/beacon/.git
