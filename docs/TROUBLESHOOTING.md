# Troubleshooting

## `java` cannot be found

This repo expects Homebrew OpenJDK symlinks in `~/.local/bin`.

Check:

```bash
which java
java -version
```

## `apksigner` fails

Run:

```bash
make check
```

Verify `apksigner`, `zipalign`, `keytool`, and `java` all resolve from PATH.

## Blutter build fails on macOS

Blutter may compile Dart VM support code on first run. The script sets:

- `PATH=/opt/homebrew/opt/llvm@16/bin:$PATH`
- `CMAKE_PREFIX_PATH=/opt/homebrew/opt/llvm@16`
- `PKG_CONFIG_PATH` for `icu4c@78` and `capstone`

If the app is not `arm64-v8a` Flutter release, Blutter may not support it.

## Frida cannot connect

Confirm:

```bash
adb devices
make frida-server
frida-ps -U
```

The device-side `frida-server` version must match host Frida. This repo uses the cached `17.9.3` binaries configured in `.env.example`.

## Burp shows no traffic

Check:

- Burp listener is on `8083`.
- Listener bind address is `All interfaces`.
- Invisible proxying is enabled.
- Android proxy points to the computer LAN IP, not `127.0.0.1`.
- The APK installed is the signed reFlutter APK.

