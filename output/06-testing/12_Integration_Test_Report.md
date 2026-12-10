# Trend Leader — 12 통합 테스트 결과서

> v1.0 검토용 | 작성 2026-12-09 KST | feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> 최신 실행 2026-12-08 push CI #47988821396 (attempt 1). 13 시스템 테스트/운영 및 전체 APK는 별도.
> 연계: [11 단위 테스트 리포트](11_Unit_Test_Report.md), [09 API 연동 결과서](../04-frontend/09_API_연동_요청_응답_결과서_20261206.md).

## 1. 목적과 범위

API–Service–Repository–MariaDB, 인증·계정의 세션 및 저장 정합성, Frontend의 요청/응답 연결 계약, Collector–Writer 역할 분리와 저장/운영 전환 가드를 검증한다. TestClient의 실제 테스트 DB 연결, Mock Client 계약, 별도 실제 Linux/MariaDB smoke, 기존 실기기 관측을 구분한다. 실제 공급원 HTTP 및 최종 설치 앱까지 이어진 전체 E2E와 동일시하지 않는다.

## 2. 통합 검증 결과 요약

| 범위 | 정량 결과 | 판정/제한 |
| --- | --- | --- |
| Backend 일반 회귀(단위+통합 혼합) | 2979 passed, 1 skipped, 42 warnings | 동일 dev CI success; 통합-only 개수 미확정 |
| Frontend Jest(단위+Component/Client 계약) | 32 suites / 289 tests PASS | 실제 네트워크 E2E 아님 |
| R20 별도 격리 smoke | 3개 스크립트 실행 / 3개 성공 (100%) | 실제 Linux 및 일회용 MariaDB; 운영 아님 |
| R20 세부 로그 확인점 | 22개 named PASS checkpoint(4+12+6) | 3개 smoke 내부의 관측 지점. 별도 독립 pytest 케이스로 더하지 않음 |
| 실제 앱/API 기존 관측 | 09번 OBS-01~06 | 환경·시점별 요약, 전체 E2E 완료율 미확정 |

실제 CI 로그를 조회하여 상기 수치를 확인했다. 11번과 동일한 실행 결과이며 두 보고서 간 중복 합산 금지. 통합 테스트 전체 계획 케이스 분모 및 분리 실행 결과가 없어 API–DB 및 Front–Back 전체 통합 진행률을 임의 산정하지 않는다. 100%는 독립 R20 smoke 스크립트 3개의 실행 성공률에만 적용한다.

근거: [CI run 47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396), [Backend Job 원본 로그](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774103), [Frontend Job 원본 로그](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774514), [CI workflow](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/.github/workflows/ci.yml).

## 3. API–DB 및 Frontend 계약 대표 검증 매트릭스

아래 8개는 문서화 목적의 대표 영역(케이스 수 아님)이다. 파일/시험 내용을 확인하고 동일 CI Job 성공을 연결했다. 개별 node 통과 결과는 원본 요약으로 분리 확인하지 못했으며 특정 테스트가 skip되지 않았다는 단정은 하지 않는다.

| ID | 검증 영역 | 검증 내용 | 방식 | 소스 |
| --- | --- | --- | --- | --- |
| I01 | Auth/Account API–DB | 가입, 비밀번호 변경·세션 종료, Refresh replay/동시성, 사진 보호·교체, 닉네임 경쟁, 탈퇴 재검증 | 실제 테스트 DB + TestClient | [test_account_integration.py](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_account_integration.py) |
| I02 | 관심사 Service–DB | 집합 diff, 실패 원상복구, ER_CHECKREAD 재시도 및 최종 집합 | 실제 테스트 DB | [test_interest_service_integration.py](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/services/test_interest_service_integration.py) |
| I03 | 전체 목록 API–DB | 실제 DB 및 Cursor pagination | TestClient + 실제 테스트 DB | [test_trend_router_integration.py](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_trend_router_integration.py) |
| I04 | 맞춤 목록 API–DB | 관심사 범위, HIDDEN 제외, 중복, cursor 경계, batch 조회, 409 | TestClient + 실제 테스트 DB | [test_personalized_trend_router_integration.py](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_personalized_trend_router_integration.py) |
| I05 | 관련 기사 API–DB | 게시 가능 시간 경계 및 정렬·빈 fallback | TestClient + 실제 테스트 DB | [test_related_articles_api_integration.py](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_related_articles_api_integration.py) |
| I06 | 외부 공급 데이터–기존 목록 | 승인된 합성 행 및 API 렌더링, 변경·tamper HOLD, 만료 | TestClient + 실제 테스트 DB, 합성 upstream | [test_searchapi_trend_card_integration.py](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_searchapi_trend_card_integration.py) |
| I07 | 인증 Client/Provider 계약 | Access 전달, Refresh 공유·재시도, 늦은 401 및 저장 실패 | Jest Mock, 실제 HTTP/DB 아님 | [apiClientAuthPolicy.test.ts](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/auth/apiClientAuthPolicy.test.ts) |
| I08 | 관심사 수정 및 목록 갱신 | 수정 화면 계약, 실패 상태·복귀; 실제 갱신은 OBS-02 별도 | Jest Mock, 실제 HTTP 아님 | [InterestEditScreen.test.tsx](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/interest/InterestEditScreen.test.tsx) |

