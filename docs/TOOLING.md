# Tool Map

| Tool | Purpose | Main Output |
| --- | --- | --- |
| apktool | Decode manifest, resources, assets | `static/apktool/` |
| JADX | Java/Kotlin decompile | `static/jadx/` |
| MobSF | Full automated mobile scan | `static/mobsf/` exports |
| mobsfscan | Source pattern scan | `static/mobsf/mobsfscan.json` |
| Blutter | Dart AOT classes, functions, object pool | `static/blutter/` |
| reFlutter | Patch Flutter engine / traffic routing | `patched/reflutter/` |
| apksigner/zipalign | Repack installable APK | `patched/*.signed.apk` |
| Burp Suite | Runtime HTTP(S) capture | `dynamic/burp/` |
| Frida | Runtime hooks | `dynamic/frida/` |
| objection | Runtime exploration and common bypasses | `dynamic/objection/` |

