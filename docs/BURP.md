# Burp Suite GUI Setup

Use Burp Suite for traffic capture on port `8083`.

## Listener

1. Open Burp Suite.
2. Go to `Proxy`.
3. Open `Proxy settings`.
4. Under `Proxy listeners`, click `Add`.
5. Set bind port to `8083`.
6. Set bind address to `All interfaces`.
7. Open `Request handling`.
8. Enable `Support invisible proxying`.
9. Save the listener.

## Intercept Mode

1. Go to `Proxy`.
2. Go to `Intercept`.
3. Set intercept to `Off` for passive capture.
4. Use `HTTP history` as the main evidence view.

## Android Proxy

For Flutter versions where reFlutter no longer hardcodes proxy settings:

```bash
make proxy-set BURP_HOST=<your-computer-lan-ip> BURP_PORT=8083
```

Use a LAN IP reachable from the device, not `127.0.0.1`.

## Evidence Export

1. Go to `Proxy > HTTP history`.
2. Select relevant requests.
3. Right-click and choose `Save item`.
4. Save under `cases/<case>/dynamic/burp/`.

