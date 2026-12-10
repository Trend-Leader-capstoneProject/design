# Trend Leader — 14 버그·이슈 리포트

> v1.0 검토용 | 2026-12-08 KST | feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> 개발 과정의 대표 13개 사례. 실제 재현·관측, 정적/합성 위험 검증, 원인 미확정 운영 장애를 구분한다.
> [03 협업 이력](../01-development-environment/03_Git_Repository_Collaboration_20261208.md) · [07 핵심 로직](../03-backend/07_Core_Business_Logic_20261208.md) · [15 CI/CD](../08-ci-cd/15_CI_CD_Pipeline_20261208.md) · [16 배포](../08-ci-cd/16_Deployment_Guide_20261208.md)

## 1. 범위 및 판정

| ID | 영역 | 이슈 | 현재 확인 범위 |
| --- | --- | --- | --- |
| I01 | DB 설계 | 카테고리 표시명 UNIQUE 충돌 | 해결 |
| I02 | 동시성 | MariaDB ER_CHECKREAD 1020 | 해결 |
| I03 | 인증 | Stale 401 및 Refresh 경쟁 | 방어 검증 |
| I04 | 형상관리 | 의도하지 않은 dev Push | 해결 |
| I05 | Migration | 잘못된 DB 대상·미승인 적용 위험 | 방어 검증 |
| I06 | 배포 | Docker Image Identity 불일치 | 해결 |
| I07 | 데이터 보존 | Profile Volume NoCopy 미확인 | 해결 |
| I08 | 의존성 | OpenTelemetry 호환성 오류 | 해결 |
| I09 | CI | pytest 모듈 Import 실패 | 해결 |
| I10 | 외부 공급원 | Wikidata MAXLAG | 보류 |
| I11 | 공급 품질 | R20 적격 후보 부족 | 개선·검증 중 |
| I12 | 저장 무결성 | Commit 결과 미확정 | 방어 검증 |
| I13 | 운영 상태 | Godot Scheduler pending | 상태 복구·원인 미확정 |

해결 7개, 방어 검증 3개, 보류 1개, 개선·검증 중 1개, 상태 복구·원인 미확정 1개. 이는 선택한 사례의 분류이며 전체 결함 해결률이 아니다. 해결은 기록된 특정 실패/원인에 대한 대응 완료를 의미하고 모든 후속 운영 조건의 완전 무결성을 보장하지 않는다. 재현 절차는 당시 상황의 설명이며 운영 DB/서비스/외부 API에 다시 실행하라는 지시가 아니다.

## 2. 사례별 분석

### I01. 카테고리 표시명 전역 UNIQUE 충돌 — 해결

