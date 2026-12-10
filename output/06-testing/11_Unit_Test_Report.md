# Trend Leader — 11 단위 테스트 리포트

> v1.0 검토용 | 작성 2026-12-09 KST | 코드 기준 feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> 실제 실행 기준 2026-12-08 push CI #47988821396 (attempt 1). 단위·통합 혼합 집계와 단위 시험의 대표 증거를 구분한다.
> 연계: [12 통합 테스트](12_Integration_Test_Report.md), [09 API 연동](../04-frontend/09_API_연동_요청_응답_결과서_20261206.md).

## 1. 목적과 시험 범위

독립 함수·정책·Service의 비즈니스 규칙, HTTP 경계(의존성 대체), Frontend Hook/Component 및 API Client의 상태·오류 계약을 확인한다. TestClient 또는 Jest 사용 자체는 실제 Frontend–Backend 네트워크 연동의 증거가 아니다. 실제 MariaDB를 사용하는 시험과 실제 Linux role/IPC smoke는 12번에 분리한다. 테스트 이름이나 파일 수를 실행 케이스 수로 간주하지 않는다.

## 2. 최신 동일 revision의 실제 실행 요약

[CI run 47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) completed/success. 2026-12-08 13:44 KST 시작. 원본 Job 로그를 직접 조회해 결과 줄을 확인했다.

| 실행 묶음 | 통과 | 실패 | Skip | 경고 | 테스트 실행 시간 |
| --- | ---: | ---: | ---: | --- | --- |
| [Backend 일반 pytest](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774103) | 2979 | 0 | 1 | 42 | 17.94s |
| [Frontend Jest](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774514) | 289 | 0 | 0 | 별도 집계 없음 | 14.206s |
| [S0 독립 pytest](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774526) | 116 | 0 | 0 | 별도 집계 없음 | 0.11s |
| [S1 독립 pytest](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396/job/147215774526) | 152 | 0 | 0 | 별도 집계 없음 | 1.61s |
| 전체 실행 케이스 합계(혼합) | 3536 | 0 | 1 | 합산하지 않음 | 합산하지 않음 |

Frontend 32 suites passed / 32 total, snapshots 0. Ruff All checks passed, TypeScript step success. pytest 일반 회귀는 단위 및 DB 통합 테스트 혼합이며 S0/S1 및 l2_lock 제외. S0/S1은 각각 별도 Python 프로세스로 실행했으므로 위 동일 run 합계에 한 번씩 포함한다. l2_lock은 이 run의 집계 대상 아님. R20 standalone smoke 3개는 pytest/Jest 케이스 수와 단위가 달라 3536에 추가하지 않는다.

관측한 3537개 결과(통과+skip) 중 통과 3536개, 실패 0, skip 1. 실행된 비-skip 케이스의 통과율은 100%; skip 포함 관측 결과 대비 통과 비중은 3536/3537 ≈ 99.97%. 이는 전체 요구사항 커버리지나 단위 테스트 단독 통과율이 아니다. Skip의 구체적 node ID/이유 및 전체 단위/통합 세부 카운트는 이번 CI 요약 로그로 확인되지 않아 확정하지 않는다. 42 warnings에는 SQLAlchemy 관련 datetime adapter DeprecationWarning 및 Demo Seed transaction deassociated SAWarning이 포함된다. 기존 성공 결과를 보존하되 경고를 무결성 정상의 증거로 해석하지 않는다.

원본 로그 발췌(실제 summary, 시간/환경 경로 제거):

~~~text
All checks passed!
2979 passed, 1 skipped, 42 warnings in 17.94s
Test Suites: 32 passed, 32 total
Tests:       289 passed, 289 total
Snapshots:   0 total
Time:        14.206 s
116 passed in 0.11s
152 passed in 1.61s
~~~

## 3. 대표 단위 및 격리 시험 범위

다음 표는 최신 테스트 파일에서 확인한 대표 검증 목적이다. 일반 회귀/Frontend Job 전체 성공은 확보되었으나 개별 node별 통과 로그 또는 마커 분리 실행은 없으므로 각 행의 개별 케이스 수·통과율을 임의 지정하지 않는다.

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

### 3.1 최종 동결 revision의 회귀 시험 보완 (2026-12-10)

