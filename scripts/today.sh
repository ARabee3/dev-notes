#!/usr/bin/env bash
# Create (if missing) and open today's log: log/YYYY-MM-DD.md
# Fills in today's row from PLAN.md.
set -euo pipefail
cd "$(dirname "$0")/.."

TODAY=$(date +%F)
FILE="log/$TODAY.md"
START="2026-12-21"   # Day 1 of the 14-day sprint

to_epoch() {
  if date -j -f "%Y-%m-%d" "$1" +%s >/dev/null 2>&1; then
    date -j -f "%Y-%m-%d" "$1" +%s   # macOS
  else
    date -d "$1" +%s                 # Linux
  fi
}

DAY=$(( ( $(to_epoch "$TODAY") - $(to_epoch "$START") ) / 86400 + 1 ))
[ "$DAY" -lt 1 ] && DAY=1

PLAN_TEXT=$(awk -F'|' -v d="$DAY" '
  { gsub(/^ +| +$/, "", $2) }
  $2 == d {
    for (i = 3; i <= 7; i++) gsub(/^ +| +$/, "", $i)
    print "- **DSA:** " $4
    print "- **Main topic:** " $5
    print "- **Build:** " $6
    print "- **Fundamentals:** " $7
  }' PLAN.md)

if [ -z "$PLAN_TEXT" ]; then
  PLAN_TEXT="- Interview mode: 2 DSA, 5 applications, 30 min shaky list, mocks (see PLAN.md)"
fi

mkdir -p log
if [ ! -f "$FILE" ]; then
  printf '%s\n' "$PLAN_TEXT" > /tmp/devnotes-plan.txt
  awk -v date="$TODAY" -v day="$DAY" '
    /\{\{PLAN\}\}/ { while ((getline line < "/tmp/devnotes-plan.txt") > 0) print line; next }
    { gsub(/\{\{DATE\}\}/, date); gsub(/\{\{DAY\}\}/, day); print }
  ' templates/daily-log.md > "$FILE"
  rm -f /tmp/devnotes-plan.txt
  echo "Created $FILE (day $DAY of 14)"
else
  echo "$FILE already exists"
fi

command -v code >/dev/null 2>&1 && code "$FILE" || true
