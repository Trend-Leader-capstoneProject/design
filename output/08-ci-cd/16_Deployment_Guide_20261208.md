# Trend Leader — 16 배포 가이드

> v1.0 검토용 | 2026-12-08 KST | feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> 비상업 캡스톤 시연 전용. 실제 실행은 승인된 운영 계획과 보호된 도구를 우선하며 본 문서 자체는 배포·DB·공급 승인 아님.
> [15 CI/CD](15_CI_CD_Pipeline_20261208.md) · [01 환경 가이드](../01-development-environment/01_Development_Environment_Guide_20261208.md) · [02 시스템 개략도](../01-development-environment/architecture/02_Architecture_Description.md).

## 1. 환경과 책임

| 영역 | 구성 | 보존/경계 |
| --- | --- | --- |
| GitHub | feature main/dev, Actions, GHCR | 리뷰된 immutable revision, private package, 제한 권한 |
| AWS Lightsail | Ubuntu 24.04 amd64, Docker, Caddy HTTPS | 기존 네트워크/방화벽, 별도 Auth/Reader, DB 및 기존 건강 확인 경로 |
| DB | MariaDB, 영속 Volume | 마지막 Auth revision d3a9f27c6b41, Reader는 제한 SELECT; 실제 최신 revision 별도 확인 |
| 계정 프로필 | Auth의 별도 이미지 Volume | 기존 파일 및 마운트 보존; NoCopy 보호 |
| 공급 Runtime | 별도 보호 Backend 및 Python venv, OS Collector/Writer, systemd, Journal | API image와 분리, Timer/권한/원장/승인 독립 |
| Android | Expo EAS exhibition APK, 기존 패키지·서명 | HTTPS /api, preview 환경, Secret 미포함 |

Auth/Reader는 동일 Backend의 role별 컨테이너이며 별도 독립 제품이 아니다. 12/7 실제 운영 MariaDB 12.3.3 관측은 CI 12.3.2와 구분. 운영 host 주소, SSH/계정 상세, raw GRANT, 파일 경로·credential은 제출용 문서에서 불필요하게 복제하지 않는다.

## 2. 배포 대상 버전 관리

