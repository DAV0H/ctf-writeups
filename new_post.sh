#!/usr/bin/env bash
# Create a new write-up from the template.
# Usage: ./new_post.sh "TryHackMe: Volatility"
set -euo pipefail
TITLE="${1:?usage: ./new_post.sh \"Platform: Room Name\"}"
DATE=$(date +%Y-%m-%d)
SLUG=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-|-$//g')
FILE="_posts/${DATE}-${SLUG}.md"
[ -e "$FILE" ] && { echo "$FILE already exists"; exit 1; }
sed -e "s/^title: .*/title: \"$TITLE\"/" \
    -e "s/^date: YYYY-MM-DD/date: $DATE/" _templates/writeup-template.md > "$FILE"
echo "Created $FILE"
