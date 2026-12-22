#!/usr/bin/env bash
# New DSA problem note: ./scripts/dsa.sh <slug> [easy|medium|hard] [pattern]
# Example: ./scripts/dsa.sh two-sum easy arrays-hashing  ->  dsa/arrays-hashing/two-sum.md
set -euo pipefail
cd "$(dirname "$0")/.."

if [ $# -lt 1 ]; then
  echo "Usage: $0 <slug> [easy|medium|hard] [pattern]"
  echo "Patterns: arrays-hashing two-pointers sliding-window stack binary-search linked-lists"
  echo "          trees heaps graphs backtracking dp"
  exit 1
fi

SLUG="$1"
LEVEL="${2:-medium}"
PATTERN="${3:-misc}"
DIR="dsa/$PATTERN"
FILE="$DIR/$SLUG.md"
TITLE=$(echo "$SLUG" | tr '-' ' ')

mkdir -p "$DIR"
if [ -f "$FILE" ]; then
  echo "$FILE already exists"
else
  sed -e "s|{{TITLE}}|$TITLE|g" -e "s|{{LEVEL}}|$LEVEL|g" \
      -e "s|{{PATTERN}}|$PATTERN|g" -e "s|{{DATE}}|$(date +%F)|g" \
    templates/dsa.md > "$FILE"
  echo "Created $FILE"
fi

command -v code >/dev/null 2>&1 && code "$FILE" || true