| 대상 | 마지막 확인 증거 | 상태 |
| --- | --- | --- |
| 개발 통합 | 17594a40c535fec197746f87bb604ab183e491bb, #154 merge, [CI success](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) | R20/R1 코드 통합 |
| API 제품 | 0ee1cefae6b775a8181885296de5dca60d0f6b8e, [Release #2](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47068667961) | 12/4 실제 cutover 완료 |
| CD helper | e7fd042c (NoCopy 보완) | 별도 설치/실제 stage/cutover 사용 기록 |
| 공급 Runtime | 17594a40c535fec197746f87bb604ab183e491bb, 345 Backend files | 12/8 R1-04 실제 국소 갱신(24개 변경), 12/7 d5d3fb0 배포 이력 보존 |
| Android | 12/6 실제 APK 동일 목록 조회 사용자 보고 | 정확한 최종 build ID/전체 Acceptance 미확정 |

API, CD helper, 공급 Runtime, APK의 revision을 독립적으로 관리한다. dev 최신이라는 이유로 기존 배포본이 갱신되지 않으며 R1 Runtime 갱신은 12/8 실측 완료, 후속 실제 공급은 별도 승인/검증 대상이다. 상세 근거: [현재 작업 인수인계 (고정 revision)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md).

**최종 동결 재확인 (12/10):** dev 17594a4 유지, 열린 PR #150/#155/#156 확인. 기존 API Release #2와 공급 Runtime을 구분하며 새 배포 없음. 최신 사용자 운영 증거는 PR #156 미통합 인수인계로 별도 취급한다.

## 3. 배포 전 확인

운영 배포와 동일한 경로를 새로운 환경에서 처음부터 재현하는 일반 설치 스크립트가 아니다. 현재 승인된 전시 환경을 재사용한다. 기존 운영 적용 계획의 단계별 결과 및 남은 범위를 먼저 확인하고, 이미 성공한 one-off 작업을 반복하지 않는다.

| 확인 대상 | 기준 |
| --- | --- |
| 코드/이미지 | 승인된 정확 SHA, 동일 SHA 성공 push CI, reviewed manifest digest, OCI source/revision/platform |
| GitHub | 보호 dev, 승인된 release workflow, Environment reviewer 및 enablement 상태, GHCR read/write 분리 |
| 대상 인프라 | 실제 host/컨테이너 ID/DB 신원/네트워크/마운트/디스크 및 메모리, 기존 TLS와 접속 경계 |
| DB/데이터 | 실제 Revision 및 호환성, 최소 GRANT, 보존 검증과 복구 계획. Migration 필요 시 별도 승인 |
| 운영 상태 | 미완료 deployment Journal/lock, 기존 API 및 공급 실행 상태. 미확정이면 HOLD |
| 모바일 | 승인된 EAS project/account, 기존 signing identity, preview HTTPS Base URL, 최종 앱 기준 |

Migration은 [전용 Alembic 연결 계약](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/alembic/env.py)과 [운영 Migration Guard](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/scripts/migration_guard.py)를 따르며 기존 승인 없이 APPLY를 우회하지 않는다. [04 DDL](../02-database/04_DB_Schema_Description_20261208.md)은 제출용 논리 구조이며 실제 운영에 적용하는 SQL이 아니다. DB/GRANT/데이터 전환은 API 교체 범위 밖이다.

## 4. Backend API 발행 및 반자동 배포 절차

### 4.1 Release 준비

1. 기능 PR 검토 및 사용자 승인으로 dev 통합, 정확한 merged SHA push CI 확인.
2. 별도 이미지 발행 승인 후 15번 release workflow의 revision/ci_run_id 입력, 보호 ref/Environment/enablement 및 검증을 통과한다.
3. GitHub-hosted runner에서 backend 빌드·검증·GHCR 발행 및 release-v1 증거 확보. GHCR 발행 성공은 서버 실행 승인이 아니다.
4. 별도 승인된 Lightsail 운영자가 기존 읽기 전용 package credential을 임시 인증 context에서 사용하여 exact manifest digest를 확인·pull한다. 인증값이나 실제 로그인 명령을 이 문서에 복제하지 않는다. pull 후 임시 인증 정리.

### 4.2 서버 사전검사 및 적용

[CD 승인 계약/기존 증거](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/tools/exhibition_cd/README.md) 및 [보호된 운영 helper](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/tools/exhibition_cd/operator_service.py) 기준.

| 단계 | 절차 및 완료 조건 |
| --- | --- |
| Check | 실제 보호된 release/baseline/승인 참조, exact image/store/role/config/DB/권한/HTTP 및 보존 상태 확인. read-only |
| Stage | 별도 승인된 stage probe에서 Auth/Reader stopped container configuration 일치, image identity/NoCopy 검증 |
| Cutover | 운영자 별도 승인, 독점 lock, 보호 record 및 durable Journal, 이전 container 보존, 두 역할 순차 교체 |
| Verify | 실제 신규 role ID, internal readiness, 공개 HTTPS categories/trends 및 익명 personalized 401, DB 및 보존 조건 |
| 완료 | Journal COMPLETED, 이전 container 보존, evidence 연결. 새 baseline 자동 승격/cleanup 없음 |

첫 rollout 대상의 exact legacy baseline 제약을 갖는 helper이므로 새로운 release에 그대로 재사용 가능하다고 가정하지 않는다. 현재 보호된 실행본/호환성/승인 재검증 후에만 운영 절차 재정의 가능. runtime Image ID는 Docker store에 따라 manifest/config digest와 의미가 다르며 exact repo digest 및 label/platform을 확인한다. 미확정 ID 또는 예상 외 mount/config는 HOLD.

### 4.3 장애·복구

연결 불가와 remote 실행 미확정은 구분한다. SSH/transport 결과만으로 미실행을 가정하거나 동일 apply를 재실행하지 않는다. Journal/실제 container identity 및 상태를 읽기 전용으로 확인하고 별도 승인된 recovery/rollback 계획 수립. 보존된 이전 container를 immutable ID로 식별하되, 이전 정책의 Explore 노출 위험 등 기존 guard를 유지한다. DB·공급 원장 과거 복원, volume 삭제, 임의 downgrade/stamp, 전체 prune, 권한 확대 금지. 실제 운영 rollback 성공은 미검증. profile volume metadata 보존과 모든 파일 내용 보존은 구분한다.

## 5. 실제 CD-01~11 운영 증거

다음은 Current Work의 사용자 실행 결과를 요약한 것이며 이번에 SSH로 재실측한 값이 아니다. 시간은 KST 기준으로 표현한다.

| 단계 | 기존 실측/완료 기록 | 판정 범위 |
| --- | --- | --- |
| CD-01~03 | 기존 API/환경 읽기 점검, 승인 계약, CD helper 개발 및 격리 검증 | 설계/코드/시험 |
| CD-04 | GHCR 읽기 인증·Release #2, 보호 helper 설치, 12/4 stage probe PASS 및 stage-only cleanup PASS | 실제 발행 및 배포 전 준비 |
| CD-05 | 12/4 14:01:37 CUTOVER_COMPLETED, FINAL_VERIFY_PASS, Journal seq8 | 실제 API 교체, 기존 container 보존 |
| CD-06 | 12/4 14:28 Auth/Reader HEALTH_READY_PASS, anonymous personalized 401, 당시 3개 stored/visible | 실제 API 검증 일부 |
| CD-07 | 12/4 공급 Runtime/service 전환 검증, service 14/14 계약 PASS | 기존 제품 공급 준비, 실제 공급 성공 아님 |
| CD-08 | 실제 당시 최소권한/역할별 credential 13/13 검사, Writer session PASS | 당시 Explore 권한 계약, 이후 R20 전환으로 변경 |
| CD-09 | WSL 승인 철회/종료 및 기존 기록 보존 | WSL/Lightsail 동시 실행 금지 |
| CD-10 | 후속 Profile/State 독립 발급, 기존 예약·Journal 보존 | 발급만, 공급 요청 아님 |
| CD-11 | 12/5 02:57:26 CD11_ELIGIBLE_NO_REQUESTS, service14/14, credential13/13, provider_requests0/trend_dml0 | 기존 운영 준비 완료, Timer disabled, 공급 실행 미승인 |

CD-11 당시 Endpoint Guard 보호/구문 확인과 실제 실행은 구분. 12/6 17:24 KST에 실제 저장/노출3 및 APK 동일 조회 사용자 보고가 있으나 현재 유효 개수나 전체 Acceptance가 아니다. 초기 계획의 30개/6분야 목표 달성을 주장하지 않는다. 상세 근거: [현재 작업 인수인계 (고정 revision)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md).

## 6. 공급 Runtime 배포 및 R20 최신 운영 상태

CD-07 이전 제품의 성공 증거를 R20의 실제 공급 성공으로 바꾸어 해석하지 않는다. R20은 API 제품과 분리된 Runtime으로 전환했다. 기존 승인 범위의 실행만 기록하며 신규 공급 요청·자동 활성화 절차를 제공하지 않는다.

| 단계 | 실제 사용자 보고 / 원격 코드 증거 | 결과 |
| --- | --- | --- |
| R20-OPS-03 | 12/7 13:47:36 R20_RUNTIME_PREFLIGHT_PASS_NO_CHANGES | 실제 사전검사 성공, 기존 SSH timeout 후 회복 |
| R20-OPS-05 | 12/7 14:09:22 R20_RUNTIME_DEPLOYMENT_PASS_NO_REQUESTS, 309→345 backend files, 두 role 의존성/import 검사 성공 | 실제 Runtime 교체 완료, API Release #2 보존; DB/API 전체 재검증 아님 |
| R20-OPS-06 | 12/7 17:09:05 R20_OPS06E_TRANSITION_PASS_NO_REQUESTS, 9/9, 실제 R20 최소 GRANT/session, 5 Root/30 active pair, 기존 기록 보존 | 실제 전환 검사 완료, 활성화 승인 아님 |
| R20-OPS-07 | 12/7 17:21:17 R20_OPS07_ISSUED_NO_REQUESTS, 3/3 | 독립 예산 발급·봉인, 요청0 |
| R20-OPS-08 | 12/8 12:21:27 최초 비게시 Probe, 외부 요청1, raw149, selected0, EMPTY/R20_NO_ELIGIBLE_CANDIDATE, ordinal1 HOLD | 공급원 연결/관측 성공, 적격성 미통과, Writer 생략 |
| R20-R1 | #154 통합, dev 17594a4, CI #47988821396 success | 개정 정책/코드 통합 |
| R1-04 | 12/8 16:01:28 Runtime 17594a4, 4/4 보호 검사 PASS, 요청/DML/GRANT/예산/승인 변경0 | 실제 Runtime 갱신 완료, API Release #2 보존 |
| R1-05 | 12/9 14:05:35 ordinal2 비게시 Probe, raw176/selected0, Collector1/Writer0/DML0, 보호 검사3/3 PASS | EMPTY/적격성 미달, 신규 공급 없음 |

OPS-08은 사용자 제공 일부 JSON이 잘려 최상위 최종 status, trend_dml 및 slot_disabled 등 suffix 미확보. 제품 설계상 probe 저장 없음과 실제 전체 출력 증거를 구분한다. 기존 보호 예산/승인/Journal 보존, 같은 ordinal 재실행/환급 금지, R1 ordinal2는 별도 승인 아래 실행 완료; 후속 ordinal 및 실제 공급은 별도 결정·승인 필요. 기존 Timer를 활성화하거나 현재 적격 공급 성공을 보장하지 않는다. 상세 원본 [현재 작업 인수인계 (고정 revision)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md); [게시 운영 정책](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/operations/trend-publication/README.md).

[10 통합 현황](../05-integration/10_System_Integration_Status.md)·[13 시스템 테스트](../06-testing/13_System_Test_Report.md)와 동일 증거를 사용한다. [PR #156 고정 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md)의 사용자 실측(아직 dev 미통합) 기준, 12/8 R1-04 Runtime 17594a4 갱신 및 보호 검사 4/4 PASS, 12/9 14:05:35 R1-05 ordinal2 비게시 Probe 완료(보호 검사 3/3 PASS, raw176/selected0, EMPTY, Collector1/Writer0/DML0/GRANT0). 기존 Slot6·Journal 보존, ordinal2/예약4/IDLE/slot disabled/pending 없음. 신규 공급 미실행, 실행 후 실제 잔액 미확인. 현재 운영 상태를 새로 실측한 것은 아니다.

[12/9 평가 직전 사용자 실측 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/310fb14558ef6e2e168f46b0203c33fdb9068717/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): 21:05:28 KST 수동 검토 콘텐츠 9건/27 INSERT 반입 완료(EXHIBITION_CURATED_APPEND_COMMITTED, manual_content=true, automatic_supply=false, api_verified=false). 신규 제품/공급원 개발 동결 및 평가 시 무인 자동 공급 활성화 불요로 사용자 결정. 반입 당시 기존3건 유효 전제 총12건/6분야 각2 예상 및 전체 API readback 미확인으로 기록됨. 12/10 사용자 추가 직접 검증 보고(채팅; PR #156 기존 고정 인수인계 이후): 전체 API 12건 노출 및 설치 APK 맞춤 목록 표시 확인 완료. 시연 정보 품질 양호(사용자 정성 평가), 썸네일은 기본 카테고리 이미지 사용. WSL·Lightsail 스케줄러 동작과 기존 정보 등록·갱신 정상 확인, 검색 API 사용량 제한으로 중지했으며 트렌드 적합성이 낮은 정보는 APK 시연 노출에서 제외함. R20 기반·설정 구축과 신규 자동 공급 미실행은 구분하며 수동 반입9건을 자동 공급 실적으로 계산하지 않음. 원본 HTTP 전문·APK build·스케줄러 실행 로그·분야별 필터/원문 이동·전수 Acceptance는 별도 미확보임. 사용자 앱 화면의 삼성 월렛·에이피 뷰티 카드 일부 관측(삼성 월렛 세부분류·업데이트·원문 보기 표시; 실제 링크 이동 미확인). 수동 콘텐츠는 자동 공급 실적이 아니며 평가 후 별도 승인된 정리 대상이다.

R2 후보 조사 결과: Shopping 비게시 3회 후보0, 관광음식 API 직접 명칭 일치 없음, FOOD Catalog 존재·분류 근거 한정 조건부 채택/운영 Binding0, TVmaze 후순위. Apple Feed 및 TMDB 조건부 HOLD. 공급원 확장/Resolver 개발은 평가 전 동결. 동일 R20 Probe 재실행 및 Timer 활성화는 요구하지 않는다. R1 실행 직후 잔액 미확인은 역사적 사실이며 이후 별도 Dashboard 관측과 구분한다.

평가 직전 기존 APK·서버 유지. 수동 반입 재실행, 신규 배포·공급 호출, 권한·TTL 변경을 요구하지 않는다.

### 6.1 FINAL-DATA-06 최종 동결 (2026-12-10)

[최종 동결 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): 보강 전 read-only preflight PASS, categories44/trends12/sources12/maps12, db_writes0. 이전 API 12건 사용자 확인과 구분된 DB 실측이다. 신규12건/36 INSERT 승인 후 Godot 4.8 RC 3 공개(공식 아이콘·CC BY 4.0 귀속) 및 Python 3.15.3 공개(카테고리 fallback) 카드 표시 확인. 최종 COMMITTED JSON·신규 ID 목록·전체 API readback 미제공으로 24건/6분야 각4는 예상치이다. 수동 반입은 신규 자동 공급 성공이 아니다. 평가 일정 12/11, 제품/APK/서버/기존 데이터 유지, Timer 비활성, 추가 공급·재배포·재반입·기존 썸네일 UPDATE 금지. 기존 로그 또는 별도 승인된 읽기 전용 확인만으로 증거 보완 가능하며 제출 작업 차단 조건이 아니다.

## 7. Android APK 배포

원본: [eas.json](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/frontend/eas.json), [app.json](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/frontend/app.json), [API Base URL 설정](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/frontend/src/app/config/apiConfig.ts). exhibition 프로필은 developmentClient=false, distribution=internal, environment=preview, android.buildType=apk. 패키지 com.trendleader.capstone, 기존 EAS project 및 signing identity 유지. EAS preview의 EXPO_PUBLIC_API_BASE_URL에는 승인된 https://<approved-domain>/api 사용. EXPO_PUBLIC_*는 번들에 포함될 수 있으므로 서버 Secret 금지.

최신 dev의 eas.json, app.json 및 apiConfig.ts 직접 재확인. 배포 빌드는 명시적인 EXPO_PUBLIC_API_BASE_URL 필수이며 개발 서버 host 추론에 의존하지 않는다. 실제 preview 환경값 및 최종 build ID는 별도 미확인. 아래 명령은 현재 동결로 실행하지 않는다.

최종 APK를 새로 빌드해야 한다는 별도 승인과 정확한 Frontend revision/기존 EAS 환경 확인 이후, 기존 Windows checkout의 frontend 디렉터리에서 사용하는 명령(기존 승인된 EAS CLI 필요):

~~~powershell
git status -sb
git rev-parse HEAD
npm ci
npm run typecheck
npm test -- --runInBand
eas build --platform android --profile exhibition
~~~

빌드 실행 자체는 이번 문서 작성에서 미수행. 기존 성공 APK가 범위에 맞으면 재빌드 불필요. EAS 빌드 결과 링크/ID, commit/tree, 앱 version/build, 설치 기기, 대상 API revision 및 실제 실기기 검증 결과를 기록. 내부 APK 다운로드·설치는 승인된 팀원/기기 범위만. Play Store 공개 배포 아님. signing credential을 새로 만들거나 기존 것을 덮어쓰지 않는다.

최종 Acceptance: 13번 U01~U08 사용자 흐름 및 O06 동일 데이터 API→APK/원문 확인. 기존 조회3개와 수동 반입 후 카드 일부 관측을 최종 설치 앱 전수 검증과 구분한다. O05 자동 공급은 이번 평가에서 동결된 별도 기술 목표로 보존한다.

## 8. 배포 후 확인 및 운영 종료

| 확인 항목 | 기대 |
| --- | --- |
| HTTPS /api/health 및 readiness | 실제 role 검사와 공개 endpoint 구분 |
| 비로그인 전체 목록/카테고리 | 계약 일치, HIDDEN 제외 및 TTL 유지 |
| 비로그인 personalized | 401 |
| DB/기존 데이터 | 승인된 read-only 보존 증거, schema/role 일치 |
| 실제 Android | 인증, 관심사, 조회, 출처, 계정/설정의 대상 범위 |
| 공급 | 별도 승인, 이전 기록·예산·권리 유지; HOLD/EMPTY도 결과로 기록 |

오류 진단: 502/TLS는 proxy/주소/인증서, 401/403은 인증/권한, 503은 readiness/maintenance, DB 1045는 인증 대상, 1146/1054는 schema revision, APK만 실패하면 Base URL/build/session을 우선 확인한다. 임의 변경보다 실제 최초 실패 계층 확인. 재평가 종료 또는 늦어도 12/15 23:59 KST까지의 기존 승인 ceiling 유지; 종료 후 연장/공급/삭제는 자동 수행하지 않는다.

**최종 동결 이후:** 평가 후 수동 콘텐츠 정리는 정확한 대상 확인과 별도 승인 필요. 자동 TTL 없음. 운영 승인 만료와 서버/데이터 정리는 별개이며 무단 삭제 또는 승인 자동 연장 금지.

## 9. 원본 및 검증 한계

[로컬·Lightsail 환경 가이드](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/onboarding/Trend_Leader_Local_and_Lightsail_Environment_Guide.md) · [CD 승인 계약](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/tools/exhibition_cd/README.md) · [Release Workflow](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/.github/workflows/exhibition-release.yml) · [현재 작업 인수인계 (고정 revision)](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md). 기존 one-off helper/실측 파일은 승인된 관리 경로에서만 사용하고 제출용 저장소에 운영 자격증명이나 원본 운영 데이터 복제 금지.

이번 작업은 실제 코드/CI/기존 사용자 실행 기록을 바탕으로 작성한 배포 가이드이다. SSH, Docker, GHCR, EAS, DB, 외부 공급 요청, 실제 새 deployment/rollback/설정 변경은 수행하지 않았다. B-2 직접 자동 배포, R1 신규 공급, 최신 APK 전체 Acceptance, 실제 전체 데이터·프로필 파일 보존 전수 확인은 미완료 또는 별도 검증. 실제 운영은 이 문서가 아니라 최신 승인된 절차를 따른다.
