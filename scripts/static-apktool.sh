#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

case_name="${1:-}"
[[ -n "$case_name" ]] || die "usage: static-apktool.sh <case>"
load_case "$case_name"
need_cmd apktool
need_cmd aapt

out="$CASE_DIR/static/apktool"
summary="$CASE_DIR/static/apktool-summary.txt"

rm -rf "$out"
mkdir -p "$out"
apktool d -f "$APK_PATH" -o "$out" | tee "$CASE_DIR/logs/apktool.log"

{
  printf '# apktool summary\n\n'
  printf 'APK: %s\n' "$APK_PATH"
  printf 'Package: %s\n\n' "${PACKAGE_NAME:-unknown}"
  printf '## aapt permissions\n'
  aapt dump permissions "$APK_PATH" || true
  printf '\n## manifest permission lines\n'
  if [[ -f "$out/AndroidManifest.xml" ]]; then
    grep -nE '<uses-permission|<permission' "$out/AndroidManifest.xml" || true
  fi
  printf '\n## Firebase / Google config files\n'
  find "$out" -iname 'google-services.json' -o -iname '*firebase*' -o -iname '*google_app_id*' | sort || true
} > "$summary"

log "apktool output: $out"
log "summary: $summary"

