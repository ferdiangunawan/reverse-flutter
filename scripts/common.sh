#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
export PATH="$HOME/.local/bin:/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

if [[ -f "$REPO_ROOT/config/defaults.env" ]]; then
  # shellcheck disable=SC1091
  source "$REPO_ROOT/config/defaults.env"
fi

if [[ -f "$REPO_ROOT/.env" ]]; then
  # shellcheck disable=SC1091
  source "$REPO_ROOT/.env"
fi

log() {
  printf '[reverse-flutter] %s\n' "$*"
}

die() {
  printf '[reverse-flutter] ERROR: %s\n' "$*" >&2
  exit 1
}

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || die "missing command: $1"
}

case_dir() {
  local name="$1"
  printf '%s/cases/%s' "$REPO_ROOT" "$name"
}

case_env() {
  local name="$1"
  printf '%s/case.env' "$(case_dir "$name")"
}

load_case() {
  local name="$1"
  local dir
  dir="$(case_dir "$name")"
  [[ -d "$dir" ]] || die "case not found: $name"
  [[ -f "$dir/case.env" ]] || die "case.env missing for: $name"
  # shellcheck disable=SC1090
  source "$dir/case.env"
}

adb_base() {
  if [[ -n "${ADB_SERIAL:-}" ]]; then
    printf 'adb -s %q' "$ADB_SERIAL"
  else
    printf 'adb'
  fi
}

detect_package() {
  local apk="$1"
  aapt dump badging "$apk" 2>/dev/null | sed -n "s/^package: name='\([^']*\)'.*/\1/p" | head -1
}

write_case_env() {
  local file="$1"
  shift
  : > "$file"
  for pair in "$@"; do
    printf '%s\n' "$pair" >> "$file"
  done
}
