#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

case_name="${1:-}"
[[ -n "$case_name" ]] || die "usage: mobsfscan.sh <case>"
load_case "$case_name"
need_cmd mobsfscan

src="$CASE_DIR/static/apktool"
[[ -d "$src" ]] || die "run apktool first: make apktool CASE=$case_name"

out="$CASE_DIR/static/mobsf/mobsfscan.json"
mkdir -p "$(dirname "$out")"
mobsfscan --json --type android --output "$out" "$src" | tee "$CASE_DIR/logs/mobsfscan.log"

log "mobsfscan JSON: $out"

