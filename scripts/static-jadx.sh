#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

case_name="${1:-}"
[[ -n "$case_name" ]] || die "usage: static-jadx.sh <case>"
load_case "$case_name"
need_cmd jadx

out="$CASE_DIR/static/jadx"
rm -rf "$out"
mkdir -p "$out"
jadx -d "$out" "$APK_PATH" | tee "$CASE_DIR/logs/jadx.log"

log "jadx output: $out"

