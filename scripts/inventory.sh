#!/usr/bin/env bash
# Writes CPU, RAM, disk and OS of both nodes into one CSV file.
# Usage: ./inventory.sh [output.csv]   or   ./inventory.sh --local-only
set -euo pipefail

WIN_HOST="${WIN_HOST:-nurbolat@10.0.2.4}"
WIN_SCRIPT="${WIN_SCRIPT:-C:/capstone/scripts/inventory.ps1}"

local_row() {
  local host os cpu cores ram disk
  host="$(hostname)"
  os="$(. /etc/os-release && echo "$PRETTY_NAME")"
  cpu="$(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2- | sed 's/^ *//')"
  cores="$(nproc)"
  ram="$(LC_ALL=C awk '/MemTotal/ {printf "%.1f", $2 / 1048576}' /proc/meminfo)"
  disk="$(lsblk -bdn -o SIZE,TYPE | LC_ALL=C awk '$2 == "disk" {s += $1} END {printf "%.1f", s / 1073741824}')"
  printf '"%s","%s","%s","%s","%s","%s"\n' "$host" "$os" "$cpu" "$cores" "$ram" "$disk"
}

if [[ "${1:-}" == "--local-only" ]]; then
  local_row
  exit 0
fi

out="${1:-inventory.csv}"
win_row="$(ssh "$WIN_HOST" "powershell -NoProfile -ExecutionPolicy Bypass -File $WIN_SCRIPT -LocalOnly" | tr -d '\r')"
{
  echo '"hostname","os","cpu","logical_cpus","ram_gb","disk_gb"'
  local_row
  echo "$win_row"
} >"$out"
echo "written: $out"
