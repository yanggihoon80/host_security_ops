# LinkValue Host Security Ops

## 개요

LinkValue Host Security Ops는 시큐리티와 운영(Ops) 파이프라인을 지원하는 스크립트 모음입니다. 이 프로젝트는 호스트 보안 점검, 루트킷 탐지, 불필요 임시파일 정리, 프로세스 제어 및 백업 자동화에 중점을 둡니다.

## 포함된 스크립트

- `detect_rootkit.sh` - 루트킷 탐지 및 기본 보안 점검
- `kill_process_if_found.sh` - 지정된 프로세스를 찾아 종료
- `clean_tmp.sh` - 임시 파일 정리
- `backup_daily.sh` - 일일 백업 스크립트

## 사용 방법

1. 저장소를 클론합니다.

```bash
git clone <repository-url>
cd linkvalue_host_security_ops
```

2. 실행 권한을 부여합니다.

```bash
chmod +x *.sh
```

3. `.env.example`를 복사하여 로컬 `.env`를 만듭니다.

```bash
cp .env.example .env
```

4. 스크립트를 실행합니다.

```bash
./detect_rootkit.sh
./kill_process_if_found.sh
./clean_tmp.sh
./backup_daily.sh
```

## 환경 변수

프로젝트는 민감한 정보를 `.env` 파일로 관리하도록 설계되었습니다. 이 저장소에 실제 값이 커밋되지 않도록 주의하세요.

## .env 예시

프로젝트에서 사용되는 환경 변수는 `.env.example`에 정의되어 있습니다. 로컬에서 `.env`를 생성하고 실제 값을 채워주세요.

```bash
cp .env.example .env
```

예시 내용:

```bash
BACKUP_DIR=/path/to/backup
TARGET_DIR=/path/to/target
DB_NAME=your_database_name
#DB_USER=your_db_user
#DB_PASS=your_db_password
LOGFILE=/var/log/clean_tmp.log
LOG_DIR=/var/log/rootkit-scan
TARGET_USER=test
```

## 주의사항

- 이 README는 공개 저장소에 올릴 수 있도록 작성되었습니다.
- 실제 비밀값은 절대 커밋하지 마세요.
- `.env` 파일은 로컬에서만 관리하고 공유하지 마세요.