- 재현 조건/증상: 서로 다른 부모 아래 음식 > 기타, 게임 > 기타처럼 동일 표시명을 등록하는 경우 초기 categories.category_name 전역 UNIQUE와 충돌. Taxonomy 확정안 v1.0.1에 문제 및 정책 개정 기록.
- 원인: 표시명을 전역 식별자로 간주한 초기 제약이 계층 분류 의미와 맞지 않음. Root 식별은 category_code, Child는 부모 ID와 이름으로 구분해야 함.
- 해결: a4d7c9e21f3b Migration으로 전역 UNIQUE 제거, (parent_id, category_name) 비유니크 조회 Index 추가. Seed에서 동일 부모 이름 중복/모호한 기존 상태를 거부하고 rollback. DB 복합 UNIQUE로 강제한 것은 아니다.
- 검증: PR #72의 사용자 실제 MariaDB 기록: Root6/Child38/총44개, 기존 Root ID 보존 및 Seed 재실행 후 동일44개, API 회귀 확인, Backend216 PASS. 최신 모델/DDL과 Seed 시험 유지.
- 한계: 임의 직접 SQL 쓰기까지 같은 부모 중복을 DB가 막는다는 의미는 아님. 초기 오류 원문 로그는 미확보.
- 근거: [Taxonomy 확정안](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/designs-feature/%EA%B4%80%EC%8B%AC%EC%82%AC%20%EB%B6%84%EB%A5%98/Trend_Leader_%EC%B9%B4%ED%85%8C%EA%B3%A0%EB%A6%AC_Taxonomy_%EB%B0%8F_%ED%8A%B8%EB%A0%8C%EB%93%9C_%EB%A7%A4%ED%95%91_%EC%84%A4%EA%B3%84_%ED%99%95%EC%A0%95%EC%95%88_v1.0.1.md), [Migration](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/alembic/versions/a4d7c9e21f3b_relax_category_name_uniqueness.py), [PR #72](https://github.com/Trend-Leader-capstoneProject/feature/pull/72), [Seed 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/db/test_category_master_seed.py).

### I02. 관심사 수정 MariaDB ER_CHECKREAD — 해결

- 재현 환경: 2026-08-30 원본 분석 보고서의 SQLAlchemy 2.0.51, MariaDB 12.3.2, InnoDB, REPEATABLE-READ, innodb_snapshot_isolation=ON. 독립 Transaction B가 일반 SELECT로 snapshot 형성, A가 관심사 lock 및 수정, B가 FOR UPDATE로 대기, A commit 뒤 B에 1020 ER_CHECKREAD 발생.
- 관측: "Record has changed since last read in table 'user_interest_categories'; try restarting transaction". Lock 자체는 동작했으나 B의 기존 read view와 변경 row가 충돌. 혼합 집합을 방지하기 위한 기존 설계의 자동 최신 읽기 가정이 성립하지 않음.
- 해결: DB 전역 격리 설정을 바꾸지 않고 FOR UPDATE 유지 + 정확한 오류 1020에 한한 전체 Use Case rollback/retry. 최신 InterestService.MAX_UPDATE_ATTEMPTS=3(최초1+최대2 retry). 카테고리 조회/검증과 diff부터 다시 계산. 그 외 오류는 전파.
- 실제 Probe: 초기 {10,11}, A {10,12}, B {11,12}; A commit → B 1020 → rollback → 새 Transaction에서 {10,12} → B commit → 최종 {11,12}. 원본 보고서는 당시 retry 횟수 미확정, 이후 실제 코드에서 3회로 확정.
- 회귀: test_update_interests_retries_er_checkread_and_preserves_last_writer_set 및 save failure rollback 시험. 최신 CI success. 무제한 동시 요청에서 모든 retry가 성공한다고 주장하지 않음.
- 근거: [원본 실제 Probe 보고서](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/docs/issues/Trend_Leader_%EA%B4%80%EC%8B%AC%EC%82%AC_%EC%88%98%EC%A0%95_MariaDB_%EB%8F%99%EC%8B%9C%EC%84%B1_%EC%9D%B4%EC%8A%88_%EB%B6%84%EC%84%9D_%EB%B3%B4%EA%B3%A0%EC%84%9C_v1.0.md), [Service](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/services/interest_service.py), [DB 회귀](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/services/test_interest_service_integration.py).

### I03. Stale 401 및 Refresh 경쟁 — 방어 검증

- 위험 재현 조건: 이전 Access Token 요청의 응답이 새 로그인/갱신 후 늦게 401로 도착하거나, 여러 보호 요청이 동시에 만료되어 refresh를 각각 실행하는 경우. 실제 사용자 장애 로그 대신 현재 회귀 시험에서 재현한 경쟁 조건으로 분류.
- 원인: 비동기 응답 순서와 현재 인증 묶음이 일치하지 않는 경우, 무조건 로그아웃/중복 rotation 시 새 세션을 잘못 종료할 위험.
- 해결: 현재 인증 상태와 요청 묶음 비교, 공유 refresh, 만료 요청 1회 재시도, 이전 401이 새 토큰을 종료하지 않도록 처리. 교체 응답 유실 시 이전 Refresh 자동 재전송 금지. 서버 미적용 확인 503은 사용자 재시도 대기.
- 검증: apiClientAuthPolicy.test.ts의 이전 토큰 늦은 401/공유 refresh/응답 유실/503/저장 실패 등 합성 시험; 최신 Frontend CI success. 모든 네트워크·실기기 경쟁 상황의 실측은 아님.
- 근거: [인증 경쟁 회귀 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/frontend/__test__/auth/apiClientAuthPolicy.test.ts), [SessionService](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/services/session_service.py), [07 BL01](../03-backend/07_Core_Business_Logic_20261208.md).

### I04. 의도하지 않은 dev Push — 해결(복구 범위)

- 관측: 2026-11-14 의도하지 않은 B-2 preflight 변경 commit 75cdba73a07304177b36f54b70ef3115cea8dd5f이 dev에 반영된 이력.
- 원인: 대상 ref 선택 오류로 보고된 사건. 정확한 로컬 명령/도구 내부 원인까지 원격 기록만으로 확정하지 않는다.
- 해결: PR #102 Revert로 변경을 보존하며 복구하고 PR #103 정상 검토된 변경 병합. Force Push로 이력을 제거하지 않음.
- 검증: 두 PR merged 상태, 후속 dev merge 0a731da 및 PR 이력 확인. 현재 dev/main 보호 상태 및 GitHub Write Safety 정책에 따라 exact HEAD/대상 branch/context/lease 검증 및 최종 merge 승인. 기존 로컬 삭제 branch 복원 불필요.
- 근거: [PR #102](https://github.com/Trend-Leader-capstoneProject/feature/pull/102), [PR #103](https://github.com/Trend-Leader-capstoneProject/feature/pull/103), [03 Git 협업 자료](../01-development-environment/03_Git_Repository_Collaboration_20261208.md).

### I05. Migration 대상 및 미승인 적용 위험 — 방어 검증

- 재현 조건: 운영 대상/권한/schema revision을 확인하지 않고 migration apply를 요청하거나 잘못된 CLI 인자를 전달. 실제 잘못된 운영 DDL 발생으로 기록하지 않음.
- 원인: 개발/시험/운영 설정 및 migration 권한 경계의 혼동 가능성.
- 대응: migration_guard apply MODE_NOT_ENABLED, 승인된 실제 대상 검증 및 별도 운영 절차. CLI에서 잘못된 입력을 fail closed하고 민감 정보 및 내부 예외 노출을 제한. 현재 논리 DDL 산출물은 실제 운영 적용용이 아님.
- 검증: test_migration_guard.py의 apply 차단, 민감 인자/환경 비노출, network/subprocess 미사용, preflight pipeline 및 예외 검증. 최신 CI success. 승인된 신규 운영 apply를 직접 시험하지 않음.
- 근거: [Guard](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/scripts/migration_guard.py), [Guard 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/core/test_migration_guard.py), [04 DDL](../02-database/04_DB_Schema_Description_20261208.md), [Current Work (고정 dev)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md).

### I06. Docker Image Identity 불일치 — 해결

- 실제 관측: Release #2의 image_id는 published config digest였으나 Lightsail Docker 29.9.3 overlayfs containerd image store는 실제 Image ID로 manifest digest를 보고. Digest pull 및 provenance 확인 성공에도 기존 identity 비교와 불일치.
- 원인: 동일 이미지의 config digest와 manifest digest, 실제 store별 runtime ID를 하나의 식별자로 취급한 계약.
- 해결: release-v1 원본/제품 이미지 유지, 지원 store의 RuntimeIdentity를 분리하고 immutable repo ref 및 실제 runtime ID, label/platform을 대조. 미지원 store/불일치는 HOLD.
- 검증: PR #146 격리 CD unittest118/118(111+7), [CI #47236689580](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47236689580) success. 이후 실제 helper/Stage 및 API Cutover 성공 기록. signed attestation 또는 모든 storage mode 지원은 아님.
- 근거: [PR #146](https://github.com/Trend-Leader-capstoneProject/feature/pull/146), [Current Work (고정 dev)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md), [15 CI/CD](../08-ci-cd/15_CI_CD_Pipeline_20261208.md).

### I07. Profile Volume NoCopy 미확인 — 해결(배포 보호 범위)

- 실제 관측: 12/4 01:43:16 UTC Stage Probe HOLD AUTH_VOLUME_NOCOPY_UNPROVEN, create_attempted=false/intent_recorded=false, stages 없음.
- 원인: 새 Auth 후보의 기존 structured volume mount에 copy 방지 조건이 명시되지 않아 기존 profile 데이터 보존을 사전에 증명하지 못함. 실제 데이터 유실 사건이 아님.
- 해결: 신규 Auth 후보에만 VolumeOptions.NoCopy=true, retained legacy/Reader 및 기존 volume 유지. 공유 expected-host-config 계약, 기존 local volume 및 image volume 대상 확인, 불명확한 mount HOLD.
- 검증: PR #147 CD125/125(118+7), [CI #47251755117](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47251755117) success. 12/4 04:39:50 UTC STAGE_PROBE_PASS 및 NoCopy 확인, 04:45:50 STAGE_CLEANUP_PASS, 05:01:37 CUTOVER_COMPLETED / FINAL_VERIFY_PASS (Journal seq8). 기존 데이터 및 volume metadata 보존 기록.
- 한계: 모든 프로필 파일 내용 전수 보존/실제 rollback 실행은 별도 미검증.
- 근거: [PR #147](https://github.com/Trend-Leader-capstoneProject/feature/pull/147), [Stage 계약](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/tools/exhibition_cd/staging_contract.py), [회귀 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/tools/exhibition_cd/test_staging_contract.py), [Current Work (고정 dev)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md).

### I08. OpenTelemetry API 1.46.0 호환성 — 해결

- 실제 CI 실패: 2026-12-05 문서 PR #148 [CI #47393040630](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47393040630) failure, Backend128 failed/2347 passed/1 skipped. FastAPI 0.165.1 telemetry get_logger TypeError.
- 원인: FastAPI 호출은 positional optional arguments를 사용하지만 OpenTelemetry API 1.46.0의 해당 signature가 keyword-only로 바뀐 호환성 문제(PR #149 분석).
- 해결: shared backend requirements에서 1.46.0만 제외(opentelemetry-api!=1.46.0), 불필요한 전체 downgrade나 테스트 범위 축소 없음. 1.46.1에서 positional 호환 복구 기록.
- 검증: [CI #47475183301](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47475183301) success, 동일 FastAPI0.165.1, OTel API/SDK1.46.1, Backend2475 passed/1 skipped/43 warnings. PR #149 dev 병합. 제품 Release #2 재빌드/재배포 없음.
- 한계: 전체 dependency lock 및 미래 버전 조합의 호환성은 별도 과제.
- 근거: [PR #149](https://github.com/Trend-Leader-capstoneProject/feature/pull/149), [현재 requirements](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/requirements.txt), [Current Work (고정 dev)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md).

### I09. pytest 모듈 Import 실패 — 해결

- 실제 CI 실패: R20 C/D 신규 시험 작성 후 b2b41be [CI #47655191928](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47655191928) Backend 수집 실패 ModuleNotFoundError: test_interest_batch_v2. Ruff/Frontend/S0/S1 성공.
- 원인: 신규 test 파일에서 다른 test 모듈을 직접 import하여 실제 importlib 수집 환경에 의존한 fixture 공유.
- 해결: 해당 시험의 자체 fixture로 국소 변경(2f4446b). Python 환경이나 pytest 수집 정책을 우회하지 않음.
- 검증: importlib 동일 모드 173 PASS, Preview 만료 보호 추가 후 174 PASS(격리 실제 파일/합성 callback), [CI #47655706953](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47655706953) success. 최신 dev CI 유지. 별도 실환경 공급 성공을 의미하지 않음.
- 근거: [Current Work (고정 dev)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md), [batch 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_interest_batch_v2.py), [cycle 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_r20_supply_cycle.py).

### I10. Wikidata MAXLAG — 보류

- 실제 관측: 12/6 R17-05/06 사용자 비게시 probe 모두 첫 Collector REVERSE_LOOKUP HTTP1, WIKIDATA_MAXLAG / HOLD_NO_SUPPLY / exit2.
- 원인 범위: 공급원 maxlag 응답에 따른 제어된 중단. 원격 서버 내부 부하 원인 및 후보별 적격성은 미확정.
- 대응: Retry deadline 보존, 동일 검사 반복 중단, A-3 선예약 소비 및 B-3 Slot6 보존. R17 #150 draft, 별도 공급 전략 R20 추진.
- 검증: 사용자 보고에서 요청 제한 및 HOLD 확인. 공급원 정상화, 새 R17 운영 적용 또는 실제 공급 성공은 확인하지 못함.
- 근거: [Current Work (고정 dev)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md), [PR #150](https://github.com/Trend-Leader-capstoneProject/feature/pull/150).

### I11. R20 공급 적격 후보 부족 — 개선·검증 중

- 실제 관측: 12/8 12:21:27 KST OPS-08 최초 비게시 Probe, 외부 요청1, raw149, selected0, EMPTY/R20_NO_ELIGIBLE_CANDIDATE, ordinal1 HOLD. K1/K2 동일 OUT_OF_SCOPE118, INACTIVE_TREND15, STALE_TREND1, DIRECT_NOT_ELIGIBLE15, 합계149. 적격 preview 없어 Writer 생략. 사용자가 제공한 원본 출력 일부가 잘려 최상위 DML 등 suffix는 확정하지 않음.
- 원인 범위: 실제 응답에서 범위/활성/시간/직접 유형 문맥 정책을 충족한 후보 없음. 검색량이 없거나 API 연결이 실패한 사건이 아니다. 직접 부적격15는 NO_TYPE_CONTEXT15, pending evidence14/제안0; 각 실제 개체의 사실 여부는 미확정.
- 해결 방향: 승인된 R1 개정으로 표현 정규화·카탈로그/충돌 정책 및 진단 보강, 확정 EMPTY/NO_MATCH/429 후 기존 원장을 보존한 fresh ordinal probe를 허용. 명시 HOLD/미확정/partial의 보호 유지. TTL·검증 기준·예산을 임의 완화하거나 후보를 강제 저장하지 않음.
- 코드 검증: #154 통합, 최신 [CI #47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) success. 기존 R1 Final Review에서 명백한 충돌이 모호 keyword에 가려지는 정적 반례도 수정하고 회귀 추가.
- 운영 검증: [PR #156 고정 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md)의 사용자 실측(아직 dev 미통합) 기준, 12/8 R1-04 Runtime 17594a4 갱신 및 보호 검사 4/4 PASS, 12/9 14:05:35 R1-05 ordinal2 비게시 Probe 완료(보호 검사 3/3 PASS, raw176/selected0, EMPTY, Collector1/Writer0/DML0/GRANT0). 기존 Slot6·Journal 보존, ordinal2/예약4/IDLE/slot disabled/pending 없음. 신규 공급 미실행, 실행 후 실제 잔액 미확인. 12/8 ordinal1 raw149/selected0에 이어 두 번째 표본도 적격0이며 표본 시점이 달라 R1 정책 개선 효과를 단정하지 않는다. 운영 적용 성공과 후보 공급 성공 구분.
- 근거: [Current Work (고정 dev)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md), [PR #154](https://github.com/Trend-Leader-capstoneProject/feature/pull/154), [Draft #156 사용자 실측 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/2639f5f9603adc83ad84919b691a537c0cf6224d/docs/prompt/Trend_Leader_Current_Work.md), [07 핵심 로직](../03-backend/07_Core_Business_Logic_20261208.md).

**최종 동결 보완 (2026-12-10):** 원문의 개선·검증 중은 역사적 판정으로 유지한다. 현재 추가 개선 및 신규 공급 실행은 Feature Freeze에 따라 중단 상태이다. 수동 시연 콘텐츠 반입은 공급 적격성 문제의 해결 증거가 아니다. [FINAL-DATA-06 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) 참조.

### I12. DB Commit 결과 미확정 — 방어 검증

- 재현: 실제 격리 MariaDB 시험에서 driver commit 이후 OSError를 주입해 응답 유실 모사. 별도 사례에서 FK1452 오류, Journal finish 실패 주입. 실제 운영 네트워크 장애/host crash를 발생시킨 시험은 아님.
- 원인: DB와 SQLite OperationalJournal은 분산 atomic transaction이 아니어서 commit 및 원장 기록 사이 미확정 구간이 존재.
- 대응: DB rollback 확인 시 ROLLED_BACK, commit 결과 미확정 시 COMMIT_UNKNOWN/HOLD, Journal 갱신 실패 시 STARTED 유지. 기존 미해결 원장에서는 자동 replay 금지. 첫 단건 COMMITTED 후 다음 후보 HOLD 시 확인된 key만 보존하고 나머지 미실행.
- 검증: 인수인계의 실제 격리 DB 시험에서 commit 후 row 존재/COMMIT_UNKNOWN 및 재진입 차단, FK 실패 후 row 부재/ROLLED_BACK, Journal finish 실패 후 STARTED 차단. 최신 R20 MariaDB GRANT/Transaction smoke 성공. 실제 power-loss/host-crash 복구는 미검증.
- 근거: [Current Work (고정 dev)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md), [Writer transaction](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/scripts/run_auto_supply.py), [binding 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_r20_writer_binding.py), [12 통합](../06-testing/12_Integration_Test_Report.md).

### I13. Godot Scheduler pending — 상태 복구·원인 미확정

- 실제 관측: 11/21 10:08:49 KST WSL Writer HOLD 이후 pending=true. 11/22 사용자 조사 Journal quick_check=ok, 해당 Release COMMITTED1, STARTED/COMMIT_UNKNOWN0, DB ACTIVE/source identity 및 중복 SKIP_EXISTING_RELEASE 확인.
- 원인: 최초 HOLD의 정확한 예외 원인은 확인하지 못했다. 현재 DB 연결 및 중복 검사 성공만으로 당시 원인을 단정하지 않음.
- 대응: Timer 중지, 보호 lock과 기존 상태/Journal 확인, 승인된 pending 복구(RECOVERY_PENDING_CLEARED), 기존 백업·쿨다운·Journal·DB·승인 보존.
- 검증/한계: 상태 복구 성공 기록, 당시 Timer 계속 중지 및 자동 운영 E2E 재실증 미완료. 이후 WSL 승인 철회로 현재 Lightsail 공급과 분리. 동일 복구 명령 재실행 또는 일반적 pending 강제 해제 지침 아님.
- 근거: [Current Work (고정 dev)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md), [16 배포](../08-ci-cd/16_Deployment_Guide_20261208.md).

## 3. 재발 방지와 우선순위

| 범주 | 적용된 방어 / 후속 과제 |
| --- | --- |
| 데이터 무결성 | FK/UNIQUE 및 도메인 검증, 실제 DB 동시성 시험, 전체 transaction bounded retry |
| 인증 | 세션 및 generation 비교, single-flight refresh, 늦은 응답 및 commit 불확실성 처리 |
| 형상관리 | exact 대상 ref, 최소 patch, SHA/lease 재확인, PR/CI 및 사용자 통합 승인 |
| 배포 | immutable identity, 보호된 stage/cutover, NoCopy, 이전 runtime/원장 보존 |
| 회귀 | 원인에 맞는 시험 추가, 환경 변경보다 실제 import/의존성 계약 수정 |
| 공급 | 별도 승인 및 예산, 적격성/독립 검증, HOLD와 정상 EMPTY의 의미 구분, 실제 공급량 및 APK 확인 |

현재 우선순위는 평가용 기존 APK의 최소 확인 및 제출 증거 갱신이다. R2 후보 조사 결과: Shopping 비게시 3회 후보0, 관광음식 API 직접 명칭 일치 없음, FOOD Catalog 존재·분류 근거 한정 조건부 채택/운영 Binding0, TVmaze 후순위. Apple Feed 및 TMDB 조건부 HOLD. 공급원 확장/Resolver 개발은 평가 전 동결. 동일 R20 Probe 재실행 및 Timer 활성화는 요구하지 않는다. R1 실행 직후 잔액 미확인은 역사적 사실이며 이후 별도 Dashboard 관측과 구분한다. [12/9 평가 직전 사용자 실측 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/310fb14558ef6e2e168f46b0203c33fdb9068717/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): 21:05:28 KST 수동 검토 콘텐츠 9건/27 INSERT 반입 완료(EXHIBITION_CURATED_APPEND_COMMITTED, manual_content=true, automatic_supply=false, api_verified=false). 신규 제품/공급원 개발 동결 및 평가 시 무인 자동 공급 활성화 불요로 사용자 결정. 반입 당시 기존3건 유효 전제 총12건/6분야 각2 예상 및 전체 API readback 미확인으로 기록됨. 12/10 사용자 추가 직접 검증 보고(채팅; PR #156 기존 고정 인수인계 이후): 전체 API 12건 노출 및 설치 APK 맞춤 목록 표시 확인 완료. 시연 정보 품질 양호(사용자 정성 평가), 썸네일은 기본 카테고리 이미지 사용. WSL·Lightsail 스케줄러 동작과 기존 정보 등록·갱신 정상 확인, 검색 API 사용량 제한으로 중지했으며 트렌드 적합성이 낮은 정보는 APK 시연 노출에서 제외함. R20 기반·설정 구축과 신규 자동 공급 미실행은 구분하며 수동 반입9건을 자동 공급 실적으로 계산하지 않음. 원본 HTTP 전문·APK build·스케줄러 실행 로그·분야별 필터/원문 이동·전수 Acceptance는 별도 미확보임. 사용자 앱 화면의 삼성 월렛·에이피 뷰티 카드 일부 관측(삼성 월렛 세부분류·업데이트·원문 보기 표시; 실제 링크 이동 미확인). 수동 콘텐츠는 자동 공급 실적이 아니며 평가 후 별도 승인된 정리 대상이다. I10은 외부 공급원 문제로 후순위, I13의 역사적 원인 미확정 유지. 전체 의존성 lock과 실제 rollback/파일 전수 확인은 별도 개선 항목이다. 현재 코드 수정이나 운영 실행을 승인하는 문서가 아니다.

### 3.1 최종 동결 및 후속 범위 (2026-12-10)

[FINAL-DATA-06 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): 보강 전 read-only preflight PASS, categories44/trends12/sources12/maps12, db_writes0. 이전 API 12건 사용자 실측과 별도 DB 관측이다. 신규12건/36 INSERT 승인 후 Godot 4.8 RC 3 공개 및 Python 3.15.3 공개 두 신규 카드 실기기 표시 확인. 전체 COMMITTED JSON·신규 ID·API readback 미제공으로 24건/분야별 각4는 예상치이다. 평가 일정 12/11, Feature Freeze에 따라 제품/APK/서버/기존 데이터 유지, Timer 비활성 및 추가 공급·재배포·재반입 금지. I10/I11/I13 기존 상태 상향 판정 없음. 최종 13개 분류 유지. 수동 콘텐츠 추가는 자동 공급 해결 또는 신규 자동 공급 실적에 합산하지 않는다. 평가 후 정리 작업은 별도 승인 대상이다.

## 4. 최종 검증 범위

최신 dev [CI #47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) completed/success(3536 mixed PASS/skip1, R20 standalone smoke 3/3은 별도). 이 수치는 기존 [15 CI/CD](../08-ci-cd/15_CI_CD_Pipeline_20261208.md)의 동일 실행 증거이며 이번 이슈 문서의 신규 시험 수가 아니다. 과거 실패/성공 CI 상태는 원격 실행 기록을 직접 조회하고, 세부 숫자 및 실제 운영 결과는 해당 PR/인수인계의 기존 보고를 인용했다. Draft #156 HEAD 2639f5f9603adc83ad84919b691a537c0cf6224d는 미통합 사용자 보고로 구분했다. 13개 사례 선정 및 판정은 설명용이며 기존 GitHub Issue 번호나 전체 장애 통계가 아니다. 신규 재현·테스트·운영 접속/외부 요청·코드/DB/권한 변경·PR 병합 없음.

최종 동결 시점 dev `17594a4` 유지, 열린 PR #150/#155/#156 확인. 원문의 CI 7개 run(47236689580, 47251755117, 47393040630, 47475183301, 47655191928, 47655706953, 47988821396) 원격 completed/conclusion 재조회 일치: 성공5/실패2. 최신 CI 3개 Job 성공 증거는 기존 09·10번 및 15번에 연결하며 별도 신규 테스트 성공으로 합산하지 않는다. I03의 계정·세션 연동은 [PR #105](https://github.com/Trend-Leader-capstoneProject/feature/pull/105), [PR #113](https://github.com/Trend-Leader-capstoneProject/feature/pull/113) 공동 통합 기여와 관련된 경로로, 기존 인증 경쟁 회귀 증거와 개인 단독 기여를 구분한다. 최종 APK 전수 검증 미확보 유지.
