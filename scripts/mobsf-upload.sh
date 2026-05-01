#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

case_name="${1:-}"
[[ -n "$case_name" ]] || die "usage: mobsf-upload.sh <case>"
load_case "$case_name"
need_cmd curl
need_cmd python3

[[ -n "${MOBSF_API_KEY:-}" ]] || die "MOBSF_API_KEY is not set. Use MobSF GUI or set it in .env."

out_dir="$CASE_DIR/static/mobsf"
mkdir -p "$out_dir"

upload_json="$out_dir/upload.json"
scan_json="$out_dir/scan.json"

curl -fsS \
  -H "Authorization: ${MOBSF_API_KEY}" \
  -F "file=@${APK_PATH}" \
  "${MOBSF_URL%/}/api/v1/upload" > "$upload_json"

hash="$(python3 - "$upload_json" <<'PY'
import json, sys
data = json.load(open(sys.argv[1]))
print(data.get("hash", ""))
PY
)"
scan_type="$(python3 - "$upload_json" <<'PY'
import json, sys
data = json.load(open(sys.argv[1]))
print(data.get("scan_type", "apk"))
PY
)"
file_name="$(python3 - "$upload_json" <<'PY'
import json, sys
data = json.load(open(sys.argv[1]))
print(data.get("file_name", ""))
PY
)"

[[ -n "$hash" ]] || die "MobSF upload did not return a hash. See $upload_json"

curl -fsS \
  -H "Authorization: ${MOBSF_API_KEY}" \
  -F "scan_type=${scan_type}" \
  -F "file_name=${file_name}" \
  -F "hash=${hash}" \
  "${MOBSF_URL%/}/api/v1/scan" > "$scan_json"

log "MobSF upload: $upload_json"
log "MobSF scan response: $scan_json"
log "Open GUI: ${MOBSF_URL%/}/"

