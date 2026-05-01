#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

case_name="${1:-}"
input_apk="${2:-}"
[[ -n "$case_name" ]] || die "usage: sign-apk.sh <case> [apk]"
load_case "$case_name"
need_cmd keytool
need_cmd zipalign
need_cmd apksigner

if [[ -z "$input_apk" ]]; then
  input_apk="$(find "$CASE_DIR/patched" -type f -name '*.apk' | sort | tail -1)"
fi
[[ -n "$input_apk" && -f "$input_apk" ]] || die "patched APK not found. Pass APK path or run reflutter first."

ks="$CASE_DIR/patched/debug.keystore"
aligned="$CASE_DIR/patched/$(basename "${input_apk%.apk}").aligned.apk"
signed="$CASE_DIR/patched/$(basename "${input_apk%.apk}").signed.apk"

if [[ ! -f "$ks" ]]; then
  keytool -genkeypair \
    -keystore "$ks" \
    -storepass android \
    -keypass android \
    -alias androiddebugkey \
    -keyalg RSA \
    -keysize 2048 \
    -validity 10000 \
    -dname "CN=Android Debug,O=Reverse Flutter,C=ID" >/dev/null
fi

zipalign -f -p 4 "$input_apk" "$aligned"
apksigner sign \
  --ks "$ks" \
  --ks-pass pass:android \
  --key-pass pass:android \
  --out "$signed" \
  "$aligned"
apksigner verify -v "$signed" | tee "$CASE_DIR/logs/apksigner-verify.log"

log "signed APK: $signed"
log "install with: adb install -r \"$signed\""

