#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

case_name="${1:-}"
mode="${2:-explore}"
shift 2 || true
[[ -n "$case_name" ]] || die "usage: objection-run.sh <case> explore|ssl|root|command [cmd]"
load_case "$case_name"
need_cmd objection

package="${PACKAGE:-${PACKAGE_NAME:-}}"
[[ -n "$package" ]] || die "PACKAGE is not set and PACKAGE_NAME is empty in case.env"

base=(objection -g "$package")
if [[ -n "${ADB_SERIAL:-}" ]]; then
  base+=(-S "$ADB_SERIAL")
fi

case "$mode" in
  explore)
    "${base[@]}" explore
    ;;
  ssl)
    "${base[@]}" run "android sslpinning disable" | tee "$CASE_DIR/dynamic/objection/sslpinning-disable.log"
    ;;
  root)
    "${base[@]}" run "android root disable" | tee "$CASE_DIR/dynamic/objection/root-disable.log"
    ;;
  command)
    cmd="${1:-}"
    [[ -n "$cmd" ]] || die "command mode requires an objection command string"
    "${base[@]}" run "$cmd" | tee "$CASE_DIR/dynamic/objection/command.log"
    ;;
  *)
    die "unknown objection mode: $mode"
    ;;
esac

