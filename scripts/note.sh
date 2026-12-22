#!/usr/bin/env bash
# New topic note: ./scripts/note.sh <area> <slug>
# Example: ./scripts/note.sh os deadlocks  ->  topics/os/deadlocks.md
# Only write a note for a real gap (something the quiz showed I didn't know).
set -euo pipefail
cd "$(dirname "$0")/.."

if [ $# -lt 2 ]; then
  echo "Usage: $0 <area> <slug>"
  echo "Areas: $(ls topics | tr '\n' ' ')"
  exit 1
fi

AREA="$1"
SLUG="$2"
DIR="topics/$AREA"
FILE="$DIR/$SLUG.md"
TITLE=$(echo "$SLUG" | tr '-' ' ')

mkdir -p "$DIR"
if [ -f "$FILE" ]; then
  echo "$FILE already exists"
else
  sed -e "s|{{TITLE}}|$TITLE|g" -e "s|{{AREA}}|$AREA|g" -e "s|{{DATE}}|$(date +%F)|g" \
    templates/topic.md > "$FILE"
  echo "Created $FILE"
fi

command -v code >/dev/null 2>&1 && code "$FILE" || true
