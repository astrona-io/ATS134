#!/usr/bin/env bash
# Runs inside the playground VM as the astrona user (Merge Branches Playground). astrona copies
# only this file into the VM, so the helper functions are inlined below.
set -euo pipefail
getent passwd student >/dev/null || { printf 'The VM has no student user\n' >&2; exit 1; }

# Helper functions for the setup and solution scripts of a Git lab.
# The scripts run inside the lab VM as the VM administrator user (astrona),
# which has passwordless sudo. The learner logs in as student, so every Git
# command and every file in the workspace runs or is written as student.

student_home=/home/student

# Run a command as student, with student's HOME (and so student's
# ~/.gitconfig).
as_student() {
  sudo -u student -H "$@"
}

# Run git as student inside one repository: student_git <repository> <args>...
student_git() {
  local repository="$1"
  shift
  as_student git -C "$repository" "$@"
}

# Write standard input to a file that student owns, creating its folders:
# student_file <path> [mode]
student_file() {
  local path="$1" mode="${2:-0644}"
  as_student mkdir -p "$(dirname "$path")"
  as_student tee "$path" >/dev/null
  as_student chmod "$mode" "$path"
}

# Set student's global Git identity and defaults, the state a learner has
# after the first-time setup. Labs that teach the setup itself skip this.
student_git_identity() {
  as_student git config --global user.name "Lab Student"
  as_student git config --global user.email "student@lab.example"
  as_student git config --global init.defaultBranch main
  as_student git config --global core.editor nano
}

# Create an empty repository on branch main: new_repository <path>
new_repository() {
  as_student git init --quiet --initial-branch=main "$1"
}

# Commit what is staged, with a fixed author and date, so the commit hashes
# are the same in every run of the lab:
# fixed_commit <repository> <author name> <author email> <ISO date> <message>
fixed_commit() {
  local repository="$1" name="$2" email="$3" date="$4" message="$5"
  sudo -u student -H env \
    GIT_AUTHOR_NAME="$name" GIT_AUTHOR_EMAIL="$email" GIT_AUTHOR_DATE="$date" \
    GIT_COMMITTER_NAME="$name" GIT_COMMITTER_EMAIL="$email" GIT_COMMITTER_DATE="$date" \
    git -C "$repository" commit --quiet --message "$message"
}

# Write one file in a repository, stage it and commit it with a fixed author
# and date: commit_file <repository> <path in repository> <author name>
# <author email> <ISO date> <message>, with the file content on stdin.
commit_file() {
  local repository="$1" path="$2"
  student_file "$repository/$path"
  student_git "$repository" add -- "$path"
  fixed_commit "$repository" "$3" "$4" "$5" "$6"
}

# Make sure the Git manual pages work (`git help <command>`). Ubuntu cloud
# images can ship without manual pages; the packages then come from the
# Ubuntu 24.04 archive, which apt checks against its signed package lists.
ensure_git_manuals() {
  if [[ -f "$(man -w git-log 2>/dev/null)" ]]; then
    return 0
  fi
  sudo rm -f /etc/dpkg/dpkg.cfg.d/excludes
  if [[ "$(dpkg-divert --truename /usr/bin/man)" != /usr/bin/man ]]; then
    sudo rm -f /usr/bin/man
    sudo dpkg-divert --quiet --local --rename --remove /usr/bin/man
  fi
  sudo DEBIAN_FRONTEND=noninteractive apt-get update -qq
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --reinstall man-db less git-man >/dev/null
  [[ -f "$(man -w git-log)" ]]
}

# --- The lab Git server -------------------------------------------------
# Gitea is a small Git server with a web API. It runs inside the lab VM only:
# HTTP API on 127.0.0.1:3000 and its own SSH server on 127.0.0.1:2222.
# The pinned binary is checked against its published SHA-256 before use.
# When the VM image already runs Gitea as the systemd service gitea, the
# install step is skipped and only the accounts are created.
gitea_version=28.4.0
gitea_sha256_amd64=154e775bd6bb589fc14cd93a689d8fbc64090aaa3ec537f0e3af298b13c6d386
gitea_sha256_arm64=5f8aad6a9fdb115170afc6691cb7dcb5f492dea82c5224385622cff093f66dbb
gitea_url=http://127.0.0.1:3000
gitea_admin=lab-admin
gitea_admin_password=lab-admin-password
gitea_student_password=student-password

# Run the gitea command line as the git user with the lab configuration.
gitea_cli() {
  sudo -u git -H gitea --config /etc/gitea/app.ini --work-path /var/lib/gitea "$@"
}

# Wait until the Gitea API answers.
wait_for_gitea() {
  local attempt
  for attempt in $(seq 1 60); do
    if curl -fsS "$gitea_url/api/healthz" >/dev/null 2>&1; then
      return 0
    fi
    sleep 2
  done
  printf 'Timed out waiting for the lab Git server\n' >&2
  return 1
}

install_gitea() {
  local arch checksum
  if ! systemctl is-active --quiet gitea; then
    case "$(dpkg --print-architecture)" in
      amd64) arch=amd64 checksum="$gitea_sha256_amd64" ;;
      arm64) arch=arm64 checksum="$gitea_sha256_arm64" ;;
      *) printf 'Unsupported architecture for Gitea\n' >&2; return 1 ;;
    esac
    curl -fsSL --retry 5 -o /tmp/gitea \
      "https://github.com/go-gitea/gitea/releases/download/v$gitea_version/gitea-$gitea_version-linux-$arch"
    echo "$checksum  /tmp/gitea" | sha256sum -c --quiet -
    sudo install -m 0755 /tmp/gitea /usr/local/bin/gitea
    rm -f /tmp/gitea
    getent passwd git >/dev/null ||
      sudo useradd --system --create-home --home-dir /var/lib/gitea --shell /bin/bash git
    sudo install -d -o git -g git -m 0750 /var/lib/gitea /var/lib/gitea/data /var/lib/gitea/log
    sudo install -d -o root -g git -m 0770 /etc/gitea
    sudo tee /etc/gitea/app.ini >/dev/null <<APP_INI
