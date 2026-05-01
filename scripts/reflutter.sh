#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

case_name="${1:-}"
[[ -n "$case_name" ]] || die "usage: reflutter.sh <case>"
load_case "$case_name"
need_cmd reflutter

burp_host="${BURP_HOST:-127.0.0.1}"
out="$CASE_DIR/patched/reflutter"
rm -rf "$out"
mkdir -p "$out"

log "running reFlutter with Burp host: $burp_host"
(
  cd "$out"
  printf '%s\n' "$burp_host" | reflutter "$APK_PATH"
) | tee "$CASE_DIR/logs/reflutter.log"

log "reFlutter output directory: $out"
find "$out" -maxdepth 1 -type f -name '*.apk' -print | sed 's/^/[reverse-flutter] APK: /'

