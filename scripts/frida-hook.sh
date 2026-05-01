#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

case_name="${1:-}"
hook="${2:-}"
[[ -n "$case_name" && -n "$hook" ]] || die "usage: frida-hook.sh <case> <hook.js>"
load_case "$case_name"
need_cmd frida

package="${PACKAGE:-${PACKAGE_NAME:-}}"
[[ -n "$package" ]] || die "PACKAGE is not set and PACKAGE_NAME is empty in case.env"

if [[ "$hook" != /* ]]; then
  hook="$REPO_ROOT/$hook"
fi
[[ -f "$hook" ]] || die "hook not found: $hook"

serial_args=()
if [[ -n "${ADB_SERIAL:-}" ]]; then
  serial_args=(-D "$ADB_SERIAL")
else
  serial_args=(-U)
fi

log_file="$CASE_DIR/dynamic/frida/$(basename "${hook%.js}").log"
log "spawning $package with hook $hook"
frida "${serial_args[@]}" -f "$package" -l "$hook" -o "$log_file"

