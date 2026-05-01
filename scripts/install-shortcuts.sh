#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

mkdir -p "$HOME/.local/bin"
ln -sf "$REPO_ROOT/scripts/rf.sh" "$HOME/.local/bin/rf"
ln -sf "$REPO_ROOT/scripts/rf.sh" "$HOME/.local/bin/reverse-flutter"

log "installed shortcuts:"
log "  rf"
log "  reverse-flutter"

