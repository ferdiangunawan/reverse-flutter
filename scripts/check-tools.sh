#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

required=(
  apktool jadx adb aapt aapt2 apksigner zipalign
  java keytool jarsigner
  frida frida-ps frida-trace objection reflutter mobsfscan blutter
  curl unzip file
)

missing=0
for cmd in "${required[@]}"; do
  if command -v "$cmd" >/dev/null 2>&1; then
    printf '[ok] %-14s %s\n' "$cmd" "$(command -v "$cmd")"
  else
    printf '[missing] %s\n' "$cmd"
    missing=1
  fi
done

printf '\nVersions:\n'
apktool --version 2>/dev/null | sed 's/^/  apktool: /' || true
jadx --version 2>/dev/null | sed 's/^/  jadx: /' || true
adb version 2>/dev/null | head -1 | sed 's/^/  adb: /' || true
frida --version 2>/dev/null | sed 's/^/  frida: /' || true
objection version 2>/dev/null | sed 's/^/  /' || true
reflutter --help >/dev/null 2>&1 && printf '  reflutter: installed\n'
mobsfscan --version 2>/dev/null | sed 's/\x1b\[[0-9;]*m//g' | sed 's/^/  /' || true
java -version 2>&1 | head -1 | sed 's/^/  java: /' || true

printf '\nMobSF:\n'
if curl -fsSI "${MOBSF_URL:-http://127.0.0.1:8000}" >/dev/null 2>&1; then
  printf '  reachable: %s\n' "${MOBSF_URL:-http://127.0.0.1:8000}"
else
  printf '  not reachable: %s\n' "${MOBSF_URL:-http://127.0.0.1:8000}"
fi

printf '\nFrida server cache:\n'
if [[ -d "${FRIDA_SERVER_DIR:-}" ]]; then
  find "$FRIDA_SERVER_DIR" -maxdepth 1 -type f -perm -111 -name 'frida-server-*android*' -print | sed 's/^/  /'
else
  printf '  missing FRIDA_SERVER_DIR: %s\n' "${FRIDA_SERVER_DIR:-unset}"
fi

exit "$missing"

