# Trend Leader — 통합 Test Report (11~13)

> 2026학년도 2학기 캡스톤 | v0.3 제출 준비용 | 2026-12-10 KST
>
> 자동 검증 기준: feature/dev `17594a40c535fec197746f87bb604ab183e491bb` · [CI #47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) (2026-12-08, attempt 1).
> 운영 기록 기준: 2026-12-09 사용자 실측 인수인계 [PR #156](https://github.com/Trend-Leader-capstoneProject/feature/pull/156), 고정 revision `310fb14558ef6e2e168f46b0203c33fdb9068717` (dev 미통합).
> 원본 문서 기준: design `5d06a10f2d43cdc8efba9fa5ac3677bf4311179e`. 11~13번을 통합하는 제출용 편집본이며 17번째 요구 산출물이 아니다. 최종 APK Acceptance와 신규 공급 검증은 미완료이다.

## 1. 검증 목적 및 결과 요약

Trend Leader의 인증·계정·관심사·목록 조회 등 사용자 기능과 데이터 공급·저장·배포 경계를 검증한다. 단위 테스트, 통합 테스트, 시스템 테스트의 증거 수준을 구분하고 같은 CI 실행을 한 번만 집계한다. 보고서는 기존 실행 증거를 통합한 것으로 신규 시험 실행 또는 운영 승인 문서가 아니다.

| 검증 영역 | 확인된 결과 | 한계 |
| --- | --- | --- |
| 자동 회귀·격리 테스트 | 3,536 PASS / 0 FAIL / 1 SKIP | 단위·통합 혼합; 요구사항 커버리지 아님 |
| 정적 검사 | Ruff / TypeScript 성공 | 제품의 모든 동작 보증 아님 |
| R20 별도 실환경 격리 smoke | 3개 중 3개 성공; 내부 확인점 22개 | CI Linux·임시 MariaDB, 운영과 구분 |
| 시스템 테스트 | 15개 대표 시나리오의 증거 분류 확보 | 최신 전체 E2E 완료율 미확정 |
| R20 운영 | 전환·Runtime 갱신 및 비게시 Probe 2회 관측 | 신규 적격 후보 0, 실제 신규 공급 E2E 미실행 |
| Android | 설치 APK 맞춤 목록 표시 사용자 확인 완료 및 과거 실기기 증거 | 전체 사용자 시나리오 전수 Acceptance 미확인 |

**종합 판정:** 개발 통합 revision의 자동 회귀와 격리된 운영 안전성 시험은 성공했다. 실제 운영 전환 및 비게시 진단의 실측은 확보했으나, 공급 적격성과 전체 시연 데이터 목표 및 최종 APK 시스템 검증은 별도 미완료이다. 미실행을 PASS로 계산하지 않는다.

## 2. 시험 환경과 공통 집계

### 2.1 환경 및 revision

| 구분 | 기준 |
| --- | --- |
| CI 실행 환경 | GitHub-hosted Ubuntu 24.04, Python 3.12(로그 3.12.16), Node 22 |
| Backend | Ruff, pytest, MariaDB 12.3.2 임시 서비스 |
| Frontend | npm ci, TypeScript typecheck, Jest/RN Testing Library |
| 격리 시험 | S0/S1 별도 Python 프로세스, plugin autoload 차단; R20 standalone smoke 별도 |
| 운영 API 제품 | 마지막 확인 Release #2 `0ee1cefa`; dev와 구분 |
| 공급 Runtime | 12/8 R1-04 실제 갱신 `17594a4` |
| 최종 Android APK | version/build/대상 기기 및 연결 revision의 최종 증거 미확보 |

최신 [CI workflow](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/.github/workflows/ci.yml)와 [01 개발 환경 가이드](../01-development-environment/01_Development_Environment_Guide_20261208.md), [16 배포 가이드](../08-ci-cd/16_Deployment_Guide_20261208.md)를 참조한다. CI 환경과 운영 DB를 분리한다.

### 2.2 동일 실행 결과 (공통 단일 집계)

| 실행 묶음 | 통과 | 실패 | Skip | 경고 | 테스트 실행 시간 |
| --- | ---: | ---: | ---: | --- | --- |
| [Backend 일반 pytest](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774103) | 2979 | 0 | 1 | 42 | 17.94s |
| [Frontend Jest](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774514) | 289 | 0 | 0 | 별도 집계 없음 | 14.206s |
| [S0 독립 pytest](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774526) | 116 | 0 | 0 | 별도 집계 없음 | 0.11s |
| [S1 독립 pytest](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774526) | 152 | 0 | 0 | 별도 집계 없음 | 1.61s |
| 전체 실행 케이스 합계(혼합) | 3536 | 0 | 1 | 합산하지 않음 | 합산하지 않음 |

원본 Job 3개 및 R20 smoke 단계가 success임을 재조회했다. Frontend 32/32 suites, snapshots 0. Ruff 및 TypeScript 성공. 일반 pytest는 S0/S1 및 l2_lock을 제외하고 실행하며 S0/S1은 별도 프로세스에서 실행했다. l2_lock은 위 집계에 포함하지 않았다. 3,536/(3,536+0)=100%는 실제 비-skip 실행 결과 중 통과 비중이고, 3,536/3,537 ≈ 99.97%는 skip 포함 관측 결과 대비 통과 비중이다. 단위-only/통합-only 총수와 요구사항 커버리지·최종 시스템 통과율은 산정하지 않는다. 이전 CI의 3,512 PASS, 개발 중 누적 시험 및 별도 smoke 확인점은 위 합계에 더하지 않는다.

```text
All checks passed!
2979 passed, 1 skipped, 42 warnings in 17.94s
Test Suites: 32 passed, 32 total
Tests:       289 passed, 289 total
Snapshots:   0 total
Time:        14.206 s
116 passed in 0.11s
152 passed in 1.61s
```

Skip의 개별 node ID/이유 및 42개 경고 전수 원인은 미확정이다. 기존 로그에는 SQLAlchemy datetime adapter DeprecationWarning 및 Demo Seed transaction deassociated SAWarning이 포함된다. 경고를 무시하거나 실제 서비스 무결성 검증으로 해석하지 않는다.

## 3. 단위 테스트 (산출물 11)

### 3.1 목적과 대표 시험 범위

독립 함수·정책·Service 규칙 및 의존성 대체 HTTP 계약, Frontend Hook/Component와 API Client의 상태·오류 계약을 확인한다. 다음 11개 행은 대표 영역이며 독립 테스트 케이스 수가 아니다. 원본 문서에 기록된 소스 근거를 유지하며 코드 링크의 revision과 실행 CI의 revision을 구분한다. 전체 Job 성공은 확보했지만 개별 node의 통과 여부·분리 개수는 단정하지 않는다.

| 영역 | 대표 검증 | 실제 테스트 근거 | 방식 |
| --- | --- | --- | --- |
| 인증 | 로그인 거부, 가입 중복, 저장 실패 rollback, 선택 이메일 | [AuthService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/services/test_auth_service.py) | Mock Repository/Session |
| 관심사 | 최초 저장, 비활성·하위 카테고리 거부, 집합 수정, rollback | [InterestService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/services/test_interest_service.py) | Mock Repository/Session |
| HTTP 계약 | 가입·로그인 요청 검증 및 성공/오류 응답 | [Auth Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_auth_router.py), [Interest Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_interest_router.py) | TestClient, 의존성 override; DB 실쓰기와 구분 |
| 목록 | 트렌드 조회 서비스·필터·Cursor 정책 | [TrendService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/services/test_trend_service.py), [PersonalizedTrendService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/services/test_personalized_trend_service.py) | 서비스 단위 및 의존성 대체 |
| R20 분류 | 직접 유형 문맥, 근거 없는 승격 차단, 기존 정책 유지 | [Contextual V2](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/trend_collection/test_interest_contextual_v2.py) | 순수 정책 |
| R20 keywords/후보 | row 연계, 충돌 veto, 후보 지문, 분야별 선택 | [keywords](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/trend_collection/test_interest_keywords.py), [candidate V2](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/trend_collection/test_interest_candidate_v2.py) | 합성 응답/순수 함수 |
| R20 예산 | 선예약, 중복 발급/재시작 차단, cooldown, 손상 marker HOLD | [Budget ledger](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/trend_collection/test_r20_supply_budget.py) | 임시 파일 및 정책; 실제 공급 아님 |
| 인증 Client | 단일 Refresh, 늦은 401, 저장 실패, 재시도 제한 | [apiClientAuthPolicy](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/auth/apiClientAuthPolicy.test.ts) | Jest Mock Adapter/저장소 |
| 화면 및 Hook | 가입, 관심사 선택/수정, 로딩/빈 상태/오류/재시도, 목록 갱신 | [Signup](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/auth/SignupScreen.test.tsx), [InterestSelect](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/interest/InterestSelectScreen.test.tsx), [InterestEdit](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/interest/InterestEditScreen.test.tsx), [PersonalizedMain](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/trend/PersonalizedMainScreen.test.tsx), [LatestTrend](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/trend/LatestTrendScreen.test.tsx) | Jest/RN Testing Library, Mock API/Hook |
| 계정·설정 | 화면 이동, 메뉴 정책, 테마 및 설정 | [AccountScreens](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/account/AccountScreens.test.tsx), [AccountNavigation](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/account/AccountNavigation.test.tsx), [SettingsScreens](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/__test__/settings/SettingsScreens.test.tsx) | Component/Navigation 계약 |
| S0/S1 | Responses web-search 관련 격리 계약 | [S0](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/responses_web_search), [S1](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/responses_web_search_s1) | plugin autoload 차단, 별도 프로세스, 실제 운영 검색 성공과 구분 |

### 3.2 결과 및 한계

자동 시험의 공통 결과는 2.2절에만 정량 집계한다. 실제 MariaDB 연결 및 역할 경계 smoke는 4절, 실제 앱 및 공급원 관측은 5절에서 구분한다. S0/S1 성공이 실제 운영 외부 검색 성공을 의미하지 않는다. 단위-only 총수 및 마커별 독립 집계가 필요하면 승인된 격리 환경에서 fixture·의존성 분류와 machine-readable JUnit 결과를 확보한다. 단순히 integration marker가 없다는 이유로 순수 단위 테스트로 세지 않는다.

## 4. 통합 테스트 (산출물 12)

### 4.1 API–DB 및 Frontend 계약

다음 I01~I08은 대표 통합 영역이다. I01~I06은 실제 테스트 DB와 TestClient/Service를 사용하며 integration marker가 존재한다. I06의 upstream은 합성 데이터이다. I07~I08은 Jest Mock 계약으로 실제 Frontend–Backend 네트워크 E2E가 아니다. 원본 로그로 개별 node 결과를 분리하지 못했으므로 영역별 PASS 개수는 임의 지정하지 않는다.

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

DB fixture는 승인된 테스트 DB와 별도 Migration 연결, transaction/savepoint 및 rollback 경계를 사용한다. 운영 DB에 테스트 fixture를 삽입하지 않는다.

### 4.2 R20 별도 격리 Smoke Test

| ID | 검증 영역 | 실제 실행 결과 | 확인점 |
| --- | --- | --- | ---: |
| S01 | Linux role/IPC 분리, 권한 거부, timeout/출력 상한 | PASS | 4 |
| S02 | MariaDB 최소권한·세션 및 Transaction/rollback·재실행 차단 | PASS | 12 |
| S03 | A04 이전 공급 종료 및 전환 보호 | PASS | 6 |
| 합계 | 독립 스크립트 3개 | 3/3 성공 | 22 |

[Backend Job 원본 로그](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774103)에서 다음 최종 marker를 확인했다.

```text
R20_LINUX_IPC_SMOKE_PASS
R20_MARIADB_TRANSACTION_SMOKE_PASS
R20_MARIADB_GRANTS_SMOKE_PASS
R20_A04_TRANSITION_MARIADB_SMOKE_PASS
```

네 줄은 3개 스크립트의 성공 marker이며 네 개 독립 시험으로 세지 않는다. 세부 22개 확인점은 부록 A에 보존한다. CI의 실제 Linux 및 일회용 MariaDB 검증으로서 운영 서버의 권한, 실제 provider 데이터 또는 최종 APK를 검증한 것은 아니다.

### 4.3 실제 Frontend–Backend 관측 이력

| 기존 시점 | 실제 관측 | 범위 |
| --- | --- | --- |
| 10/05 | 전체 목록 20→5 pagination, HIDDEN 미노출 | 로컬 Demo/Android Acceptance |
| 10/15 | PUT 관심사 200 → GET personalized 200 및 자동 갱신 | Android H4B |
| 11/14 | Expo Go 계정/인증/관심사 주요 동작 | 사용자 보고; 전체 API 전문 아님 |
| 11/26 | 로컬 목록/관련 기사 필드, readiness 200 | 당시 로컬 |
| 12/03 | WSL GET /api/trends?limit=50 200, 37 items | 당시 조회; 공급 목표 미달 및 DB 직접 readback 미확보 |
| 12/04 | Lightsail Auth/Reader ready, 비인증 맞춤 401 | 실제 배포 후 확인 이력 |
| 12/06 | 저장/노출 3건, APK 동일 조회 보고 | 기존 운영 read-only 관측; 전체 APK Acceptance 아님 |

상세 OBS-01~06 및 근거는 [09 API 연동 요청·응답 결과서](../04-frontend/09_API_연동_요청_응답_결과서_20261206.md)를 참조한다. 원본 HTTP 전문이 모두 확보된 것은 아니며 사용자 보고와 자동 시험을 구분한다. 서로 다른 시점과 환경의 관측을 합쳐 최신 E2E 전체 성공으로 승격하지 않는다.

## 5. 시스템 테스트 (산출물 13)

### 5.1 분모와 판정 기준

[10 시스템 통합 진행 현황](../05-integration/10_System_Integration_Status.md) 및 [13 시스템 테스트](13_System_Test_Report.md)와 동일 ID 15개(U01~U08, O01~O07)를 사용한다. 과거 증거 상태와 최종 Acceptance 판정은 다른 개념이다. 최신 실행 판정은 PASS(동일 실행에서 기대조건 충족), FAIL(실행 후 불충족), BLOCKED(선행 조건/승인 미충족), NOT_RUN(미실행), N/A(승인된 제외와 사유 기록)로 관리한다.

| 증거 분류 | 수량 |
| --- | ---: |
| 과거 한정 PASS | 5 |
| 부분 관측 | 6 |
| 자동/번들 증거만 | 1 |
| 운영 미실행 | 1 |
| 실행 완료·적격 미달 | 1 |
| 과거 목표 미달 | 1 |
| 합계 | 15 |

과거 한정 PASS 5개는 U03/U04/O01/O02/O03이다. 5/15는 증거 분류 비중이지 최종 시스템 테스트 통과율이 아니다. O04는 실행 완료와 적격성 미달을 구분한다. 승인되지 않은 반복 실행, 운영 데이터 변경, 장애 유발은 요구하지 않는다.

### 5.2 공통 시나리오별 기존 증거

| ID | 시나리오 | 기존 증거 상태 | 기존 실제 관측 또는 자동 증거 |
| --- | --- | --- | --- |
| U01 | 가입 및 최초 관심사 | 부분 관측 | OBS-03, 11/14 Expo Go 가입·최초 관심사 사용자 보고 |
| U02 | 로그인·세션 복원 | 부분 관측 | OBS-03, 로그인·재시작 복원·오프라인 안내 보고 |
| U03 | 공개 전체 목록 탐색 | 과거 한정 PASS | OBS-01, 10/5 Demo 25개 20→5, HIDDEN 제외·필터·원문 링크; 12/6 APK 조회만 확인 |
| U04 | 맞춤 목록 및 관심사 변경 | 과거 한정 PASS | OBS-02, 10/15 PUT 200→GET 200 및 변경 목록 자동 표시; 12/10 설치 APK 맞춤 목록 표시 사용자 확인 완료; 전체 관심사 변경 흐름 미확인 |
| U05 | 프로필 관리 | 부분 관측 | OBS-03, 닉네임·사진 변경/복구·유지 보고 |
| U06 | 비밀번호 변경·로그아웃 | 부분 관측 | OBS-03, 변경 후 현재 로그인 유지·재로그인·양쪽 로그아웃 보고 |
| U07 | 회원 탈퇴 및 재가입 | 부분 관측 | OBS-03, 테스트 계정 탈퇴 보고; 동일 흐름 재가입/로그인 거부 미확인 |
| U08 | 앱 설정 및 접근 | 자동/번들 증거만 | 앱 설정 인계: 자동 검사 및 Android 개발 번들 200; 최종 수동 확인 남음 |
| O01 | HTTPS API 배포·인증 보호 | 과거 한정 PASS | 12/4 CD-06/07 Auth/Reader ready 및 익명 맞춤 401, Release #2 |
| O02 | 기존 IGDB 단회 수직 통합 | 과거 한정 PASS | 11/24 WSL IGDB COMMITTED→Free Fire 목록/게임 필터→원문 이동 사용자 확인 |
| O03 | R20 운영 전환 적격성 | 과거 한정 PASS | 12/7 OPS-03/05/06/07 운영 사전검사·Runtime·권한 전환·발급 완료; 12/8 R1-04 보호 상태 4/4 PASS, Runtime 17594a4 |
| O04 | R20 비게시 Probe | 실행 완료·적격 미달 | 12/8 ordinal1 raw149/selected0 EMPTY/HOLD; 12/9 14:05 ordinal2 raw176/selected0 EMPTY, Collector1/Writer0/DML0, 보호 검사3/3 PASS; 신규 공급 적격성 미달 |
| O05 | R20 실제 공급→API→APK | 운영 미실행 | 독립 Writer 및 Transaction/전환 smoke PASS; 실제 R20 supply 없음 |
| O06 | 실제 공급 다양성·품질 | 과거 목표 미달 | 12/3 WSL Explore 신규9/30; 12/6 비DEMO 조회3(2/6분야), Explore0; 12/9 수동 검토9건 반입 후 12/10 API 12건 노출 사용자 확인, 정보 품질 양호 정성 평가; 분야별 유효성 전수 미확인 |
| O07 | 반복 공급·운영 안전성 | 부분 관측 | 이전 WSL 4 cycle 기록, R1-04 원장 보존 및 R1-05 ordinal2/예약4/slot disabled/pending 없음 확인; WSL·Lightsail 스케줄러 동작 사용자 확인, 검색 API 사용량 제한으로 중지; 무인 반복 전수 검증 미확인 |

### 5.3 실제 운영 검증 및 데이터 품질

| 시점 | 관측 결과 | 판정 범위 |
| --- | --- | --- |
| 11/24 | WSL IGDB COMMITTED 및 Free Fire 목록/원문 이동 | 단회 과거 수직 통합 |
| 12/3 | WSL Explore 신규 9/30, Refresh 3 | 기존 공급량 목표 미달 |
| 12/6 | Lightsail 비DEMO 3개, GAME2·IT_DIGITAL1, 2/6분야, Explore0; APK 동일 조회 보고 | 당시 재고·조회 증거, 현재 재고 아님 |
| 12/7 | OPS-03/05/06/07 사전검사·Runtime·권한 전환·발급 | 기존 운영 준비·전환 증거 |
| 12/8 12:21 | ordinal1 원본149/선정0, EMPTY/HOLD | 최초 비게시 Probe; 신규 공급 없음 |
| 12/8 16:01 | R1-04 Runtime 갱신, 보호 검사 4/4 PASS, 외부 요청0/DML0/GRANT0 | 사용자 실측, 신규 공급과 구분 |
| 12/9 14:05 | R1-05 ordinal2 원본176/선정0, EMPTY, Collector1/Writer0/DML0/GRANT0, 보호 검사3/3 PASS | 사용자 실측, 공급 적격성 미달 |

[고정 운영 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md)의 사용자 제공 결과를 근거로 하며 본 작성에서 서버를 직접 접속하거나 요청하지 않았다. 기존 원장과 보호 상태 보존이 관측됐으며 실제 공급은 별도 정책 결정 및 승인이 필요하다. 실행 후 계정 잔액은 미확인이다. 두 시점의 표본 모두 적격 0이라는 점만 확인할 수 있으며, 표본 차이 때문에 R1 정책 효과를 단정하지 않는다.

참고로 동일 인수인계에는 사용자가 로컬에 보관한 두 표본의 오프라인 분석 완료도 기록되어 있다. 325행은 표본 간 중복 미제거 집계이며 active fresh115/ended209/stale1, 기준 및 탐색 A/B 모두 selected0이었다. 당시 운영 Catalog 및 정확한 Collector clock 미확보(EMPTY_CATALOG_EXPERIMENT)로 역사적 전수 재현이나 다른 시점 일반화는 불가능하다. 새로운 공급 성공·승인이나 제품 변경으로 해석하지 않으며, FR-03-B에서 최종 공급 전략 및 결과를 다시 확인한다.

### 5.4 R2 조사 및 시연용 수동 검토 데이터 보완

R2 후보 조사 결과: Shopping 비게시 3회 후보0, 관광음식 API 직접 명칭 일치 없음, FOOD Catalog 존재·분류 근거 한정 조건부 채택/운영 Binding0, TVmaze 후순위. Apple Feed 및 TMDB 조건부 HOLD. 공급원 확장/Resolver 개발은 평가 전 동결. 동일 R20 Probe 재실행 및 Timer 활성화는 요구하지 않는다. R1 실행 직후 잔액 미확인은 역사적 사실이며 이후 별도 Dashboard 관측과 구분한다.

[12/9 평가 직전 사용자 실측 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/310fb14558ef6e2e168f46b0203c33fdb9068717/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): 21:05:28 KST 수동 검토 콘텐츠 9건/27 INSERT 반입 완료(EXHIBITION_CURATED_APPEND_COMMITTED, manual_content=true, automatic_supply=false, api_verified=false). 신규 제품/공급원 개발 동결 및 평가 시 무인 자동 공급 활성화 불요로 사용자 결정. 반입 당시 기존3건 유효 전제 총12건/6분야 각2 예상 및 전체 API readback 미확인으로 기록됨. 12/10 사용자 추가 직접 검증 보고(채팅; PR #156 기존 고정 인수인계 이후): 전체 API 12건 노출 및 설치 APK 맞춤 목록 표시 확인 완료. 시연 정보 품질 양호(사용자 정성 평가), 썸네일은 기본 카테고리 이미지 사용. WSL·Lightsail 스케줄러 동작과 기존 정보 등록·갱신 정상 확인, 검색 API 사용량 제한으로 중지했으며 트렌드 적합성이 낮은 정보는 APK 시연 노출에서 제외함. R20 기반·설정 구축과 신규 자동 공급 미실행은 구분하며 수동 반입9건을 자동 공급 실적으로 계산하지 않음. 원본 HTTP 전문·APK build·스케줄러 실행 로그·분야별 필터/원문 이동·전수 Acceptance는 별도 미확보임. 사용자 앱 화면의 삼성 월렛·에이피 뷰티 카드 일부 관측(삼성 월렛 세부분류·업데이트·원문 보기 표시; 실제 링크 이동 미확인). 수동 콘텐츠는 자동 공급 실적이 아니며 평가 후 별도 승인된 정리 대상이다.

| 분야 | 반입 전 관측 | 수동 반입 | 조건부 예상 합계 |
| --- | ---: | ---: | ---: |
| GAME | 2 | 0 | 2 |
| IT_DIGITAL | 1 | 1 | 2 |
| ENTERTAINMENT | 0 | 2 | 2 |
| FOOD | 0 | 2 | 2 |
| FASHION | 0 | 2 | 2 |
| BEAUTY | 0 | 2 | 2 |
| 합계 | 3 | 9 | 12 |

반입 구성상 합계와 별도로 12건 API 노출을 사용자 확인했음. 분야별 유효성 전수 검증은 미확인임. 별도 일회성 importer의 격리 SQLite/대역 시험 21 PASS와 FOOD Catalog 분석 7 unittest PASS는 사용자 인수인계 기록이며 제품 CI 3,536건 또는 운영 MariaDB 시험에 합산하지 않는다. 원본 패키지는 저장소 미반영.

## 6. 최종 Acceptance 및 갱신 대상

아래는 13번의 기존 기대 조건 및 확인된 결과이다. 최종 APK와 동일 배포 revision을 고정한 뒤 필요한 범위를 확인한다. 운영 조건 및 파괴적 시험은 승인된 경계를 우선하고, 미실행·부분 관측·보류를 완료로 변경하지 않는다.

| ID | 확인 흐름 및 기대 조건 | 환경·안전 경계 | 최신 실행 결과 |
| --- | --- | --- | --- |
| U01 | 신규 격리 계정 가입→관심사 선택→맞춤 홈까지 동일 실행. 201/201 및 세션 next_step 전환 확인 | 최종 APK/격리 계정; 기존 테스트 계정·데이터 보존 | NOT_RUN (최종 기준) |
| U02 | 로그인 후 앱 재시작, 세션 복원·보호 화면, 오프라인 복구 및 만료 처리. 별도 다른 세션 종료/저장 장애 확인 | 최종 APK; 보안 예외는 승인된 격리 환경 | NOT_RUN (최종 기준) |
| U03 | 비로그인 목록 접근, 필터·페이지·재조회·출처 이동 및 HIDDEN 비노출. 데이터가 페이지 한도 미만이면 페이지 경계는 기존 격리 결과로 구분 | 최종 APK, 실제 유효 데이터; 운영 fixture 주입 금지 | NOT_RUN (최종 기준) |
| U04 | 인증 맞춤 목록→관심사 변경→자동 첫 페이지 조회·변경 목록 표시, 타 관심사 제외 및 오류 처리 | 최종 APK/격리 계정; 실제 카드가 없으면 빈 상태를 기록 | 부분 관측 (설치 APK 맞춤 목록 표시 확인 완료; 관심사 변경 등 최종 흐름 전수 미확인) |
| U05 | 내 정보→닉네임·사진 변경 및 재조회/복구, 보호 사진 접근 확인 | 승인된 격리 계정, 사진·개인정보 비식별 | NOT_RUN (최종 기준) |
| U06 | 변경 전후 현재 세션 및 새 비밀번호 로그인, 로그아웃 뒤 보호 요청 차단. 별도 기기 세션 종료는 미확인 항목 | 승인된 격리 계정; 운영 계정 금지 | NOT_RUN (최종 기준) |
| U07 | 사전 확인→탈퇴→기존 로그인 거부→정책에 따른 신규 가입·복원 불가 확인 | 삭제는 별도 승인된 폐기 가능 테스트 계정만 | NOT_RUN (최종 기준) |
| U08 | 비로그인·로그인 설정 진입, 테마 선택/저장/재시작 유지, 앱 정보 및 FAQ·외부 문의 링크 | 최종 APK; 문의 실제 전송 불필요 | NOT_RUN (최종 기준) |
| O01 | 배포 revision 확인, Caddy HTTPS, Auth/Reader readiness 및 비인증 맞춤 401. 운영 변경 없이 읽기 확인 | 기존 승인된 read-only 확인; 새 배포 불필요 | NOT_RUN (최종 기준) |
| O02 | 기존 실측 보존; 이 시나리오는 과거 공급 경로 증거이며 R20 신규 실행 대상이 아님 | 역사적 PASS 유지; 기존 승인 재사용 금지 | 과거 PASS 보존 / 신규 실행 대상 아님 |
| O03 | 보호 runtime revision/manifest·venv, 철회/이전 원장 및 Journal·권한·Category·권리·잔액 등 전환 조건. 별도 승인 경계 유지 | 운영 준비 채팅에서 승인된 절차만; 문서는 실행 권한 아님 | 과거 한정 PASS (OPS-03~07/R1-04; 최종 시점 재확인 필요) |
| O04 | 승인된 1회 Probe 최대2 HTTP, DML0, K1/K2 비교·ENT 진단·원장/Journal/DB 및 실제 잔액 확인. 결과 HOLD/EMPTY도 사실대로 기록 | 별도 승인 및 R20-05; 자동 재실행/환급 금지 | 실행 완료·적격 미달 (12/9 EMPTY, Writer0/DML0; 실행 후 잔액 미확인) |
| O05 | K1/K2 충돌 정책 사용자 확정 및 별도 승인 후 적격 후보 독립 검증→COMMITTED/Journal→동일 DB/API/최종 APK 카드·출처 확인 | 별도 supply 승인, 6h/예산/만료/Slot6 보호; HOLD는 공급 성공 아님 | BLOCKED (운영 공급 미승인·평가 시 활성화 불요; 기술 목표 보존) |
| O06 | 시연 유효 고유 비DEMO 6분야 각1, 권장 각2; 기존30 목표 미달 별도 보존. Explore Q2+ 권장50%/Q3 권장1, TTL·출처·권리 및 중복 확인 | 동일 시각 DB/API/APK snapshot; 가상 TTL·Demo·이미지 수로 대체 금지 | 부분 관측 (API 12건 노출 확인, 정보 품질 양호 정성 평가; 분야별 유효성/필터·정량 품질 전수 미확인) |
| O07 | 현재 승인된 cycle의 6h/예약/중복·HOLD·재실행 방지 확인. 기존 무인 Scheduler 목표는 별도 미완료로 보존; Timer 활성화를 요구하지 않음 | 운영 정책 우선. 무인 실행/반복 검증은 별도 승인 없이는 수행 금지 | 부분 관측 (12/8~9 보호 검사 및 WSL·Lightsail 스케줄러 동작 사용자 확인; 검색량 제한 중지, 반복 전수 미확인) |

U03의 페이지 경계 및 U02/U06/U07의 특수 보안·삭제 예외는 운영 데이터 또는 계정 조작으로 재현하지 않는다. 정상 빈 상태와 공급 목표 미달을 동일 실패로 보지 않는다. O02는 기존 역사적 경로로 신규 실행 대상이 아니다. O04의 비게시 보호 관측은 O05의 실제 공급·저장·APK 성공과 분리한다.

### 6.1 동일 시점의 최종 결과 기록

O06 기준은 유효 고유 비DEMO 6분야 각 1개(권장 각 2개)이며 기존 30건 목표는 별도 역사적 기준이다. Explore Q2+ 권장50%/Q3 권장1은 권장 기준이다. TTL·출처·권리·중복을 확인하고 Demo/가상 TTL 변경으로 대체하지 않는다.

| 항목 | 실제 최종 기록 (일부 관측, 전체 미확보) |
| --- | --- |
| 실행 날짜/시간대, 환경, API 배포 revision, 공급 Runtime revision | 미기록 |
| APK version/build/대상 기기 및 API 연결 기준 | 미기록 |
| 6분야별 유효 고유 비DEMO 수 및 전체 합계 | 수동 반입9 확인; API 노출12 사용자 확인, 6분야 각2는 반입 구성상 합계이며 분야별 유효성 전수 미확인 |
| 신규 COMMITTED / 중복·만료·HOLD 및 미확정 상태 | 12/9 수동 검토9 COMMITTED(자동 공급0); 전체 중복·만료·상태 재검증 미실측 |
| Explore 품질 분류 분모/비율 및 출처·권리 확인 | 미기록 |
| 동일 DB/API/APK 결과 및 원문 링크 확인 | 전체 API 12건 및 설치 APK 맞춤 목록 표시 사용자 확인, 원본 HTTP/분야별 필터·원문 이동 전수 미확인 |

개별 기록: 시나리오 ID, 실행 ID/일시(KST), 대상 revision/환경/APK build, 사전 조건, 실제 행동/요청, 기대 결과, 실제 결과 및 정제 로그/화면, 판정, 미확인/후속. 동일 실행의 관측만 묶고 credentials/토큰/개인정보/내부 운영 세부사항을 제출본에서 제거한다.

### 6.2 최종 갱신 절차

- FR-03-B: 평가 시 신규 자동 공급 동결 결정 및 R2/수동 반입 결과를 반영했다. O05 기술 목표는 미실행, O06 12건 API 노출 및 정성 품질 평가 확인, 분야별·정량 품질 전수 미확인 상태 유지. 추가 승인 증거만 10·13번과 함께 갱신한다.
- FR-03-C: 최종 APK의 version/build·API revision·기기 및 사용자 Acceptance 결과를 09·10·13번과 본 보고서에 반영한다.
- 새로운 CI가 발생하면 정확한 head/실행 로그를 검증하고 11·12·15번과 본 보고서 2절의 공통 집계를 교체한다. 이전 수치를 누적하지 않는다.
- FR-04-B: 위 상태에 맞춰 PDF를 제작하고 표·페이지 나눔·링크·한글·코드 렌더링 및 공개 제출 정보 경계를 검증한다.

## 7. 결함 및 회귀 검증

| 결함·이슈 | 검증 및 대응 근거 | 남은 한계 |
| --- | --- | --- |
| MariaDB 관심사 동시성 ER_CHECKREAD | 실제 DB 재현 및 재시도/집합 정합성 시험(I02) | 무제한 경쟁 성공 보증 아님 |
| R20 교차 공급원 조회 Mock 불일치 | 중간 CI 2 FAIL 후 Mock 기대 수정, 당시 2712 PASS; 최신 2979 PASS | 이전 실패를 현재 실행 실패에 합산하지 않음 |
| PUBLIC 상속 GRANT 진단 순서 | 실제 격리 MariaDB smoke의 진단 marker 및 회귀 검증 | 운영 권한 검증과 분리 |
| R20 공급 적격성 미달 | 실제 ordinal1/2 선정0 및 보호 상태 확인 | 신규 공급·품질 목표 미달 상태 |
| CI skip 및 warning | 최신 skip1/경고42 기록 보존 | 전수 원인 미확정 |

R20 개발 중 A1~C/D 단계별 시험 및 Red/Green 이력은 11번 원본에 보존한다. 단계별 누적 결과를 서로 더하지 않는다. 모든 작업을 TDD로 진행했다고 주장하지 않는다. 상세 재현/원인/대응은 [14 버그·이슈 리포트](../07-debugging/14_Bug_Issue_Report_20261208.md) 참조.

## 8. 결론 및 근거 원본

현재 확보한 실제 실행 증거에 따라 자동 회귀 및 격리 통합 시험의 성공을 확인했다. 과거 사용자·운영 관측은 환경과 시점을 표시하고, 실제 신규 공급과 최종 Android Acceptance는 미완료로 남긴다. 전체 요구사항 커버리지와 순수 단위/통합 시험 수는 미확정이다.

이 보고서는 11~13번 원본을 보존한 제출용 통합 편집본이다. 각 원본의 세부 시험·근거와 최신 결과를 확인해 갱신하며 본 보고서만 독립적으로 변경해 정합성을 깨뜨리지 않는다.

| 원본 산출물 | 고정 근거 |
| --- | --- |
| 11. 단위 테스트 리포트 | [작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/5d06a10f2d43cdc8efba9fa5ac3677bf4311179e/output/06-testing/11_Unit_Test_Report.md) |
| 12. 통합 테스트 결과서 | [작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/5d06a10f2d43cdc8efba9fa5ac3677bf4311179e/output/06-testing/12_Integration_Test_Report.md) |
| 13. 시스템 테스트 결과서 | [작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/5d06a10f2d43cdc8efba9fa5ac3677bf4311179e/output/06-testing/13_System_Test_Report.md) |
| 10. 시스템 통합 현황 | [작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/5d06a10f2d43cdc8efba9fa5ac3677bf4311179e/output/05-integration/10_System_Integration_Status.md) |
| CI/운영 근거 | [CI 실행](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396), [운영 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md) |

## 부록 A. R20 격리 smoke 세부 확인점

#### S01. Linux role/IPC (4개 확인점)

| 로그 marker | 검증 의미 |
| --- | --- |
| R20_LINUX_PROBE_PASS | 두 실제 분리 role, 합성 provider, DB 호출 없음 |
| R20_LINUX_ROLE_DENIAL_PASS | UID/group/PID 및 변경된 승인 차단 |
| R20_LINUX_TIMEOUT_PASS | timeout child kill/reap 및 pending 보존 |
| R20_LINUX_OVERFLOW_PASS | 출력 상한 초과 차단, pending 보존 |

최종 marker R20_LINUX_IPC_SMOKE_PASS. 실제 Linux 권한 경계의 검증이며 Lightsail 호스트의 실측 또는 실제 외부 요청이 아니다.

#### S02. MariaDB 권한 및 Transaction (12개 확인점)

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

#### S03. A04 이전 공급 종료 및 전환 보호 (6개 확인점)

| 로그 marker | 검증 의미 |
| --- | --- |
| R20_A04_NOT_REVOKED_PASS | 이전 승인 미철회 차단 및 GRANT 보존 |
| R20_A04_PENDING_PASS | pending 상태 차단 및 GRANT 보존 |
| R20_A04_STARTED_PASS | STARTED 차단 및 GRANT 보존 |
| R20_A04_UNKNOWN_PASS | 미확정 상태 차단 및 GRANT 보존 |
| R20_A04_SLOT6_PASS | 기존 Slot6 보호 및 차단 |
| R20_A04_SWITCH_PASS | 격리 신규 GRANT 전환 및 종료 기록 보존 |

최종 marker R20_A04_TRANSITION_MARIADB_SMOKE_PASS(시험 전용 계정 제거). 실제 운영 전환 승인이나 실제 운영 계정 변경의 근거가 아니다.

22개 named checkpoint는 독립 실행 수가 아니라 3개 smoke 내부 검증 지점이다.
