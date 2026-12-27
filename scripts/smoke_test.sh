#!/usr/bin/env bash
set -euo pipefail

URL="${1:-http://localhost/health}"
RETRIES=10

for i in $(seq 1 $RETRIES); do
  if curl -fsS "$URL" | grep -q '"status":"ok"'; then
    echo "✅ Smoke test bestået: $URL"
    exit 0
  fi
  echo "Venter på appen... ($i/$RETRIES)"
  sleep 2
done

echo "❌ Smoke test fejlede: $URL"
exit 1