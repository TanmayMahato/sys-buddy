#!/bin/bash

ENV_FILE="$(dirname "$0")/.env"

if [ ! -f "$ENV_FILE" ]; then echo "Missing .env"; exit 1; fi
export $(grep -v '^#' "$ENV_FILE" | xargs)

IFS=',' read -ra DIRS <<< "$BACKUP_DIRS"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p "$BACKUP_STORAGE"
BACKUP_FILE="$BACKUP_STORAGE/backup_$TIMESTAMP.tar.gz"

tar -czf "$BACKUP_FILE" "${DIRS[@]}" 2>/dev/null

find "$BACKUP_STORAGE" -type f -mtime +$RETENTION_DAYS -name "backup_*.tar.gz" -exec rm -f {} \;

echo "Backup saved: $BACKUP_FILE"
