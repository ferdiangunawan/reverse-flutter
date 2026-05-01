#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"
need_cmd adb
need_cmd frida-ps

adb_cmd="$(adb_base)"
abi="$(eval "$adb_cmd shell getprop ro.product.cpu.abi" | tr -d '\r' | head -1)"
[[ -n "$abi" ]] || die "could not detect device ABI"

case "$abi" in
  arm64-v8a) server="$FRIDA_SERVER_DIR/frida-server-17.9.3-android-arm64" ;;
  armeabi-v7a|armeabi) server="$FRIDA_SERVER_DIR/frida-server-17.9.3-android-arm" ;;
  x86_64) server="$FRIDA_SERVER_DIR/frida-server-17.9.3-android-x86_64" ;;
  *) die "unsupported ABI: $abi" ;;
esac

[[ -f "$server" ]] || die "missing frida-server for $abi: $server"

eval "$adb_cmd push '$server' /data/local/tmp/frida-server"
eval "$adb_cmd shell chmod 755 /data/local/tmp/frida-server"

set +e
eval "$adb_cmd shell su -c '/data/local/tmp/frida-server >/dev/null 2>&1 &'"
started=$?
set -e
if [[ "$started" -ne 0 ]]; then
  log "su failed; trying non-root start. This only works on compatible rooted/debuggable setups."
  eval "$adb_cmd shell '/data/local/tmp/frida-server >/dev/null 2>&1 &'"
fi

sleep 1
frida-ps -U | head

