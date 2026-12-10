# Trend Leader — 15 CI/CD 구성 문서

> v1.0 검토용 | 2026-12-08 KST | feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> 운영 API 제품은 Release #2의 `0ee1cefae6b775a8181885296de5dca60d0f6b8e`, 공급 Runtime 및 CD helper는 별도 revision이다.
> [16 배포 가이드](16_Deployment_Guide_20261208.md) · [01 환경 가이드](../01-development-environment/01_Development_Environment_Guide_20261208.md) · [02 시스템 개략도](../01-development-environment/architecture/02_Architecture_Description.md)

## 1. 적용 목표와 범위

PR/코드 통합마다 회귀를 자동 검증(CI)하고, 승인된 정확한 소스의 Backend 이미지를 빌드·검증·발행(Continuous Delivery)한다. Lightsail의 실제 API 교체는 운영자 승인과 보호된 서버 helper를 사용하는 B-1 반자동 CD이다. dev push마다 자동 운영 배포하는 Continuous Deployment가 아니다. B-2 직접 원격 실행은 현재 구현 완료 범위가 아니며, 이를 위해 방화벽·권한을 완화하지 않는다. API 배포, Android 빌드, 공급 실행은 독립 승인이다.

~~~mermaid
flowchart TD
  P["기능 Branch / PR"] --> C["CI: Backend / Frontend / S0·S1"]
  P --> D["CD helper 변경 시 격리 unittest"]
  C --> M["사용자 승인 / dev merge"]
  D --> M
  M --> Q["동일 SHA push CI"]
  Q --> A["별도 승인 및 보호 ref / Environment"]
  A --> B["Docker build / pip check / compileall"]
  B --> G["GHCR immutable manifest digest"]
  G --> O["운영자 / 보호 helper / 별도 배포 승인"]
  O --> S["Lightsail staging / cutover / verify"]
  M -.-> E["별도 승인 EAS exhibition APK"]
  S -.-> E
~~~

## 2. 실제 Workflow 인벤토리

