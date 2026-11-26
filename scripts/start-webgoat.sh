#!/usr/bin/env bash
. "$(dirname "$0")/common.sh"
podman rm -f webgoat >/dev/null 2>&1 || true
podman run -d --name webgoat \
  --network "$NET" \
  -p "${HOST_BIND}:${WEBGOAT_PORT}:8080" \
  -p "${HOST_BIND}:${WEBWOLF_PORT}:9090" \
  --cap-drop=ALL \
  --security-opt=no-new-privileges \
  --pids-limit=1024 --memory=2g \
  "${WEBGOAT_IMAGE}"
echo "WebGoat:  http://${HOST_BIND}:${WEBGOAT_PORT}/WebGoat  (give it ~30-60s to boot)"
echo "WebWolf:  http://${HOST_BIND}:${WEBWOLF_PORT}/WebWolf"
