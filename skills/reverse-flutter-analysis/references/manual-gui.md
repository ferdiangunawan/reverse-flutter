# Manual GUI Steps

## Burp Suite

1. Open `Proxy`.
2. Open `Proxy settings`.
3. Add listener on port `8083`.
4. Bind listener to `All interfaces`.
5. In `Request handling`, enable `Support invisible proxying`.
6. Set `Intercept` to `Off` for passive capture.
7. Export relevant `HTTP history` items to `cases/<case>/dynamic/burp/`.

## MobSF

1. Open `http://127.0.0.1:8000`.
2. Log in.
3. Upload `cases/<case>/input/original.apk`.
4. Review permissions, manifest, network config, hardcoded secrets, Firebase config, URLs, trackers.
5. Export PDF/JSON to `cases/<case>/static/mobsf/`.

