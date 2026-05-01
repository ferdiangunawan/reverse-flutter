# Agent Workflow

Use this repository only for authorized mobile application security testing.

Default flow:

1. Run `make check`.
2. Create a case with `make new CASE=<name> APK=/absolute/path/app.apk`.
3. Run static analysis with `make static CASE=<name>`.
4. Run Blutter with `make blutter CASE=<name>` for Flutter AOT artifacts.
5. Patch, sign, and install with `make reflutter`, `make sign`, then `adb install`.
6. Use Burp, Frida, and objection for dynamic analysis.
7. Write the final report from `prompts/report-template.md`.

Do not commit case outputs, APKs, traffic captures, tokens, keystores, or decompiled proprietary source.