기존 표의 11개 검증 영역 및 고정 revision 링크를 보존함. [이전 근거 revision → 최종 dev 비교](https://github.com/Trend-Leader-capstoneProject/feature/compare/d5d3fb0b6d936740f7ee767e5ee49205698f931c...17594a40c535fec197746f87bb604ab183e491bb)에서 26개 변경 파일 중 기존 표의 시험 경로 3개 변경 확인. 아래는 실제 변경 diff의 대표 회귀 검증 내용이며 별도 실행 건수 아님.

- [Contextual V2 최신 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_interest_contextual_v2.py): 유형 띄어쓰기 정규화 및 정확 카탈로그 일치·충돌 방어.
- [Candidate V2 최신 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_interest_candidate_v2.py): 명백한 연결 키워드 분류 충돌 시 K1 후보 차단 및 모호 문맥에 충돌이 가려지는 반례 검증.
- [Budget ledger 최신 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_r20_supply_budget.py): 확정 EMPTY 이후 새 승인 Probe 조건, 기존 원장·선예약 보존, cooldown 및 예산 소진 차단.

최신 CI Job 3개 및 R20 smoke 3개 step 성공 재조회. 이들 시험의 개별 node 결과·단위 전수 개수는 별도 미확보임.

## 4. R20 개발 중 시험 이력 (현재 집계에 더하지 않음)

[현재 작업 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/prompt/Trend_Leader_Current_Work.md)의 당시 실행 기록: A1 신규 38 PASS(TrendingLead Stub), A2 누적 76 PASS(Stub), A3 누적 96 PASS(일부 계약 대체/핵심 함수 추출), B 누적 116 PASS(실제 Parser/Normalizer, 외부 호출 없음), C 누적 147 PASS(합성 Client), C/D 누적 174 PASS(합성 역할 및 저장 callback, 임시 파일). 이 수치는 이전 revision의 단계별 누적 결과이므로 합산하지 않으며 현재 단위 시험의 정확한 총수로 사용하지 않는다.

A2의 scaffold Red 37 FAIL/1 PASS 후 38 PASS, C/D의 CI 수집 오류(테스트 간 직접 import) 후 자체 fixture 수정 및 정상 CI, Writer binding의 Ruff 오류 후 국소 정렬/행길이 수정, R20 교차 공급원 조회에 따른 기존 Mock 수정 등의 기록이 있다. Red/Green과 정적 검사 실패를 구분한다. A1의 legacy 대체 baseline 23 FAIL/15 PASS는 사후 비교이며 실제 순차 Red가 아니다. 모든 단계가 TDD로 진행되었다고 과장하지 않는다.

최종 F-6 및 A04 이후 R1 통합 최신 dev run에서 일반 회귀 2979 PASS, 실제 격리 smoke 3/3 성공. 실제 외부 KR 표본의 적격률 및 운영 공급 성공은 별도 시스템 검증 대상이다.

## 5. 환경과 재현 경계

[CI workflow](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/.github/workflows/ci.yml), [pytest marker 및 Ruff](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/pyproject.toml), [DB fixture](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/conftest.py) 기준. CI Ubuntu 24.04, Python 3.12(실행 로그 3.12.16), Node 22, MariaDB 12.3.2 임시 서비스. Frontend npm ci 이후 typecheck/Jest. Backend 일반 회귀는 승인된 격리 DB 및 설정이 필수이다. 개발/운영 DB를 사용하지 않는다.

~~~text
# Backend working-directory: backend
python -m ruff check .
python -m pytest -q --ignore=tests/responses_web_search --ignore=tests/responses_web_search_s1 --ignore=tests/l2_lock
# Frontend working-directory: frontend
npm run typecheck
npm test -- --runInBand
~~~

S0/S1 명령/환경은 workflow 원본과 [01 개발 환경 가이드](../01-development-environment/01_Development_Environment_Guide_20261208.md)를 따른다. 이 문서 작성에서 테스트를 재실행하지 않았다.

## 6. 최종 제출 전 보완 및 판정

- 단위/통합별 독립 케이스 수는 현재 mixed pytest summary만으로 산출하지 못했다. 필요하면 승인된 격리 환경에서 marker·fixture·의존성 분류를 검증하고 machine-readable JUnit 결과를 확보한다. 단순히 -m "not integration"을 전부 순수 unit으로 단정하지 않는다. Frontend도 Mock 계약/Component 결합 시험을 구분한다.
- 현재 skip 원인 및 경고 상세를 개별 테스트 로그로 추가 확인한다. 코드/테스트를 이번 산출물 작성 목적으로 변경하지 않는다.
- R20 실제 운영 전환·Probe 증거는 13 시스템 테스트에서 별도 반영하며 신규 공급 및 최종 APK 검증은 남아 있다. 새 CI run을 얻으면 이전 run과 누적하지 않고 기준 SHA/실행 결과를 갱신한다.
- 결론: 최신 dev의 자동 회귀·격리 테스트 성공 증거와 대표 단위 시험 범위를 확보했다. 단위 테스트 전수 분리 수치와 요구사항 커버리지 미확정 상태를 명시한 검토용 결과서이다.

### 6.1 분리 제작 및 최종 동결 기준 (2026-12-10)

사용자 결정에 따라 산출물 11·12·13을 별도 PDF로 제작하며 [기존 통합 Test Report](11-13_Integrated_Test_Report.md)는 교차 검증 자료로 보존함. 기존 집계표 5행과 대표 시험표 11행이 통합 원문과 동일함을 확인함. 3,536 PASS는 동일 CI의 혼합 집계이며 세 문서 간 합산하지 않음.

[최종 동결 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합) 기준 제품·APK·서버·기존 데이터 유지, 추가 공급·재배포 금지. 수동 시연 콘텐츠 보강은 별도 격리 검증 및 실제 관측으로 12·13번에서 구분함. 이번 작업에서 테스트 재실행·CI dispatch·코드 변경 없음. 미확보 단위별 결과/경고 전수 원인/최종 APK 검증은 기존 한계로 보존하며 제출 준비의 차단 조건으로 삼지 않음.