APP_NAME = Lab Git Server
RUN_USER = git
RUN_MODE = prod
WORK_PATH = /var/lib/gitea

[database]
DB_TYPE = sqlite3
PATH = /var/lib/gitea/data/gitea.db

[repository]
ROOT = /var/lib/gitea/repositories
DEFAULT_BRANCH = main

[server]
PROTOCOL = http
HTTP_ADDR = 127.0.0.1
HTTP_PORT = 3000
DOMAIN = localhost
ROOT_URL = http://localhost:3000/
START_SSH_SERVER = true
SSH_DOMAIN = localhost
SSH_LISTEN_HOST = 127.0.0.1
SSH_PORT = 2222
SSH_LISTEN_PORT = 2222
LFS_START_SERVER = false
OFFLINE_MODE = true

[security]
INSTALL_LOCK = true
SECRET_KEY = $(gitea generate secret SECRET_KEY)
INTERNAL_TOKEN = $(gitea generate secret INTERNAL_TOKEN)

[oauth2]
JWT_SECRET = $(gitea generate secret JWT_SECRET)

[service]
DISABLE_REGISTRATION = true

[log]
MODE = file
LEVEL = Warn
ROOT_PATH = /var/lib/gitea/log
APP_INI
    sudo chown root:git /etc/gitea/app.ini
    sudo chmod 0660 /etc/gitea/app.ini
    sudo tee /etc/systemd/system/gitea.service >/dev/null <<'UNIT'
[Unit]
Description=Gitea, the lab Git server
After=network.target

[Service]
User=git
Group=git
WorkingDirectory=/var/lib/gitea
ExecStart=/usr/local/bin/gitea web --config /etc/gitea/app.ini --work-path /var/lib/gitea
Restart=always
Environment=USER=git HOME=/var/lib/gitea GITEA_WORK_DIR=/var/lib/gitea

[Install]
WantedBy=multi-user.target
UNIT
    gitea_cli migrate >/dev/null 2>&1
    sudo systemctl daemon-reload
    sudo systemctl enable --now gitea >/dev/null 2>&1
  fi
  wait_for_gitea
  if ! gitea_cli admin user list | grep -qw "$gitea_admin"; then
    gitea_cli admin user create --username "$gitea_admin" --password "$gitea_admin_password" \
      --email admin@lab.example --admin --must-change-password=false >/dev/null
  fi
  if ! gitea_cli admin user list | grep -qw student; then
    gitea_cli admin user create --username student --password "$gitea_student_password" \
      --email student@lab.example --must-change-password=false >/dev/null
  fi
}

# Call the Gitea API as the administrator: gitea_api <method> <path> [json]
gitea_api() {
  local method="$1" path="$2" body="${3:-}"
  if [[ -n "$body" ]]; then
    curl -fsS -u "$gitea_admin:$gitea_admin_password" -X "$method" \
      -H 'Content-Type: application/json' --data "$body" "$gitea_url/api/v1$path"
  else
    curl -fsS -u "$gitea_admin:$gitea_admin_password" -X "$method" "$gitea_url/api/v1$path"
  fi
}

# Call the Gitea API as student: student_api <method> <path> [json]
student_api() {
  local method="$1" path="$2" body="${3:-}"
  if [[ -n "$body" ]]; then
    curl -fsS -u "student:$gitea_student_password" -X "$method" \
      -H 'Content-Type: application/json' --data "$body" "$gitea_url/api/v1$path"
  else
    curl -fsS -u "student:$gitea_student_password" -X "$method" "$gitea_url/api/v1$path"
  fi
}

# --- The playground -------------------------------------------------------
student_git_identity

# The example repository relay: main with two commits, the branch
# add-docking two commits ahead of main, and the branch add-power one commit
# ahead of the same starting point. Fixed authors and dates keep the commit
# IDs the same as on the pages.
repository="$student_home/relay"
sudo rm -rf "$repository"
new_repository "$repository"
commit_file "$repository" plan.md "Nova Reyes" nova@starfleet.example 2026-06-10T09:00:00+00:00 "Add the relay plan" <<'FILE'
# Relay plan

Orbit: geostationary
FILE
commit_file "$repository" antennas.md "Kai Okafor" kai@starfleet.example 2026-06-11T09:30:00+00:00 "List the antennas" <<'FILE'
# Antennas

- high gain
- low gain
FILE
student_git "$repository" branch add-power
student_git "$repository" switch --quiet -c add-docking
commit_file "$repository" docking.md "Kai Okafor" kai@starfleet.example 2026-06-12T10:00:00+00:00 "Add the docking steps" <<'FILE'
# Docking

1. Match the orbit.
2. Extend the arm.
FILE
commit_file "$repository" docking.md "Kai Okafor" kai@starfleet.example 2026-06-12T15:00:00+00:00 "Add the clamp check" <<'FILE'
# Docking

1. Match the orbit.
2. Extend the arm.
3. Check the clamps.
FILE
student_git "$repository" switch --quiet add-power
commit_file "$repository" power.md "Nova Reyes" nova@starfleet.example 2026-06-13T11:00:00+00:00 "Add the power budget" <<'FILE'
# Power budget

Solar panels: 4 kW
FILE
student_git "$repository" switch --quiet main
