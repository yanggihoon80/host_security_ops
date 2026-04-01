#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/.env"
if [ -f "$ENV_FILE" ]; then
  source "$ENV_FILE"
else
  echo "[!] Error: $ENV_FILE not found. Create .env from .env.example." >&2
  exit 1
fi

# 설정
: "${BACKUP_DIR:?Need BACKUP_DIR in .env}"
: "${TARGET_DIR:?Need TARGET_DIR in .env}"
: "${DB_NAME:?Need DB_NAME in .env}"
: "${DB_HOST:?Need DB_HOST in .env}"
: "${DB_PORT:?Need DB_PORT in .env}"
DB_USER="${DB_USER:-}"
DB_PASS="${DB_PASS:-}"

# 날짜 접미사
DATE=$(date +'%Y-%m-%d')

DB_AUTH_ARGS=()
if [ -n "$DB_USER" ]; then
  DB_AUTH_ARGS+=("-u" "$DB_USER")
fi
if [ -n "$DB_PASS" ]; then
  DB_AUTH_ARGS+=("-p$DB_PASS")
fi
if [ -n "$DB_HOST" ]; then
  DB_AUTH_ARGS+=("-h" "$DB_HOST")
fi
if [ -n "$DB_PORT" ]; then
  DB_AUTH_ARGS+=("-P" "$DB_PORT")
fi

# 백업 대상 디렉토리 압축
mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/files_$DATE.tar.gz" "$TARGET_DIR"

# DB 백업
mysqldump "${DB_AUTH_ARGS[@]}" "$DB_NAME" > "$BACKUP_DIR/db_$DATE.sql"

# DB 압축
gzip "$BACKUP_DIR/db_$DATE.sql"

# 로그 기록
echo "[$(date '+%F %T')] Backup completed: files_$DATE.tar.gz, db_$DATE.sql.gz" >> "$BACKUP_DIR/backup.log"

# 오래된 백업 파일 삭제 (2일 이상 된 파일) 
find "$BACKUP_DIR" -type f -mtime +2 \( -name "*.tar.gz" -o -name "*.sql.gz" \) -exec rm -f {} \;

# 백업 완료 메시지 출력
echo "Backup completed successfully. Files and database have been backed up to $BACKUP_DIR."
