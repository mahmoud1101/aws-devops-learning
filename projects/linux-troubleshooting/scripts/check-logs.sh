#!/usr/bin/env bash

LOG_DIR="${1:-$(dirname -- "$0")/../sample-logs}"

if [ ! -d "$LOG_DIR" ]; then
  echo "Log folder not found." >&2
  exit 1
fi

FILE_COUNT=0

for LOG_FILE in "$LOG_DIR"/*.log; do
  [ -f "$LOG_FILE" ] || continue
  FILE_COUNT=$((FILE_COUNT + 1))
  ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")
  GREP_STATUS=$?
  if [ "$GREP_STATUS" -gt 1 ]; then
    echo "Could not read log: $LOG_FILE" >&2
    exit 1
  fi
  echo "$(basename -- "$LOG_FILE"): $ERROR_COUNT error line(s)"
done

if [ "$FILE_COUNT" -eq 0 ]; then
  echo "No .log files found."
fi
