#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

case_name="${1:-}"
[[ -n "$case_name" ]] || die "usage: report.sh <case>"
load_case "$case_name"

out="$CASE_DIR/reports/reverse-report.md"
if [[ -f "$out" ]]; then
  log "report already exists: $out"
  exit 0
fi

sed \
  -e "s/{{CASE_NAME}}/$CASE_NAME/g" \
  -e "s/{{PACKAGE_NAME}}/${PACKAGE_NAME:-unknown}/g" \
  -e "s#{{APK_PATH}}#$APK_PATH#g" \
  "$REPO_ROOT/prompts/report-template.md" > "$out"

log "report draft: $out"

