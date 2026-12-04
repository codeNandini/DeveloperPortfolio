#!/usr/bin/env bash
# Author: Nandini (Roll No: 2601060101)

if [ "$#" -lt 1 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_FOLDER="$1"
if [ ! -d "$SOURCE_FOLDER" ]; then
  echo "Error: Folder '$SOURCE_FOLDER' does not exist."
  exit 1
fi

BACKUP_ROOT="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_ROOT"

STAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_FILE="backup_${STAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_ROOT}/${ARCHIVE_FILE}"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"
EXIT_CODE=$?

LOG_TIME=$(date +"%Y-%m-%d %H:%M:%S")
if [ "$EXIT_CODE" -eq 0 ]; then
  FILE_SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
  echo "Backup successful! File: $ARCHIVE_FILE | Size: $FILE_SIZE"
  echo "[$LOG_TIME] SUCCESS: $ARCHIVE_FILE ($FILE_SIZE) created from $SOURCE_FOLDER" >> "${BACKUP_ROOT}/backup.log"
else
  echo "Error: Failed to create backup for '$SOURCE_FOLDER'."
  echo "[$LOG_TIME] FAILED: $ARCHIVE_FILE from $SOURCE_FOLDER" >> "${BACKUP_ROOT}/backup.log"
  exit 1
fi
