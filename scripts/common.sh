#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [ -f "$ROOT/.env" ]; then . "$ROOT/.env"; else . "$ROOT/.env.example"; fi
if [ "${HOST_BIND}" != "127.0.0.1" ] && [ "${HOST_BIND}" != "::1" ]; then
  echo "Refusing to run: HOST_BIND must be 127.0.0.1 or ::1 (got '${HOST_BIND}')." >&2
  echo "Vulnerable labs must never be exposed beyond localhost." >&2
  exit 1
fi
command -v podman >/dev/null || { echo "podman not found. Install it first."; exit 1; }
NET=owasp-lab-net
podman network exists "$NET" 2>/dev/null || podman network create "$NET" >/dev/null
