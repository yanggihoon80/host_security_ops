#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/.env"
if [ -f "$ENV_FILE" ]; then
  source "$ENV_FILE"
else
  echo "[!] Error: $ENV_FILE not found. Create .env from .env.example." >&2
  exit 1
fi

: "${LOG_DIR:?Need LOG_DIR in .env}"
mkdir -p "$LOG_DIR"
DATE=$(date "+%Y-%m-%d_%H-%M-%S")
LOG_FILE="$LOG_DIR/scan_$DATE.log"

echo "[+] 루트킷 탐지 시작: $DATE" | tee -a $LOG_FILE

# rkhunter 실행
if command -v rkhunter >/dev/null 2>&1; then
  echo "[*] rkhunter 검사 중..." | tee -a $LOG_FILE
  sudo rkhunter --update >> $LOG_FILE
  sudo rkhunter --check --sk >> $LOG_FILE
else
  echo "[!] rkhunter 설치되어 있지 않음" | tee -a $LOG_FILE
fi

# chkrootkit 실행
if command -v chkrootkit >/dev/null 2>&1; then
  echo "[*] chkrootkit 검사 중..." | tee -a $LOG_FILE
  sudo chkrootkit >> $LOG_FILE
else
  echo "[!] chkrootkit 설치되어 있지 않음" | tee -a $LOG_FILE
fi

echo "[+] 검사 완료. 결과: $LOG_FILE"
