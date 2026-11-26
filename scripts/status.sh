#!/usr/bin/env bash
podman ps -a --filter name=juice-shop --filter name=webgoat \
  --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'
