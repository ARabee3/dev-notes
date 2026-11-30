#!/usr/bin/env bash
# Create (if missing) and open today's log: log/YYYY-MM-DD.md
set -euo pipefail
cd "$(dirname "$0")/.."

TODAY=$(date +%F)
FILE="log/$TODAY.md"
START="2026-11-30"   # day 1 of the 4-week plan

to_epoch() {
  if date -j -f "%Y-%m-%d" "$1" +%s >/dev/null 2>&1; then
    date -j -f "%Y-%m-%d" "$1" +%s   # macOS
  else
    date -d "$1" +%s                 # Linux
  fi
}

DAYS=$(( ( $(to_epoch "$TODAY") - $(to_epoch "$START") ) / 86400 ))
WEEK=$(( DAYS / 7 + 1 ))
[ "$WEEK" -lt 1 ] && WEEK=1

if [ ! -f "$FILE" ]; then
  sed -e "s|{{DATE}}|$TODAY|g" -e "s|{{WEEK}}|$WEEK|g" templates/daily-log.md > "$FILE"
  echo "Created $FILE (week $WEEK, day $((DAYS + 1)))"
else
  echo "$FILE already exists"
fi

command -v code >/dev/null 2>&1 && code "$FILE" || true
