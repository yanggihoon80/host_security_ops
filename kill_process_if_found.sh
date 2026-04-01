#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/.env"
if [ -f "$ENV_FILE" ]; then
  source "$ENV_FILE"
else
  echo "[!] Error: $ENV_FILE not found. Create .env from .env.example." >&2
  exit 1
fi

: "${TARGET_USER:?Need TARGET_USER in .env}"

# 해당 사용자의 모든 PID 가져오기
PIDS=$(ps -u "$TARGET_USER" -o pid= | awk '{print $1}')

if [ -z "$PIDS" ]; then
  echo "[=] $TARGET_USER 사용자의 실행 중인 프로세스가 없습니다."
else
  echo "[!] $TARGET_USER 사용자의 프로세스를 종료합니다..."
  for pid in $PIDS; do
    kill -9 "$pid" 2>/dev/null && echo "→ PID $pid 종료됨"
  done
fi