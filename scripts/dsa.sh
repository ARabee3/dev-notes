#!/usr/bin/env bash
# New DSA problem note: ./scripts/dsa.sh <slug> [easy|medium|hard]
# Example: ./scripts/dsa.sh two-sum easy  ->  dsa/2026-11-30-two-sum.md
set -euo pipefail
cd "$(dirname "$0")/.."

if [ $# -lt 1 ]; then
  echo "Usage: $0 <slug> [easy|medium|hard]"
  exit 1
fi

SLUG="$1"
LEVEL="${2:-medium}"
FILE="dsa/$(date +%F)-$SLUG.md"
TITLE=$(echo "$SLUG" | tr '-' ' ')

if [ -f "$FILE" ]; then
  echo "$FILE already exists"
else
  sed -e "s|{{TITLE}}|$TITLE|g" -e "s|{{LEVEL}}|$LEVEL|g" -e "s|{{DATE}}|$(date +%F)|g" \
    templates/dsa.md > "$FILE"
  echo "Created $FILE"
fi

command -v code >/dev/null 2>&1 && code "$FILE" || true
