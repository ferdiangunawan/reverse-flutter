#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

usage() {
  cat <<'EOF'
reverse-flutter command wrapper

Usage:
  ./scripts/rf.sh check
  ./scripts/rf.sh new <case> <apk>
  ./scripts/rf.sh apktool <case>
  ./scripts/rf.sh jadx <case>
  ./scripts/rf.sh mobsfscan <case>
  ./scripts/rf.sh mobsf-upload <case>
  ./scripts/rf.sh blutter <case>
  ./scripts/rf.sh reflutter <case>
  ./scripts/rf.sh sign <case> [apk]
  ./scripts/rf.sh proxy set|clear|show
  ./scripts/rf.sh frida-server
  ./scripts/rf.sh hook <case> <hook.js>
  ./scripts/rf.sh objection <case> explore|ssl|root|command "<cmd>"
  ./scripts/rf.sh report <case>

Prefer Makefile targets for daily use. Run: make help
EOF
}

cmd="${1:-help}"
shift || true

case "$cmd" in
  help|-h|--help) usage ;;
  check) "$SCRIPT_DIR/check-tools.sh" "$@" ;;
  new) "$SCRIPT_DIR/new-case.sh" "$@" ;;
  apktool) "$SCRIPT_DIR/static-apktool.sh" "$@" ;;
  jadx) "$SCRIPT_DIR/static-jadx.sh" "$@" ;;
  mobsfscan) "$SCRIPT_DIR/mobsfscan.sh" "$@" ;;
  mobsf-upload) "$SCRIPT_DIR/mobsf-upload.sh" "$@" ;;
  blutter) "$SCRIPT_DIR/blutter.sh" "$@" ;;
  reflutter) "$SCRIPT_DIR/reflutter.sh" "$@" ;;
  sign) "$SCRIPT_DIR/sign-apk.sh" "$@" ;;
  proxy) "$SCRIPT_DIR/adb-proxy.sh" "$@" ;;
  frida-server) "$SCRIPT_DIR/frida-server.sh" "$@" ;;
  hook) "$SCRIPT_DIR/frida-hook.sh" "$@" ;;
  objection) "$SCRIPT_DIR/objection-run.sh" "$@" ;;
  report) "$SCRIPT_DIR/report.sh" "$@" ;;
  *) usage; exit 2 ;;
esac

