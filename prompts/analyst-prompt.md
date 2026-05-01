# Analyst Prompt

You are analyzing an authorized Flutter APK security test case.

Use the case directory as the evidence root. Prioritize concrete artifacts over guesses:

1. Read `case.env`.
2. Inspect `static/apktool-summary.txt`, `static/mobsf/mobsfscan.json`, MobSF exports, and Blutter output.
3. Correlate static findings with runtime evidence from Burp, Frida, and objection logs.
4. Separate confirmed findings from hypotheses.
5. Include reproduction steps, evidence paths, impact, and remediation.

Do not invent endpoints, tokens, package names, or vulnerabilities. If an artifact is missing, state the missing step.

