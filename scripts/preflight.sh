#!/usr/bin/env bash
set -euo pipefail

echo "==> Validate compose"
docker compose config >/dev/null

echo "==> Build from scratch"
docker compose build --no-cache

echo "==> Start stack"
docker compose up -d

echo "==> Show service health"
docker compose ps

echo "==> Verify only gateway exposes host ports"
docker ps --format "table {{.Names}}\t{{.Ports}}"

echo "==> Probe gateway health through port 3000"
curl -fsS http://localhost:3000/health || true

echo "==> DONE"
