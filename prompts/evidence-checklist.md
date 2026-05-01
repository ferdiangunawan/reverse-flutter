# Evidence Checklist

Collect these artifacts before writing the final report:

- Original APK hash and package name.
- `AndroidManifest.xml` and permission summary.
- `google-services.json` or Firebase config files, if present.
- MobSF PDF/JSON export.
- `mobsfscan.json`.
- JADX search hits for auth, token, pinning, root, Firebase, and API base URLs.
- Blutter `pp.txt`, `objs.txt`, and `blutter_frida.js`.
- reFlutter patched APK path and signing verification output.
- Burp HTTP history export on port `8083`.
- Frida and objection logs for each bypass/hook used.
- Device proxy state and device ABI.

