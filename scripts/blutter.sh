#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

case_name="${1:-}"
[[ -n "$case_name" ]] || die "usage: blutter.sh <case>"
load_case "$case_name"
need_cmd blutter

export PATH="/opt/homebrew/opt/llvm@16/bin:$PATH"
export CMAKE_PREFIX_PATH="/opt/homebrew/opt/llvm@16:${CMAKE_PREFIX_PATH:-}"
export PKG_CONFIG_PATH="/opt/homebrew/opt/icu4c@78/lib/pkgconfig:/opt/homebrew/opt/capstone/lib/pkgconfig:${PKG_CONFIG_PATH:-}"

out="$CASE_DIR/static/blutter"
rm -rf "$out"
mkdir -p "$out"

blutter "$APK_PATH" "$out" | tee "$CASE_DIR/logs/blutter.log"

log "Blutter output: $out"
log "Frida hook template: $out/blutter_frida.js"