| Workflow 원본 | 이벤트 | Job | 권한/제한 |
| --- | --- | --- | --- |
| [CI](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/.github/workflows/ci.yml) | PR dev/main opened/synchronize/reopened/ready_for_review, push dev, workflow_dispatch | backend, frontend, s0-s1 (3) | contents:read, 동일 group 이전 실행 취소 |
| [Exhibition CD checks](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/.github/workflows/exhibition-cd-check.yml) | PR dev/main 동일 types, tools/exhibition_cd/** 또는 해당 workflow 변경, workflow_dispatch | cd-unit-tests (1) | contents:read, 5분 timeout, 이전 동일 group 취소 |
| [Exhibition API release](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/.github/workflows/exhibition-release.yml) | workflow_dispatch, revision 및 ci_run_id 필수 | verify-source, publish (2) | 보호 dev 정확 SHA, Environment, publish만 packages:write, release group 취소 안 함 |

실제 YAML은 feature 저장소에 유지하며 복제한 별도 실행 workflow를 만들지 않는다. EAS는 별도 수동 빌드 설정으로 위 Actions Job에 포함되지 않는다. CD checks는 경로 필터 때문에 모든 PR의 필수 체크로 간주하지 않는다.

**최종 동결 재대조 (2026-12-10):** 최신 dev에서 위 3개 YAML 및 frontend/eas.json 직접 확인. CI 3개 Job, CD check 1개 Job, Release 2개 Job 구성 유지. EAS exhibition APK는 GitHub Actions의 자동 운영 배포가 아니다.

## 3. CI 상세 구성

| Job | 실행 환경 | 단계/명령 | 제한 |
| --- | --- | --- | --- |
| Backend / Ruff + pytest | GitHub-hosted Ubuntu 24.04, Python 3.12, 임시 MariaDB 12.3.2 | pip install -r requirements-dev.txt; python -m ruff check .; python -m pytest -q --ignore=tests/responses_web_search --ignore=tests/responses_web_search_s1 --ignore=tests/l2_lock | 15분; 승인된 테스트 DB만; pip cache |
| R20 smoke (Backend Job 내부) | 동일 runner, 일회용 Linux role 및 MariaDB service | Linux IPC, MariaDB GRANT/Transaction, A04 transition의 standalone script | 각 3분, github-hosted 및 --isolated-ci 검사, 임시 계정 정리 |
| Frontend / TypeScript + Jest | Ubuntu 24.04, Node 22, npm lockfile cache | npm ci; npm run typecheck; npm test -- --runInBand | 10분; 테스트용 API 주소, 실제 APK 빌드 아님 |
| S0 / S1 isolated | Ubuntu 24.04, Python 3.12, pytest만 설치 | 서로 다른 프로세스, confcutdir/importlib/no cache, plugin autoload 차단 | 10분; 일반 회귀와 중복 제외 |
| Exhibition CD / isolated unittest | Ubuntu 24.04, Python 3.12 | python -B -m unittest discover -v (tools/exhibition_cd) | 5분; Docker/운영 실측을 뜻하지 않음 |

Checkout/setup-python/setup-node는 해당 YAML의 v7 참조. 테스트 계정과 임시 DB 및 테스트용 JWT 설정은 실제 운영 credential과 분리한다. 테스트용 설정값 원문은 이 문서에 복제하지 않는다. l2_lock은 일반 CI 집계 제외. R20 smoke는 일반 pytest의 테스트 케이스 수와 단위가 다르다.

## 4. 실제 CI 실행 증거

[최신 dev push CI #47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) — 2026-12-08 13:44:10 KST 시작, attempt1, SHA 일치, completed/success. 세 Job 및 세 R20 smoke step success. 원본 Job 로그 직접 확인:

| 실행 항목 | 통과 | 실패 | Skip | 근거 |
| --- | ---: | ---: | ---: | --- |
| Backend 일반 pytest | 2979 | 0 | 1 | [Backend Job](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774103), 42 warnings, 17.94s |
| Frontend Jest | 289 | 0 | 0 | [Frontend Job](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774514), 32/32 suites |
| S0 | 116 | 0 | 0 | [격리 Job](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774526), 0.11s |
| S1 | 152 | 0 | 0 | 동일 Job 별도 프로세스, 1.61s |
| 자동 테스트 혼합 합계 | 3536 | 0 | 1 | 위 4개 묶음, 단위+통합 포함 |
| R20 standalone smoke | 3개 스크립트 성공 | 0 | 0 | Linux IPC / MariaDB GRANT·Transaction / A04; 위 합계 제외 |

로그 요약: All checks passed! / 2979 passed, 1 skipped, 42 warnings in 17.94s / Test Suites: 32 passed, 32 total / Tests: 289 passed, 289 total / 116 passed in 0.11s / 152 passed in 1.61s / R20_LINUX_IPC_SMOKE_PASS / R20_MARIADB_GRANTS_SMOKE_PASS / R20_A04_TRANSITION_MARIADB_SMOKE_PASS.

[11 단위](../06-testing/11_Unit_Test_Report.md)·[12 통합](../06-testing/12_Integration_Test_Report.md)은 최신 SHA의 동일 3536 PASS 기록으로 갱신했다. 이전 3512 PASS 대비 +24 PASS이며 두 실행을 합산하지 않는다. Skip/경고 원인 전수 분석 및 단위/통합별 독립 케이스 수는 미확정.

## 5. Release pipeline

### 5.1 소스·CI 승인 확인

verify-source: 지정 repository, refs/heads/dev, github.ref_protected=true, revision 40자리 SHA=GITHUB_SHA, CI run ID 형식 및 정확한 checkout SHA 확인. GitHub API로 CI run/jobs를 읽고 release_evidence.py로 동일 SHA push CI의 성공 및 필수 Job 증거 검증. 정확한 release SHA에서 CD unittest 실행.

### 5.2 발행 승인 및 빌드

publish는 verify-source 성공 필요. Environment exhibition-release 및 EXHIBITION_RELEASE_ENABLED=true 조건. 관리자 설정에서 reviewer/dev 제한 필요. 현재 main의 release workflow 등록(6ddecf3, PR #145) 및 dev/main protected 상태는 API로 확인. 세부 branch protection 및 Environment 설정은 CD-04 당시 사용자 캡처 근거이며 이번에 관리자 API 전수 검증하지 않았다. 당시 sole reviewer/self-review 허용이므로 독립된 2인 승인이라고 주장하지 않는다. 실제 변수 현재 상태는 미확인.

정확한 Git SHA의 backend만 git archive, Docker linux/amd64 빌드, OCI source/revision label 부여. 네트워크 없는 컨테이너에서 pip check, compileall 실행. 로컬 image inspect, Environment 대기 뒤 CI 재검증. 임시 Docker 인증 context 및 GitHub token으로 GHCR push, 종료 시 인증 정리. 발행 tag는 SHA/run/attempt 기반이고, 최종 식별자는 immutable manifest digest. manifest/config digest를 분리한 release-v1 JSON을 Actions summary에 기록한다. 이는 signed attestation 또는 자동 배포 승인으로 해석하지 않는다.

### 5.3 실제 성공 기록

| 항목 | 실제 근거 |
| --- | --- |
| 제품 소스 | 0ee1cefae6b775a8181885296de5dca60d0f6b8e (#142 merge) |
| 제품 push CI | [47063276782 success](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47063276782) (Current Work 기록) |
| Release #2 | [47068667961 success](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47068667961), 12/3 17:40:35 KST 시작, workflow_dispatch, 정확한 제품 SHA |
| verify-source | [Job](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47068667961/job/144122230249) success; 실제 원본 로그 Ran 111 tests / OK |
| publish | [Job](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47068667961/job/144122400092) success; build 및 immutable evidence step success |
| GHCR manifest | sha256:24ddb0dc25bb8680df993ae06dd70e7c820485946b9aeec5d078e6b80825aeb7 |
| published config digest | sha256:6ba5a000027b57e1789e8dfd79c2d5c00516a4ae14154231117d3d1db9edec24 |
| 배포 승인 | release-v1 deployment_authorized=false; 별도 운영자 승인 필요 |

Release #2는 Actions 이미지 발행 기록의 명칭이며 GitHub Releases 객체와 다르다(조회한 repository releases 목록은 비어 있음). 현재 R20/R1의 dev 통합을 새 API Release 발행으로 해석하지 않는다. 운영 적용 이력은 16번 참조.

## 6. 배포 제어와 장애 대응

CD helper의 protected records, preflight/gate, deployment_guard, staging_contract, cutover, journal_store, docker_engine, operator_service, preservation 및 release_evidence가 구성 요소이다. 검증 원본: [CD 승인 계약 및 개발 증거](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/tools/exhibition_cd/README.md). check/verify는 읽기 전용, apply/rollback은 별도 승인 및 exact immutable identity. 서버 lock, 비밀 없는 SQLite 배포 Journal, retained container, 불명확한 상태 HOLD. DB/공급 Journal과 별개이며 기존 데이터/상태 복제나 초기화 금지. 실제 rollback 실행 성공은 미검증.

## 7. 최신 통합 및 한계

PR #153 R20, #154 운영 증거 및 R1 개정 코드 통합(merge SHA 17594a4), 최신 dev CI success 확인. [PR #156 고정 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md)의 사용자 실측(아직 dev 미통합) 기준, 12/8 R1-04 Runtime 17594a4 갱신 및 보호 검사 4/4 PASS, 12/9 14:05:35 R1-05 ordinal2 비게시 Probe 완료(보호 검사 3/3 PASS, raw176/selected0, EMPTY, Collector1/Writer0/DML0/GRANT0). 기존 Slot6·Journal 보존, ordinal2/예약4/IDLE/slot disabled/pending 없음. 신규 공급 미실행, 실행 후 실제 잔액 미확인. 최초 R20 Probe는 12/8 적격 후보0으로 HOLD; 성공한 CI와 외부 공급 적격률은 다른 지표이다. #150 Draft 및 #155 README PR은 별도 유지.

근거: [현재 작업 인수인계 (고정 revision)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md); [기존 CI-only 가이드(역사적)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/onboarding/Trend_Leader_CI_CD_Guide.md); [EAS 프로필](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/frontend/eas.json); [발행 증거 검증](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/tools/exhibition_cd/release_evidence.py); [운영자 서비스](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/tools/exhibition_cd/operator_service.py). 최신 API/CD 원본을 우선하며 이전 CI-only 설명을 현행 CD 미구현으로 해석하지 않는다.

이번 산출물 작성은 코드/Workflow/Job 원본과 기존 사용자 운영 보고를 대조한 문서 작업이다. 새 CI dispatch, GHCR push/pull, 실제 서버 접속, 배포/DB/권한/공급 변경 또는 PR merge를 수행하지 않았다. 세부 설정, 실제 전체 APK E2E 및 신규 공급 검증은 별도.

### 7.1 최종 개발 동결 (2026-12-10)

[최종 동결 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합) 기준 제품/APK/서버/기존 데이터 유지 및 Timer 비활성. 평가 전 추가 공급·재배포·재반입 금지. 기존 API Release #2 및 공급 Runtime revision 분리 유지. 보강 전 DB 12건 및 API 12건 사용자 관측, 신규 Godot/Python 카드 2건 표시 확인. 24건은 전체 readback 미확보로 예상치이며 수동 반입을 자동 공급 성과나 새 배포 증거로 계산하지 않는다. 최신 CI 성공은 기존 자동 검증 증거이며 신규 실행 또는 최종 E2E 통과로 확대하지 않는다.

CI #47988821396 3개 Job 및 Backend 내부 R20 smoke 3개 step success, 제품 push CI #47063276782 및 Release #47068667961(verify-source/publish, build/immutable evidence) success, exact SHA 일치 재조회. 신규 CI dispatch·발행·배포 없음. 최신 dev17594a4, 열린 PR #150/#155/#156 유지.
