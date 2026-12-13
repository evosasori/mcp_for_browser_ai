#!/usr/bin/env bash
set -euo pipefail

if ss -ltn 2>/dev/null | grep -q ':9222 '; then
  echo "Brave CDP already listening on 127.0.0.1:9222"
  exit 0
fi

nohup /usr/bin/brave \
  --remote-debugging-port=9222 \
  --remote-debugging-address=127.0.0.1 \
  "$@" >/dev/null 2>&1 &

echo "Brave started with CDP on 127.0.0.1:9222 (PID $!)"
