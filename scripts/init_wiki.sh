#!/usr/bin/env bash
set -euo pipefail

DOMAIN_NAME="${1:-General Domain}"
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

INDEX_FILE="$ROOT_DIR/wiki/index.md"
LOG_FILE="$ROOT_DIR/wiki/log.md"
SCHEMA_FILE="$ROOT_DIR/schema/WIKI_SCHEMA.md"

sed -i.bak "s/{{DOMAIN_NAME}}/$DOMAIN_NAME/g" "$INDEX_FILE" "$SCHEMA_FILE" || true
rm -f "$INDEX_FILE.bak" "$SCHEMA_FILE.bak"

if ! grep -q "\[Initialized\]" "$LOG_FILE"; then
  {
    echo "## [Initialized] scaffold | $DOMAIN_NAME"
    echo
    echo "- Initialized wiki scaffold for domain: $DOMAIN_NAME"
    echo "- Next step: ingest first source bundle and create first synthesis pages."
    echo
  } >> "$LOG_FILE"
fi

echo "Initialized LLM Wiki template for domain: $DOMAIN_NAME"
