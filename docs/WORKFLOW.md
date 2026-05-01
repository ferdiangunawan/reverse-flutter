# End-To-End Workflow

Use this workflow only for APKs you are authorized to test.

## 1. Verify Tools

```bash
make check
```

## 2. Create A Case

```bash
make new CASE=my-app APK=/absolute/path/to/app.apk
```

The case structure is:

```text
cases/my-app/
  input/original.apk
  static/
  dynamic/
  patched/
  reports/
  logs/
  case.env
```

## 3. Static Analysis

```bash
make static CASE=my-app
make blutter CASE=my-app
```

Outputs:

- `static/apktool/`: manifest, resources, assets.
- `static/apktool-summary.txt`: permissions and Firebase/config file index.
- `static/jadx/`: Java/Kotlin decompile output.
- `static/mobsf/mobsfscan.json`: source pattern scan.
- `static/blutter/`: Dart object pool, classes, functions, and `blutter_frida.js`.

## 4. MobSF GUI

Use MobSF for the full APK scan. See `docs/MOBSF.md`.

## 5. Burp Setup

Configure Burp before dynamic testing. See `docs/BURP.md`.

## 6. Patch With reFlutter

```bash
make reflutter CASE=my-app BURP_HOST=<your-computer-lan-ip>
make sign CASE=my-app
adb install -r cases/my-app/patched/reflutter/*.signed.apk
```

For Flutter `3.24.0+`, reFlutter may not hardcode proxy IP/port. Set Android proxy:

```bash
make proxy-set BURP_HOST=<your-computer-lan-ip> BURP_PORT=8083
```

Clear it after testing:

```bash
make proxy-clear
```

## 7. Frida And objection

Start `frida-server` on a rooted device:

```bash
make frida-server
```

Run generic hooks:

```bash
make hook-ssl CASE=my-app
make hook-root CASE=my-app
```

Run objection:

```bash
make objection-explore CASE=my-app
make objection-ssl CASE=my-app
make objection-root CASE=my-app
```

If package detection failed, pass it explicitly:

```bash
make hook-ssl CASE=my-app PACKAGE=com.example.app
```

## 8. Report

```bash
make report CASE=my-app
```

Then fill `cases/my-app/reports/reverse-report.md` using artifacts from the case.

