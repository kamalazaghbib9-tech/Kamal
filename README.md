# SENTINEL X — Defensive Security Intelligence Platform

A runnable local MVP for authorized website security posture checks. Built with FastAPI, SQLite, vanilla HTML/CSS/JS, and pytest.

## Requirements
- Python 3.10+
- Internet access from the host for checks against public websites

## Run
```bash
python -m venv .venv
# Windows: .venv\\Scripts\\activate
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --host 127.0.0.1 --port 8000
```
Open `http://127.0.0.1:8000` in a browser. Create an account; password must be at least 10 characters.

## Test
```bash
pytest -q
```

## Implemented
- User registration/login with PBKDF2 password hashing and opaque bearer tokens.
- Per-user asset isolation, explicit authorization requirement, asset deletion.
- Defensive HTTP/TLS/header/cookie/mixed-content/DNS checks with persisted findings.
- SSRF protections: HTTP(S)-only, reject credentials, private/reserved/loopback/link-local IPs, disable redirect following, bounded request timeout.
- Vulnerability workflow states, deterministic local analyst, incidents, dashboard metrics, scan history, CSV export.

## Limitations
- This is an MVP, not a certified enterprise security product.
- SPF/DMARC TXT checks are UNVERIFIED because no DNS TXT resolver is included.
- Redirect destinations are intentionally not followed; verify them manually.
- No scheduled/continuous monitoring, email notifications, external LLM, PDF report, RBAC roles, admin console, cloud deployment, or production-grade rate limiting yet.
- CORS is permissive for local development; restrict origins before public deployment. Add HTTPS termination, secure cookies, CSRF protections, secret management, audit hardening, and a production database before deployment.
- Scans are restricted to public IP targets. Do not scan systems without explicit authorization.