I01~I06 파일에는 pytest integration marker가 존재한다. I07~I08은 Mock 기반 Frontend 연결 계약이며 실제 Frontend–Backend HTTP 통합으로 승격하지 않는다. 실제 DB 검증은 [conftest.py](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/conftest.py)의 TEST_DATABASE_URL 및 대상 승인, 별도 Migration 연결, transaction/savepoint와 rollback fixture를 사용한다. 계정/동시성 등의 독립 연결·별도 fixture는 해당 파일의 계약을 따른다. 운영 DB를 사용하지 않는다.

**최종 동결 revision 대조(2026-12-10):** [이전 근거 revision → 최종 dev 비교](https://github.com/Trend-Leader-capstoneProject/feature/compare/d5d3fb0b6d936740f7ee767e5ee49205698f931c...17594a40c535fec197746f87bb604ab183e491bb)의 26개 변경 파일 중 기존 대표 시험 8개, fixture 및 standalone smoke 3개 경로 변경 없음. 동일 SHA CI 3개 Job 및 R20 smoke 3개 step 성공 재조회. I01/I07 계정·세션 연동은 [PR #105](https://github.com/Trend-Leader-capstoneProject/feature/pull/105), [PR #113](https://github.com/Trend-Leader-capstoneProject/feature/pull/113)의 공동 통합 기여와 연결한다. 개별 node 결과 미확보 유지.

## 4. R20 격리 실환경 Smoke Test 세부 결과

일반 pytest와 별개로 GitHub-hosted Ubuntu 24.04에서 각각 실제 실행한 standalone script이다. 원본 log의 성공 marker를 직접 확인했으며 각 Job step success도 일치한다.

| ID | 시험 | 결과 | 환경/한계 |
| --- | --- | --- | --- |
| S01 | [Linux role/IPC](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/trend_collection/r20_linux_ipc_smoke.py) | PASS | R20_LINUX_PROBE_PASS,R20_LINUX_ROLE_DENIAL_PASS,R20_LINUX_TIMEOUT_PASS,R20_LINUX_OVERFLOW_PASS |
| S02 | [MariaDB 권한/세션/Transaction](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/trend_collection/r20_mariadb_grants_smoke.py) | PASS | R20_MARIADB_MINIMAL_GRANTS_PASS,R20_MARIADB_SESSION_PASS,R20_MARIADB_CATEGORY_LOCK_PASS,R20_MARIADB_GRANT_DRIFT_PASS,R20_MARIADB_PUBLIC_INHERITANCE_PASS,R20_MARIADB_ROLE_PUBLIC_PASS,R20_TX_COMMIT_DUPLICATE_PASS,R20_TX_ROLLBACK_PASS,R20_TX_EXPIRY_PASS,R20_TX_UNKNOWN_PASS,R20_TX_FINALIZATION_PASS,R20_TX_PARTIAL_PASS |
| S03 | [A04 전환 및 이전 상태 보존](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/trend_collection/r20_transition_mariadb_smoke.py) | PASS | R20_A04_NOT_REVOKED_PASS,R20_A04_PENDING_PASS,R20_A04_STARTED_PASS,R20_A04_UNKNOWN_PASS,R20_A04_SLOT6_PASS,R20_A04_SWITCH_PASS |

### S01. Linux role/IPC (4개 확인점)

| 로그 marker | 검증 의미 |
| --- | --- |
| R20_LINUX_PROBE_PASS | 두 실제 분리 role, 합성 provider, DB 호출 없음 |
| R20_LINUX_ROLE_DENIAL_PASS | UID/group/PID 및 변경된 승인 차단 |
| R20_LINUX_TIMEOUT_PASS | timeout child kill/reap 및 pending 보존 |
| R20_LINUX_OVERFLOW_PASS | 출력 상한 초과 차단, pending 보존 |

최종 marker R20_LINUX_IPC_SMOKE_PASS. 실제 Linux 권한 경계의 검증이며 Lightsail 호스트의 실측 또는 실제 외부 요청이 아니다.

### S02. MariaDB 권한 및 Transaction (12개 확인점)

| 로그 marker | 검증 의미 |
| --- | --- |
| R20_MARIADB_MINIMAL_GRANTS_PASS | 4 SELECT/3 INSERT probe 및 권한 거부 |
| R20_MARIADB_SESSION_PASS | 연결 신원, engine, 무결성 조건 |
| R20_MARIADB_CATEGORY_LOCK_PASS | 부모·자식 카테고리 변경이 rollback까지 차단 |
| R20_MARIADB_GRANT_DRIFT_PASS | 누락/추가/과도/컬럼/기사 권한 drift 차단 |
| R20_MARIADB_PUBLIC_INHERITANCE_PASS | PUBLIC 상속 권한 원인 확인 |
| R20_MARIADB_ROLE_PUBLIC_PASS | inactive/active role 및 PUBLIC |
| R20_TX_COMMIT_DUPLICATE_PASS | INSERT 및 중복/숨김/만료/충돌 처리 |
| R20_TX_ROLLBACK_PASS | 실제 FK 1452 실패 후 rollback, replay 차단 |
| R20_TX_EXPIRY_PASS | commit 전 만료 DML rollback |
| R20_TX_UNKNOWN_PASS | 실제 commit 이후 응답 유실, 재실행 차단 |
| R20_TX_FINALIZATION_PASS | 실제 commit 후 STARTED 상태의 재시작 차단 |
| R20_TX_PARTIAL_PASS | 첫 commit, 다음 rollback, 세 번째 미실행 |

최종 marker R20_MARIADB_TRANSACTION_SMOKE_PASS 및 R20_MARIADB_GRANTS_SMOKE_PASS(시험 전용 identity 제거). 실제 격리 MariaDB에서 실행되었으며 실제 운영 GRANT, 실제 provider 데이터/DB/Journal 상태를 검증한 것은 아니다.

### S03. A04 이전 공급 종료 및 전환 보호 (6개 확인점)

| 로그 marker | 검증 의미 |
| --- | --- |
| R20_A04_NOT_REVOKED_PASS | 이전 승인 미철회 차단 및 GRANT 보존 |
| R20_A04_PENDING_PASS | pending 상태 차단 및 GRANT 보존 |
| R20_A04_STARTED_PASS | STARTED 차단 및 GRANT 보존 |
| R20_A04_UNKNOWN_PASS | 미확정 상태 차단 및 GRANT 보존 |
| R20_A04_SLOT6_PASS | 기존 Slot6 보호 및 차단 |
| R20_A04_SWITCH_PASS | 격리 신규 GRANT 전환 및 종료 기록 보존 |

최종 marker R20_A04_TRANSITION_MARIADB_SMOKE_PASS(시험 전용 계정 제거). 실제 운영 전환 승인이나 실제 운영 계정 변경의 근거가 아니다.

## 5. 실제 Frontend–Backend 연결의 기존 관측

[09 API 연동 요청·응답 결과서](../04-frontend/09_API_연동_요청_응답_결과서_20261206.md)의 증거를 재사용한다. 원본 HTTP 전문은 미확보이며 아래는 기존 기록의 요약이다.

| 기존 시점 | 실제 관측 | 범위 |
| --- | --- | --- |
| 10/05 | 전체 목록 20→5 pagination, HIDDEN 미노출 | 로컬 Demo/Android Acceptance |
| 10/15 | PUT 관심사 200 → GET personalized 200 및 자동 갱신 | Android H4B |
| 11/14 | Expo Go 계정/인증/관심사 주요 동작 | 사용자 보고; 전체 API 전문 아님 |
| 11/26 | 로컬 목록/관련 기사 필드, readiness 200 | 당시 로컬 |
| 12/03 | WSL GET /api/trends?limit=50 200, 37 items | 당시 조회; 공급 목표 미달 및 DB 직접 readback 미확보 |
| 12/04 | Lightsail Auth/Reader ready, 비인증 맞춤 401 | 실제 배포 후 확인 이력 |
| 12/06 | 저장/노출 3건, APK 동일 조회 보고 | 기존 운영 read-only 관측; 전체 APK Acceptance 아님 |

마지막 행은 [Current Work](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/prompt/Trend_Leader_Current_Work.md)의 DEMO-DATA-01-A/C 사용자 보고이다. 마지막 확인 배포 revision 0ee1cefa와 dev 17594a4를 구분한다. 서로 다른 실행의 결과를 합쳐 최신 전체 E2E 성공으로 판정하지 않는다.

### 5.1 평가용 콘텐츠 연동 관측 (12/10)

[최종 동결 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): 12/9 수동 9건/27 INSERT 반입 완료 및 12/10 전체 API 12건·설치 APK 맞춤 목록 사용자 확인, 별도 read-only preflight categories44/trends12/sources12/maps12, db_writes0. 신규12건/36 INSERT 승인 후 Godot 4.8 RC 3 공개/Python 3.15.3 공개 카드 표시 확인. 최종 COMMITTED JSON·신규 ID·전체 API readback 미확보로 24건은 예상치이다. 수동 반입은 신규 자동 공급 성공과 구분한다. FINAL-DATA-06 격리 SQLite 및 대역 시험 26/26 PASS는 별도 과거 보고이며 동일 CI 집계 및 실제 MariaDB smoke에 추가하지 않는다. 제품/APK/서버/기존 데이터 동결 유지, 추가 공급·재배포·재반입 금지.

## 6. 결함 및 회귀 증거

- 기존 관심사 수정 MariaDB 동시성 이슈의 실제 재현·재시도 전략: [ER_CHECKREAD 분석](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/docs/issues/Trend_Leader_%EA%B4%80%EC%8B%AC%EC%82%AC_%EC%88%98%EC%A0%95_MariaDB_%EB%8F%99%EC%8B%9C%EC%84%B1_%EC%9D%B4%EC%8A%88_%EB%B6%84%EC%84%9D_%EB%B3%B4%EA%B3%A0%EC%84%9C_v1.0.md); I02와 연결.
- R20 중간 CI에서 교차 공급원 SELECT 추가 후 기존 Mock 반환값 불일치로 2 FAIL 발생, 기존 테스트 의미를 유지하고 Mock 기대 수정 후 당시 2712 PASS. 최신 dev 2979 PASS 및 실제 격리 smoke 재확인. 중간 실패 수를 현재 실패 수로 합산하지 않는다.
- PUBLIC 상속 GRANT의 진단 순서 문제는 격리 MariaDB 재현 후 검사 순서만 보완했고 권한 허용 범위를 완화하지 않았다. R20 MariaDB smoke의 해당 marker로 회귀 근거 확보.
- 경고 42 및 skip 1은 11번과 동일 실행에서 나온 값. 개별 원인 전수 검토 및 marker별 수치 분리는 미완료.

## 7. 남은 통합/시스템 검증 및 최종 판정

R20 코드 PR #153/#154 dev 통합 및 격리 검증 성공을 확인했다. [PR #156 고정 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md)의 사용자 실측(아직 dev 미통합) 기준, 12/8 R1-04 Runtime 17594a4 갱신 및 보호 검사 4/4 PASS, 12/9 14:05:35 R1-05 ordinal2 비게시 Probe 완료(보호 검사 3/3 PASS, raw176/selected0, EMPTY, Collector1/Writer0/DML0/GRANT0). 기존 Slot6·Journal 보존, ordinal2/예약4/IDLE/slot disabled/pending 없음. 신규 공급 미실행, 실행 후 실제 잔액 미확인. R17 #150 Draft 및 Timer disabled 유지. 운영 실행은 본 결과서 작성으로 승인되지 않는다.

13번 시스템 테스트에서 운영 전환 및 비게시 Probe 실측을 보존한다. 남은 범위: 별도 승인된 실제 공급원 요청·독립 적격 검증·DB 저장 및 API readback, 최종 APK 동일 데이터 조회와 전체 사용자 시나리오, 실패/보류의 실제 증거. 공급 성공률/최종 시스템 완료율은 실제 증거 없이 산정하지 않는다.

최종 제출 시 별도 승인된 격리 환경의 marker/fixture 기반 분류 및 JUnit 결과 확보를 고려하여 단위와 통합의 독립 실행 수를 확인한다. 그 전까지는 일반 회귀 혼합 수치와 smoke 3/3, 실제 관측의 범위만 보고한다.

**결론:** API–DB 및 Frontend 계약 테스트, R20 실제 격리 Linux/MariaDB smoke 3/3 성공 및 기존 실기기/서버 관측 증거를 확보했다. 최신 전체 운영 E2E 및 통합-only 정확한 케이스 수가 남아 있는 검토용 결과서이다. 신규 테스트 실행·공급 호출·DB 변경·배포·권한 변경 없음.
