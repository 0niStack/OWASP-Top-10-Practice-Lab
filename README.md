# OWASP Top 10 Practice Lab on Podman

Local, isolated, intentionally vulnerable apps for learning web security.

**Rules:** localhost only, never on a public server, never on shared/corporate networks,
and only attack what you run yourself. Scripts refuse to start if `HOST_BIND` isn't loopback.

## Quick start
```bash
cp .env.example .env           # optional
./scripts/start-juiceshop.sh   # http://127.0.0.1:3000
./scripts/start-webgoat.sh     # http://127.0.0.1:8080/WebGoat
./scripts/status.sh
./scripts/logs.sh juice-shop
./scripts/stop.sh
./scripts/clean.sh
```

Plain one-liner (same as the scripts):
```bash
podman run -d --name juice-shop -p 127.0.0.1:3000:3000 \
  --cap-drop=ALL --security-opt=no-new-privileges docker.io/bkimminich/juice-shop
```

## Other options
- `compose.yaml` - `podman-compose up -d` (add `--profile webgoat` for WebGoat)
- `quadlet/juice-shop.container` - systemd-managed rootless container

## Hardening applied
| Flag | Purpose |
|---|---|
| `127.0.0.1:` port bind | unreachable from other machines |
| `--cap-drop=ALL` | no Linux capabilities |
| `no-new-privileges` | blocks privilege escalation |
| `--pids-limit`, `--memory` | contains runaway processes |
| dedicated network | separate from other containers |

Run rootless Podman (no sudo) for an extra layer of isolation.

## Practice ideas by OWASP Top 10 area
- Injection / XSS: Juice Shop search, login, feedback form
- Broken access control: basket IDs, admin pages, forged tokens
- Cryptographic failures: exposed files, weak JWT handling
- Security misconfiguration: error messages, exposed endpoints
- Guided lessons: WebGoat (step-by-step) and the Juice Shop score board

Tools to pair with it: browser DevTools, OWASP ZAP, Burp Suite Community.
Reference: https://owasp.org/www-project-top-ten/
