#!/usr/bin/env bash
# usage: scripts/logs.sh juice-shop|webgoat
podman logs -f "${1:-juice-shop}"
