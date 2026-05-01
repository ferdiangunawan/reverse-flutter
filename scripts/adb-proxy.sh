#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

action="${1:-show}"
adb_cmd="$(adb_base)"

case "$action" in
  set)
    host="${BURP_HOST:-127.0.0.1}"
    port="${BURP_PORT:-8083}"
    eval "$adb_cmd shell settings put global http_proxy '$host:$port'"
    log "Android global proxy set to $host:$port"
    ;;
  clear|unset)
    eval "$adb_cmd shell settings put global http_proxy :0"
    eval "$adb_cmd shell settings delete global http_proxy" >/dev/null 2>&1 || true
    log "Android global proxy cleared"
    ;;
  show)
    eval "$adb_cmd shell settings get global http_proxy"
    ;;
  *)
    die "usage: adb-proxy.sh set|clear|show"
    ;;
esac

