# MobSF Usage

MobSF is expected at:

```bash
http://127.0.0.1:8000
```

Verify:

```bash
make check
```

## GUI Scan

1. Open `http://127.0.0.1:8000`.
2. Log in with your local MobSF credentials.
3. Upload `cases/<case>/input/original.apk`.
4. Wait for static analysis to complete.
5. Review:
   - Application permissions
   - Manifest analysis
   - Network security config
   - Hardcoded secrets
   - Firebase configuration
   - Trackers and URLs
6. Export PDF/JSON if needed.
7. Save exports under `cases/<case>/static/mobsf/`.

## API Scan

If you have a MobSF API key, put it in `.env`:

```bash
MOBSF_API_KEY=<token>
```

Then run:

```bash
make mobsf-upload CASE=<case>
```

If API auth fails, use the GUI flow.

