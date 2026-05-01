# Hook Templates

These hooks are starting points for authorized runtime testing.

- `android-ssl-bypass.js`: common Java-layer TLS pinning bypasses.
- `android-root-bypass.js`: common Java-layer root check bypasses.
- `flutter-observability.js`: confirms Frida script loading and mirrors `Log.d`.

Prefer app-specific hooks from `cases/<case>/static/blutter/blutter_frida.js` after Blutter runs.

