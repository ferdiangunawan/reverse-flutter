# Reverse Flutter Report: {{CASE_NAME}}

Package: `{{PACKAGE_NAME}}`

APK: `{{APK_PATH}}`

## Scope

- Application:
- APK source:
- Test device:
- Burp host/port:
- Authorization:

## Executive Summary

TBD.

## Tooling

- apktool:
- MobSF:
- Blutter:
- reFlutter:
- Frida:
- objection:
- Burp Suite:

## Static Analysis

### Manifest And Permissions

Evidence:
- `static/apktool-summary.txt`

### Assets And Firebase Configuration

Evidence:
- `static/apktool/`
- MobSF exports

### Decompiled Java/Kotlin

Evidence:
- `static/jadx/`

### Dart AOT / Blutter

Evidence:
- `static/blutter/pp.txt`
- `static/blutter/objs.txt`
- `static/blutter/blutter_frida.js`

## Dynamic Analysis

### Network Traffic

Evidence:
- `dynamic/burp/`
- Burp HTTP history exports

### Runtime Hooks

Evidence:
- `dynamic/frida/`
- `dynamic/objection/`

## Findings

### Finding 1: TBD

- Severity:
- Status: Confirmed / Needs validation
- Evidence:
- Impact:
- Reproduction:
- Recommendation:

## Open Questions

- TBD

## Appendix

- Commands run:
- Files reviewed:

