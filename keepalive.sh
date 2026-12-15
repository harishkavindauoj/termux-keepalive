#!/data/data/com.termux/files/usr/bin/bash
# Usage: ./keepalive.sh [interval_seconds] [url]
INTERVAL="${1:-10}"
URL="${2:-http://connectivitycheck.gstatic.com/generate_204}"
termux-wake-lock
trap 'termux-wake-unlock; exit' INT TERM
while :; do
  curl -sI -m 5 "$URL" >/dev/null && s=ok || s=FAIL
  echo "$s $(date +%T)"
  sleep "$INTERVAL"
done