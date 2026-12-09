# Trend Leader — 개발 환경 가이드

> 01번 산출물 | v1.0 | 2026-12-08 KST | 2학기 캡스톤 제출 및 개발자 환경 이해용
> 코드 기준: feature/dev `d5d3fb0b6d936740f7ee767e5ee49205698f931c` (PR #153 R20 통합).
> 최종 정합성 검토 2026-12-09: 최신 dev `17594a40c535fec197746f87bb604ab183e491bb`의 CI 성공 및 운영 증거 갱신. 기존 개발 환경 코드 링크는 작성 당시 고정 revision.
> 마지막 확인된 API 배포 제품: `0ee1cefae6b775a8181885296de5dca60d0f6b8e` (Release #2). 운영 배포본과 최신 dev는 다르다.

## 1. 목적과 개발 기술

Trend Leader는 사용자의 관심 카테고리를 기반으로 최신 수집 트렌드를 탐색하는 Android 중심 모바일 앱이다. React Native 앱과 FastAPI REST API, MariaDB를 사용하며, 외부 데이터는 별도 수집·독립 검증·저장 경로로 처리한다. 개발 환경은 개인 개발, 격리 검증, 실제 전시 환경을 구분하여 데이터와 권한을 보호한다.

| 구분 | 도구 / 설정 | 기준 및 역할 |
| --- | --- | --- |
| 개발 PC | Windows / PowerShell / VS Code | 팀 개발 및 Android 기기 연결 중심; Linux 명령과 구분 |
| 버전 관리 | Git / GitHub | feature 브랜치, PR, dev 통합; design 자료 별도 관리 |
| 컨테이너 | Docker Desktop / Docker Compose | 로컬 API·DB 및 테스트 DB 실행 |
| Python | 3.12 계열 | CI 3.12, Ruff py312, Dockerfile python:3.12.16-slim-trixie 및 digest 고정 |
| Backend | FastAPI / Uvicorn / Pydantic | REST API, 입력·응답 검증 |
| DB 접근 | SQLAlchemy >=2.0,<2.1 / PyMySQL >=1.1,<2.0 | ORM, 트랜잭션 및 DB 연결 |
| Migration | Alembic >=1.18,<1.19 | 이력 기반 DB 스키마 관리 |
| 인증 | JWT / pwdlib[argon2] / 서버 세션 및 Refresh Token | 인증·세션 관리 |
| MariaDB | CI 12.3.2, 기존 개인 개발 검증 12.3.2 | RDBMS. 일반 Compose 기본 tag는 latest, 실제 승인된 이미지 확인 |
| Node.js | >=22.13.0 <23 | package.json engines 기준; CI Node 22 |
| Frontend | React Native 0.86.2 / React 19.2.3 / Expo ~57.0.15 / TypeScript ~6.0.3 | Android 화면·앱 빌드, 타입 검사 |
| Frontend 통신 | Axios / TanStack Query / SecureStore | API, 조회 캐시, 기기 인증정보 보관 |
| 자동 검증 | pytest / Ruff 0.16.0 / Jest ~29.7.0 / TypeScript | 코드 품질·회귀·연동 계약 확인 |
| 배포 | AWS Lightsail / Caddy / GHCR / GitHub Actions | HTTPS 및 승인된 API 이미지 배포 |
| 모바일 배포 | Expo EAS exhibition 프로필 | 내부 배포 Android APK |

Frontend 버전 범위는 package.json 선언값이며 실제 설치 버전은 package-lock.json과 npm ci로 재현한다. Backend requirements는 일부 범위 지정이므로 전체 의존성 lock을 보장하지 않는다. 위 목록은 최신 공개 버전을 추천하는 것이 아니라 실제 저장소의 설정을 기록한 것이다.

근거: [Dockerfile](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/Dockerfile), [requirements.txt](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/requirements.txt), [requirements-dev.txt](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/requirements-dev.txt), [pyproject.toml](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/pyproject.toml), [package.json](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/package.json), [package-lock.json](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/package-lock.json), [CI workflow](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/.github/workflows/ci.yml).

## 2. 저장소 및 협업 환경

| 저장소 | 역할 |
| --- | --- |
| [feature](https://github.com/Trend-Leader-capstoneProject/feature) | Backend/Frontend, 테스트, Migration, 기술 문서, CI/CD |
| [design](https://github.com/Trend-Leader-capstoneProject/design) | ERD/IA/Figma/발표 자료 및 2학기 제출 산출물 |
| design/output | 2학기 제출용 정리 및 인덱스; 기존 design/docs/output은 설계 원본 |

feature의 주요 경로는 backend/, frontend/, database/, docs/, tools/, .github/workflows/ 및 Docker Compose 구성이다. 세부 역할은 코드와 [02 시스템 개략도](architecture/02_Architecture_Description.md)에 연결한다.

Git 협업: main(안정 기준), dev(개발 통합), 기능별 작업 Branch, PR/Review/CI, 사용자 통합 승인. 변경 전 최신 dev와 작업 상태를 확인하고, 기능 Branch에서 변경 및 검증한 뒤 PR로 통합한다. Commit 형식은 README의 [type/domain] 작업 내용 또는 [type] 작업 내용이며, 상세 기준은 팀 [Notion Git/협업 Workflow](https://www.notion.so/3d5251660b4a81feac64c6c453e8cec2)를 참조한다. 이 링크는 기존 README에 존재하는 협업 기준이며 이번 작업에서 Notion 본문·일정/이슈 관리 내역을 독립 조회하지 않았다. Jira 실제 활용 증거는 확인되지 않아 사용했다고 기재하지 않는다. 실제 GitHub PR/CI 예: [PR #153](https://github.com/Trend-Leader-capstoneProject/feature/pull/153), [dev CI 47744324297](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47744324297).

기존 작업 디렉터리에서 먼저 읽기 전용 상태를 확인한다.

~~~powershell
git status -sb
git log -1 --oneline
git remote -v
git fetch origin
~~~

다른 작업 Branch의 미커밋 변경은 임의로 폐기하지 않는다. 새 작업은 최신 기준과 통합 범위를 확인 후 시작한다. 공개 저장소에서 환경파일, 자격증명, 개인 로그, 운영 데이터는 추적하지 않는다.

## 3. 환경 분리

| 환경 | API / DB | 목적 및 보존 정책 |
| --- | --- | --- |
| 개인 로컬 개발 | Windows Uvicorn 또는 Docker Backend, MariaDB named volume | 기능 개발·실기기 확인. 동일 포트의 API 두 개를 동시에 실행하지 않음 |
| 기기 QA/테스트 DB | docker-compose.test.yml, 호스트 3307 -> 3306, tmpfs | 기존 QA 데이터 보존 필요 확인. 종료 시 소실 가능 |
| 전체 회귀 Check DB | docker-compose.check.yml, 127.0.0.1:3308 -> 3306, tmpfs | 빈 격리 DB 전제 전체 회귀; 3307과 분리 |
| GitHub CI | Ubuntu 24.04 Runner, 일회용 MariaDB 12.3.2 | 일반 회귀·독립 Linux/DB smoke. 운영 DB나 외부 공급 호출 금지 |
| 전시/운영 | Lightsail, Caddy HTTPS, Auth/Reader API, 서비스 MariaDB, 별도 공급 Runtime | 실제 시연. 배포·Migration·권한 변경·수집 실행은 별도 승인 |

개인 개발 PC의 확인된 예시는 일반 DB 127.0.0.1:3309, API 8000이다. 저장소 .env.compose.example의 DB_EXTERNAL_PORT 기본 예시는 3306이고 Compose는 이를 주입한다. 3309를 팀 공통 강제 포트로 간주하지 않는다. 일반 DB는 127.0.0.1 바인딩; 컨테이너 API→DB는 db:3306. test.yml은 호스트 바인딩 주소를 명시하지 않아 신뢰하는 격리 네트워크/방화벽을 확인해야 한다. check.yml은 loopback 제한이다.

논리 연결: Android Expo → PC LAN API → MariaDB (개발); Android APK → HTTPS Caddy → 역할별 FastAPI → MariaDB (전시). 개발 환경과 운영 환경은 Secret, 데이터베이스 및 변경 승인 경계가 다르다. Docker Compose의 로컬 구성 파일을 그대로 운영 설정으로 간주하지 않는다.

## 4. 환경 변수와 사전 준비

필요 도구 확인(Windows PowerShell):

~~~powershell
git --version
docker version
docker compose version
node --version
npm --version
python --version
~~~

| 설정 파일/변수 | 책임 |
| --- | --- |
| .env.compose | DB 이미지/포트 및 Compose 변수 치환 |
| backend/.env | API 런타임 DB 연결/JWT 등 |
| frontend/.env | 개발 API 포트/prefix 및 필요시 Base URL |
| .env.test.compose / backend/.env.test | 격리 테스트 DB 및 승인값 |
| MIGRATION_DB_* | Alembic 전용 독립 연결 설정 |
| EAS preview EXPO_PUBLIC_API_BASE_URL | 승인된 HTTPS API 주소, /api 포함 |

예시 파일은 기존 실제 파일이 없을 때만 복사한다. 실제 자격증명을 공유하거나 예시 비밀번호를 실제 운영 값으로 사용하지 않는다. EXPO_PUBLIC_*는 앱 번들에 포함되는 값이므로 API Key, DB/JWT Secret을 넣지 않는다. Docker Compose 실행 시 DATABASE_URL이 의도하지 않은 주소를 우선하지 않도록 확인한다. 기존 파일이 있다면 덮어쓰지 않는다.

~~~powershell
# 저장소 루트, 새 환경파일만 준비
if (-not (Test-Path .env.compose)) { Copy-Item .env.compose.example .env.compose }
if (-not (Test-Path backend/.env)) { Copy-Item backend/.env.example backend/.env }
if (-not (Test-Path frontend/.env)) { Copy-Item frontend/.env.example frontend/.env }
~~~

각 파일의 대상·포트·계정·비밀값은 담당자의 승인된 환경에 맞게 준비한다. 파일 복사만으로 권한 프로비저닝이 끝나는 것은 아니다. 전체 docker compose config 출력에는 치환 Secret이 들어갈 수 있어 공개 공유하지 않는다.

## 5. Backend 및 DB 개발 실행

### 5.1 신규 로컬 DB

기존 데이터 여부, 포트 충돌, 승인된 대상과 계정을 먼저 확인한다. 최초에는 DB만 실행한다. 루트 PowerShell:

~~~powershell
docker compose --env-file .env.compose config --quiet
docker compose --env-file .env.compose up -d db
docker compose --env-file .env.compose ps
~~~

DB health가 정상이어도 테이블/계정 준비 완료를 뜻하지 않는다. backend/sql_script/init.sql은 DB 초기 생성 역할이며 전체 테이블 DDL이 아니다. 실제 스키마는 Alembic으로 관리한다.

backend/에서 실제 Python 3.12를 확인한 뒤 신규 환경에만 가상환경을 만든다. 기존 승인된 venv가 있으면 재사용한다.

~~~powershell
# backend/에서 실행 (새 가상환경 예시)
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
~~~

### 5.2 Migration 및 Seed: 독립 설정 필수

현재 Alembic은 MigrationDbSettings(_env_file=None)를 사용한다. 과거 README·Windows 온보딩 가이드의 일반 DB_* 또는 backend/.env 기반 직접 upgrade 예시는 최신 계약과 다르다.

필수 MIGRATION_DB_HOST, MIGRATION_DB_PORT, MIGRATION_DB_NAME, MIGRATION_DB_USER, MIGRATION_DB_PASSWORD_FILE(보호된 UTF-8 비밀번호 파일의 절대경로). 선택 MIGRATION_DB_CONNECTION_TIMEOUT. 일반 Runtime DATABASE_URL과 별개이다. 계정/대상/스키마 상태를 확인하고 별도 승인된 로컬 DB에만 적용한다. 현재 코드상 최종 Migration 파일은 d3a9f27c6b41 (관련 기사 링크 테이블 추가, 이전 b7f2c81d9e04)이다. 이 값은 12/8 고정 코드 기준이며 미래의 고정 head나 실제 모든 DB의 현재 Revision이 아니다.

아래 명령은 **승인된 신규 개발 DB의 Migration 예시**이며 값은 실제 승인 환경으로 대체한다. backend/의 별도 PowerShell 세션과 이미 준비된 .venv를 전제한다. 운영에 적용하지 않는다.

~~~powershell
$env:MIGRATION_DB_HOST = '127.0.0.1'
$env:MIGRATION_DB_PORT = '<approved-local-port>'
$env:MIGRATION_DB_NAME = '<approved-local-db>'
$env:MIGRATION_DB_USER = '<approved-migration-user>'
$env:MIGRATION_DB_PASSWORD_FILE = '<protected-absolute-path>'
.\.venv\Scripts\python.exe -m alembic heads
.\.venv\Scripts\python.exe -m alembic current
# 신규 DB 또는 승인된 스키마 변경만, 목표 revision 검토 후
.\.venv\Scripts\python.exe -m alembic upgrade d3a9f27c6b41
~~~

위 예시의 placeholder를 실제 검토값으로 대체하지 않으면 실행할 수 없다. 실패 시 상태 조사 후 중단하고 stamp/downgrade/volume 삭제로 숨기지 않는다. 이후 별도 런타임 설정 및 승인된 Seed 관리 계정으로 대상 확인 후 backend/에서 `python -m scripts.seed_categories`를 실행한다. 6개 대분류와 세부 분류 Master를 생성/검증하는 단계이며 자동 실행되지 않는다. Demo Seed는 별도 승인된 로컬 환경에서만 선택적으로 수행하고 운영 데이터로 간주하지 않는다.

API 계정은 Compose 변수 선언만으로 생성되지 않는다. Migration 및 Seed 후 승인된 계정 생성/테이블별 GRANT 검증을 완료해야 한다. 현재 기존 Windows 가이드에도 범용 승인 SQL은 제공되지 않으므로 구체적인 권한 절차 없이 임의 생성하지 않는다. 권한 문제 해결 목적으로 전체 ALL PRIVILEGES를 부여하지 않는다.

근거: [Alembic env.py](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/alembic/env.py), [MigrationDbSettings](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/core/migration_db_config.py), [관련 기사 Migration](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/alembic/versions/d3a9f27c6b41_add_trend_related_articles.py), [Category Seed](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/scripts/seed_categories.py), [Category Master](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/db/seeds/category_master.py).

### 5.3 이미 준비된 로컬 환경 일상 실행

DB·Schema·API 계정이 이미 정상 구성된 경우, 루트에서 Docker Backend를 시작한다. 소스/의존성 변경이 있으면 검토 후 재빌드한다.

~~~powershell
docker compose --env-file .env.compose up -d
docker compose --env-file .env.compose ps
# 필요시 Backend 재빌드
docker compose --env-file .env.compose up --build -d backend
~~~

또는 DB만 Docker에서 실행하고 backend/의 승인된 가상환경에서 Host Uvicorn을 사용한다. 이미 Docker API가 같은 포트를 점유하고 있으면 API 실행 방식 하나만 선택한다.

~~~powershell
# backend/에서, DB·런타임 설정이 준비된 경우
.\.venv\Scripts\python.exe -m uvicorn app.main:app --host 0.0.0.0 --port 8000
~~~

0.0.0.0 바인딩은 실기기 LAN 접근에 필요한 경우에 한정하고 방화벽 범위를 확인한다. 상태 확인(기본 API 포트 예시):

~~~powershell
Invoke-RestMethod http://localhost:8000/api/health
Invoke-RestMethod http://localhost:8000/api/health/ready
Invoke-RestMethod http://localhost:8000/api/categories
~~~

Health는 프로세스, Readiness는 DB 연결을 확인한다. Swagger는 http://localhost:8000/docs, OpenAPI는 http://localhost:8000/openapi.json. Readiness 200 및 database=available을 확인하고 해당 상태만으로 전체 기능 정상이라고 판정하지 않는다. 기존 DB/프로필 Volume을 보존하는 일상 종료에는 `docker compose --env-file .env.compose down`을 사용한다. Volume 삭제 옵션은 일반 절차에 포함하지 않는다.

## 6. Frontend 및 Android 연결

frontend/에서 package-lock.json을 유지하고 npm ci로 설치한다.

~~~powershell
npm ci
npm run typecheck
npm run start:clear
~~~

설치된 Development Client를 사용하는 경우 `npm run start:dev-client`를 선택한다. Expo Go는 SDK 호환 여부 확인 후 사용한다. 실기기와 PC가 접근 가능한 LAN에 연결되어 있어야 하며 API 포트와 PC 방화벽을 확인한다. 기기 localhost는 개발 PC가 아니다.

개발 모드: Expo hostUri의 hostname과 EXPO_PUBLIC_API_PORT / EXPO_PUBLIC_API_PREFIX 우선. hostUri가 없으면 EXPO_PUBLIC_API_BASE_URL fallback. 배포 모드: EXPO_PUBLIC_API_BASE_URL 명시 필수. 환경값 변경 후 Metro 재시작 또는 APK 재빌드가 필요할 수 있다.

근거: [API Base URL 설정](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/src/app/config/apiConfig.ts), [Frontend 예시](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/.env.example), [npm scripts](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/package.json).

## 7. 자동 검증 및 CI

테스트 DB 실행은 기존 사용 여부와 승인된 격리 대상 확인 후 진행한다. 일반 개발 DB(예: 3309)·운영 DB·별도 Writer 시험 DB에는 전체 회귀를 실행하지 않는다. 전용 빈 Check DB가 필요한 경우 기존 승인 설정에 한해 루트에서:

~~~powershell
docker compose --env-file .env.test.compose -p trend-leader-check -f docker-compose.check.yml up -d db-check
~~~

TEST_DATABASE_URL, DATABASE_URL(계정 통합 fixture 포함), TEST_MIGRATION_ALLOWED_HOST/PORT/DATABASE/USER 및 DEMO_SEED_ALLOWED_HOST/PORT/DATABASE/CURRENT_USER를 독립 확인한다. 승인값을 URL로부터 자동 복사하지 않는다. 실제 Secret은 공유하지 않는다. 테스트 대상은 승인된 3307/3308 trend_leader_test이며 기존 데이터/동시 사용 여부를 확인하고 자동 초기화하지 않는다.

backend/에서 승인된 테스트 환경 활성화 후 CI와 동일 범위의 일반 회귀 명령:

~~~powershell
python -m ruff check .
python -m pytest -q --ignore=tests/responses_web_search --ignore=tests/responses_web_search_s1 --ignore=tests/l2_lock
~~~

S0/S1은 외부 I/O 금지 격리 환경에서 서로 다른 프로세스로 실행한다. CI의 PYTEST_DISABLE_PLUGIN_AUTOLOAD=1, PYTHONDONTWRITEBYTECODE=1 및 아래 범위/옵션을 따른다. 일반 회귀와 수치를 임의 합산하지 않는다.

~~~powershell
# backend/, 별도 격리 테스트 환경
$env:PYTEST_DISABLE_PLUGIN_AUTOLOAD = '1'
$env:PYTHONDONTWRITEBYTECODE = '1'
python -m pytest tests/responses_web_search --confcutdir=tests/responses_web_search --import-mode=importlib -p no:cacheprovider --tb=short -q
python -m pytest tests/responses_web_search_s1 --confcutdir=tests/responses_web_search_s1 --import-mode=importlib -p no:cacheprovider --tb=short -q
~~~

frontend/:

~~~powershell
npm run typecheck
npm test -- --runInBand
~~~

GitHub Actions: dev/main 대상 PR, dev push, 수동 실행. GitHub-hosted Ubuntu 24.04에서 Backend Ruff+pytest 및 격리 MariaDB/Linux R20 smoke, Frontend TypeScript+Jest, S0/S1 별도 프로세스 Job을 실행한다. R20 Linux/MariaDB smoke는 CI 전용 대상과 보호 조건을 검사하므로 일상 로컬 명령이나 운영 실행 절차로 복제하지 않는다. 테스트 실패 시 첫 실패 원인을 조사하고 보안 가드/테스트 완화로 통과시키지 않는다.

**현재 dev 실제 증거:** [CI 47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396), 동일 SHA completed/success, Backend / Ruff + pytest, Frontend / TypeScript + Jest, S0 / S1 isolated 모두 success. 원본 Job 로그의 3536 혼합 PASS/skip1 및 별도 smoke 3/3을 재확인했다. 이번 작업에서 테스트 재실행은 하지 않았으며 Test 문서에서 별도 정리한다.

## 8. 운영 및 모바일 배포 환경

AWS Lightsail Linux 서버에서 Caddy HTTPS 진입점과 동일 FastAPI backend의 Auth/Reader 역할별 컨테이너, MariaDB, 프로필 영속 저장소를 사용한다. 공급 Runtime은 별도 역할 및 최소권한으로 제어한다. [02 전체 시스템 개략도](architecture/02_Architecture_Description.md) 참조.

CI 성공 → 승인된 Release Workflow → GHCR 이미지 및 digest → 별도 승인·대상/권한 검증 → API 교체 및 배포 후 확인. 기존 API와 DB·프로필 저장소·복구 기준을 보호한다. CI 성공이 자동 운영 배포 승인이라는 의미가 아니며, 서버 실제 배포 실행이나 운영 Migration은 본 문서의 명령으로 수행하지 않는다.

기존 `Trend_Leader_CI_CD_Guide.md`는 11/23의 초기 CI-only 상태 문서이다. 최신 근거는 release 및 CD check Workflow와 CD 구현·실측 기록이다. 12/4 Auth/Reader cutover 완료 및 health/ready 확인, 익명 맞춤 조회 401. 12/5 CD-11 운영 준비 완료 이력. 12/6 사용자 APK 조회 확인은 전체 Android Acceptance와 구분한다. R20은 #153/#154 dev 통합되었다. [PR #156 고정 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md)의 사용자 실측(아직 dev 미통합) 기준, 12/8 R1-04 Runtime 17594a4 갱신 및 보호 검사 4/4 PASS, 12/9 14:05:35 R1-05 ordinal2 비게시 Probe 완료(보호 검사 3/3 PASS, raw176/selected0, EMPTY, Collector1/Writer0/DML0/GRANT0). 기존 Slot6·Journal 보존, ordinal2/예약4/IDLE/slot disabled/pending 없음. 신규 공급 미실행, 실행 후 실제 잔액 미확인. 마지막 확인 Timer disabled. 공급 관련 운영 명령은 본 가이드에 포함하지 않는다.

모바일은 frontend/eas.json의 exhibition 프로필(내부 배포, preview 환경, Android APK)을 사용한다. 기존 프로젝트·패키지 ID·서명·승인된 HTTPS 주소·빌드 대상 SHA를 확인 후 별도 승인된 EAS Build를 수행한다. 설정 파일 존재만으로 자동 배포나 최종 빌드 성공을 단정하지 않는다.

근거: [API Release Workflow](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/.github/workflows/exhibition-release.yml), [CD Check Workflow](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/.github/workflows/exhibition-cd-check.yml), [CD 구현·증거](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/tools/exhibition_cd/README.md), [EAS 설정](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/eas.json), [현재 작업 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/prompt/Trend_Leader_Current_Work.md).

## 9. 환경 검증 및 장애 대응

| 확인 단계 | 정상 기준 / 조치 |
| --- | --- |
| Git | 의도한 Branch 및 SHA, 미커밋 파일 보호 |
| Docker | DB health 및 API 포트 확인, 다른 DB에 영향 없는 대상 |
| DB | 대상 이름/계정/Revision/필요 GRANT 확인, Migration 및 Seed는 승인된 변경 |
| API | health/ready 200, database=available, Swagger/대표 조회 |
| Android | 올바른 API 주소, 로그인·관심사·목록 등 대표 흐름; 최종 APK 별도 |
| 테스트 | CI 세 Job 성공 및 격리 증거, 실제 운영/실기기와 별개 |

문제 발생 시 환경 파일 누락 → 실행 중인 프로세스/포트 → 실제 DB 대상/계정/Revision → 로그/오류 원인 순서로 확인한다. Frontend 의존성 문제에서 package-lock.json을 기본적으로 삭제하지 않는다. npm ci 및 Expo 호환성 확인 후 의존성 변경 자체가 필요할 때 별도 검토한다. 비밀번호·토큰·개인 데이터·전체 Compose 치환 설정은 공개하지 않는다.

## 10. 원본 문서 및 README 정합성

| 원본 | 활용 및 갱신 필요 사항 |
| --- | --- |
| [Windows 온보딩](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/onboarding/Trend_Leader_Windows_Developer_Onboarding_Guide_v1.0.md) | 단계별 설치·기기 연결 및 계정 준비 원본. 일부 Migration 예시와 Python Docker 기준은 최신 계약 우선 |
| [로컬/Lightsail 가이드](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/onboarding/Trend_Leader_Local_and_Lightsail_Environment_Guide.md) | 환경 분리 및 MIGRATION_DB_* 계약 원본. 예시 b7f2c81d9e04는 당시 revision; 최신 코드 d3a9f27c6b41과 구분 |
| [초기 CI 가이드](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/onboarding/Trend_Leader_CI_CD_Guide.md) | 11/23 CI 범위 역사적 기록. CD 미구축 설명을 현재 배포 상태로 인용하지 않음 |
| [feature README](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/README.md) | Python 배지/Node 조건, npm ci 및 Lockfile 보존, Migration 실행 안내, 실제 API와 구현/후속 기능, 현재 DB/아키텍처 및 산출물 링크 보완 권고 |
| design 루트 README | 초기 개발 소개 및 실행 절차가 중복되어 있음. design의 목적과 output 인덱스, feature 최신 가이드 링크 중심으로 정리 권고 |

루트 README 두 개는 이번 산출물에서 검토만 수행하고 수정하지 않는다. output/README.md에는 이 산출물 링크와 제출 우선순위를 최소 반영한다. README가 실제 계약과 다를 경우 위 고정 revision 및 최신 가이드의 해당 부분을 우선 확인하며, 운영 작업은 별도 승인 근거를 따른다.

이번 검증은 GitHub의 고정 SHA에서 실제 파일/설정·기존 CI 성공·운영/기기 증거 기록을 대조한 것이다. 신규 Windows PC 전체 설치, Docker 실제 기동, Migration/Seed, 앱 빌드, SSH 및 외부 API 호출, 운영 변경 또는 테스트 재실행은 하지 않았다. 현재 운영 상태를 실시간으로 재검증한 문서가 아니다. 팀 Notion/Jira 실제 활용 상세 및 제출 파일 형식 요구는 추가 확인 대상이다.
