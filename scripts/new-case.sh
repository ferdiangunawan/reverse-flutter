#!/usr/bin/env bash
set -euo pipefail

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/common.sh"

name="${1:-}"
apk="${2:-}"
[[ -n "$name" ]] || die "usage: new-case.sh <case> <apk>"
[[ -n "$apk" ]] || die "usage: new-case.sh <case> <apk>"
[[ -f "$apk" ]] || die "APK not found: $apk"

safe_name="$(printf '%s' "$name" | tr -c 'A-Za-z0-9._-' '-')"
[[ "$safe_name" == "$name" ]] || die "case name must use only letters, digits, dot, underscore, or dash"

dir="$(case_dir "$name")"
[[ ! -e "$dir" ]] || die "case already exists: $dir"

mkdir -p \
  "$dir/input" \
  "$dir/static/apktool" \
  "$dir/static/jadx" \
  "$dir/static/mobsf" \
  "$dir/static/blutter" \
  "$dir/dynamic/burp" \
  "$dir/dynamic/frida" \
  "$dir/dynamic/objection" \
  "$dir/patched" \
  "$dir/reports" \
  "$dir/logs" \
  "$dir/tmp"

cp "$apk" "$dir/input/original.apk"
package="$(detect_package "$dir/input/original.apk" || true)"

write_case_env "$dir/case.env" \
  "CASE_NAME=$name" \
  "CASE_DIR=$dir" \
  "APK_PATH=$dir/input/original.apk" \
  "PACKAGE_NAME=${package:-}" \
  "CREATED_AT=$(date -u +%Y-%m-%dT%H:%M:%SZ)"

cat > "$dir/README.md" <<EOF
# Case: $name

APK: \`input/original.apk\`
Package: \`${package:-unknown}\`

Use:

\`\`\`bash
make static CASE=$name
make blutter CASE=$name
make reflutter CASE=$name BURP_HOST=<burp-host-ip>
make sign CASE=$name
\`\`\`
EOF

log "created case: $dir"
if [[ -n "${package:-}" ]]; then
  log "detected package: $package"
else
  log "package not detected; set PACKAGE_NAME manually in $dir/case.env if needed"
fi

