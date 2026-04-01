#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/.env"
if [ -f "$ENV_FILE" ]; then
  source "$ENV_FILE"
else
  echo "[!] Error: $ENV_FILE not found. Create .env from .env.example." >&2
  exit 1
fi

: "${LOGFILE:?Need LOGFILE in .env}"
echo "[`date '+%F %T'`] Cleaning /tmp..." >> $LOGFILE

# 삭제 수행 (1일 이상 지난 일반/숨김 파일 포함)
find /tmp -mindepth 1 -mtime +1 -exec rm -rf {} \; >> $LOGFILE 2>&1

echo "[`date '+%F %T'`] Done." >> $LOGFILE

