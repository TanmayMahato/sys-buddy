#!/bin/bash

ENV_FILE="$(dirname "$0")/.env"

if [ ! -f "$ENV_FILE" ]; then echo "Missing .env"; exit 1; fi
export $(grep -v '^#' "$ENV_FILE" | xargs)

IFS=',' read -ra FILES <<< "$LOG_FILES"

echo "----- $(date) - Checking for: $SEVERITY -----" >> "$REPORT_FILE"

for FILE in "${FILES[@]}"; do
    if [ -f "$FILE" ]; then
        grep -i "$SEVERITY" "$FILE" >> "$REPORT_FILE"
    fi
done
