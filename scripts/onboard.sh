#!/usr/bin/env bash
# Creates one employee on the Linux node and on the Windows node.
# Usage: ./onboard.sh <username> <role> [--local-only]
# Roles: accountant, auditor, manager, partner
set -euo pipefail

WIN_HOST="${WIN_HOST:-nurbolat@10.0.2.4}"
WIN_SCRIPT="${WIN_SCRIPT:-C:/capstone/scripts/onboard.ps1}"
STAFF_DIR="${STAFF_DIR:-/srv/staff}"

usage() {
  echo "Usage: $0 <username> <accountant|auditor|manager|partner> [--local-only]" >&2
  exit 1
}

[[ $# -eq 2 || $# -eq 3 ]] || usage
user="$1"
role="$2"
mode="${3:-}"

[[ "$user" =~ ^[a-z][a-z0-9_]{1,19}$ ]] || { echo "Error: bad username '$user'" >&2; exit 1; }
case "$role" in
  accountant | auditor | manager | partner) group="${role}s" ;;
  *) usage ;;
esac
[[ -z "$mode" || "$mode" == "--local-only" ]] || usage

SUDO="sudo"
if [[ $EUID -eq 0 ]]; then SUDO=""; fi

new_password() {
  echo "Tmp-$(head -c 6 /dev/urandom | od -An -tx1 | tr -d ' \n')"
}

# Every step checks first, so running the script twice changes nothing.
if ! getent group "$group" >/dev/null; then
  $SUDO groupadd "$group"
  echo "linux: group $group created"
fi

if ! id "$user" >/dev/null 2>&1; then
  password="$(new_password)"
  $SUDO useradd -m -s /bin/bash "$user"
  echo "$user:$password" | $SUDO chpasswd
  echo "linux: user $user created, temporary password: $password"
else
  echo "linux: user $user already exists"
fi

if ! id -nG "$user" | tr ' ' '\n' | grep -qx "$group"; then
  $SUDO usermod -aG "$group" "$user"
  echo "linux: $user added to $group"
fi

if [[ ! -d "$STAFF_DIR/$user" ]]; then
  $SUDO install -d -m 700 -o "$user" -g "$group" "$STAFF_DIR/$user"
  echo "linux: folder $STAFF_DIR/$user created"
fi

# Samba user, only when Samba is installed (needed for the shared folder).
if command -v pdbedit >/dev/null && ! $SUDO pdbedit -L -u "$user" >/dev/null 2>&1; then
  smb_password="$(new_password)"
  printf '%s\n%s\n' "$smb_password" "$smb_password" | $SUDO smbpasswd -s -a "$user" >/dev/null
  echo "linux: samba user $user created, temporary password: $smb_password"
fi

if [[ "$mode" != "--local-only" ]]; then
  # The username and role were checked above, so they are safe to send.
  ssh "$WIN_HOST" "powershell -NoProfile -ExecutionPolicy Bypass -File $WIN_SCRIPT -Username $user -Role $role -LocalOnly"
fi
echo "done: $user ($role)"
