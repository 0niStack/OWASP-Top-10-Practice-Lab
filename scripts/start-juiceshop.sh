#!/usr/bin/env bash
. "$(dirname "$0")/common.sh"
podman rm -f juice-shop >/dev/null 2>&1 || true
podman run -d --name juice-shop \
  --network "$NET" \
  -p "${HOST_BIND}:${JUICE_PORT}:3000" \
  --cap-drop=ALL \
  --security-opt=no-new-privileges \
  --pids-limit=512 --memory=1g \
  "${JUICE_IMAGE}"
echo "Juice Shop: http://${HOST_BIND}:${JUICE_PORT}"
