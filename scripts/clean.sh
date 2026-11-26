#!/usr/bin/env bash
podman rm -f juice-shop webgoat 2>/dev/null || true
podman network rm owasp-lab-net 2>/dev/null || true
echo "Lab containers and network removed. (Images kept; remove with 'podman rmi'.)"
