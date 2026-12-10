# Trend Leader — 13 시스템 테스트 결과서 (기존 증거 + 최종 Acceptance 계획)

> v0.1 검토용 | 2026-12-09 KST | feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> 실행 기준: 10~12월 기존 관측, 최신 dev CI 12/8, 사용자 운영 증거 12/9. 최종 APK 전체 및 R20 신규 공급 E2E 미실행.
> 연계: [10 시스템 통합 현황](../05-integration/10_System_Integration_Status.md), [11 단위](11_Unit_Test_Report.md), [12 통합](12_Integration_Test_Report.md), [09 API 연동](../04-frontend/09_API_연동_요청_응답_결과서_20261206.md).

## 1. 목적 및 판정 기준

실제 Android 사용자 흐름과 실제 서비스 공급 경로의 결과를 시나리오로 관리한다. 10번과 동일 ID 15개를 사용한다. 이 문서는 기존 관측과 앞으로의 Acceptance 명세를 분리한 공통 원본이며 신규 제품 요구사항 또는 실행 승인이 아니다.

역사적 증거 H(과거 한정 PASS), P(부분 관측), A(자동/번들 증거만), N(운영 미실행), F(과거 목표 미달), 실행 완료·적격 미달(Probe 실행과 후보 적격성 분리)은 현재 상태 설명이다. 최신 실행의 최종 판정은 PASS(동일 실행에서 해당 조건 충족), FAIL(실제 실행 후 기대조건 불충족), BLOCKED(선행 조건 또는 별도 승인 미충족), NOT_RUN(미실행), N/A(승인된 범위에서만 제외, 이유 기록)로 기록한다. O02의 과거 PASS는 고정 역사적 기록이고 최종 APK의 PASS가 아니다. H도 새 기준의 전체 Acceptance를 보장하지 않는다.

테스트 단계는 결과 확보를 위한 확인 항목이지 운영 명령이 아니다. 실행 승인·권리·데이터 변경 경계는 최신 기능별 확정안과 Current Work를 우선한다. 테스트용 파괴 동작은 승인된 격리 계정/환경에서만 수행한다. 운영 API/DB에서 장애를 인위 유발하거나 공급 예산을 소비하지 않는다.

## 2. 기존 증거 집계

| 증거 분류 | 수량 |
| --- | ---: |
| 과거 한정 PASS | 5 |
| 부분 관측 | 6 |
| 자동/번들 증거만 | 1 |
| 운영 미실행 | 1 |
| 실행 완료·적격 미달 | 1 |
| 과거 목표 미달 | 1 |
| 합계 | 15 |

과거 한정 PASS 5개는 U03/U04/O01/O02/O03이며 기존 관측의 핵심 범위에서만 해석한다. 최신 전체 시나리오 실행 결과는 미확정. 현재 통과율 또는 시스템 테스트 완료율로 5/15를 사용하지 않는다.

## 3. 공통 시스템 테스트 매트릭스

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

### 3.1 최종 동결 revision 및 공동 통합 기여 (2026-12-10)

최신 dev 17594a4 및 열린 PR #150/#155/#156 유지. 10번의 15개 ID·시나리오·기존 증거 상태·관측 및 11-13_Integrated_Test_Report.md의 원문 표 4개 완전 일치 확인. [PR #105](https://github.com/Trend-Leader-capstoneProject/feature/pull/105), [PR #113](https://github.com/Trend-Leader-capstoneProject/feature/pull/113)의 계정·세션 공동 통합 기여를 U01/U02/U05~U07 관련 경로와 연결한다. 개인 단독 기여 및 최종 APK 전수 Acceptance로 확대하지 않는다. 동일 CI 3개 Job/3개 R20 smoke step 성공 재조회.

## 4. 최종 Acceptance 확인 항목

다음은 최종 Acceptance 확인 계획 및 확보한 운영 관측이다. 과거 한정 PASS/실행 결과를 최종 전체 PASS로 승격하지 않는다. 기존 환경에서 확인한 동작은 유지하고 최신 변경의 영향 및 최종 설치 앱의 결과를 집중 검증한다.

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

U03의 페이지 경계 및 U02/U06/U07의 특수 보안/삭제 예외는 운영 데이터나 계정을 조작해 재현하지 않는다. 해당 격리 증거와 실제 앱 관측을 별도 결과로 유지한다. U04의 정상 빈 상태와 공급 목표 미달을 동일 실패로 보지 않는다.

## 5. R20과 최종 시스템 검증의 경계

- R20-04 및 A04는 코드/격리 검증 완료. 최신 dev CI 2979 Backend + 289 Frontend + S0 116 + S1 152 PASS, skip1; standalone smoke 3/3 및 22 named checkpoints. 11·12와 같은 증거이며 시스템 케이스 수가 아니다.
- 실제 R20 운영 전환·Runtime 갱신 및 ordinal1/2 Probe는 관측 완료. PR #154 dev 통합, #156 실측 기록 Draft. 12/9 ordinal2 EMPTY, raw176/selected0, Collector1/Writer0/DML0, 보호 검사3/3, ordinal2/예약4/IDLE/slot disabled/pending 없음. 실제 supply 미실행, 실행 후 계정 잔액 미확인. 기존 R17 HOLD, Slot6 미실행, WSL 철회, Timer disabled 유지.
- 비게시 Probe 절차·DML0 및 진단의 관측 성공과 공급 적격성은 별개이다. 두 표본의 selected0은 신규 공급 PASS가 아니며 서로 다른 시점의 표본으로 정책 개선 효과를 단정하지 않는다. 후속 실제 공급은 별도 정책 결정과 승인 필요.
- 실제 공급은 동일 실행의 승인된 요청/독립 검증/COMMITTED/Journal/DB readback/API 카드 및 APK 표시·원문 링크를 연결한다. 모든 공급원·6분야를 동시에 활성화한다는 의미가 아니다.
- 기존 P0 무인 6시간 실행/반복 중복 방지 목표 및 과거 제안 목표는 보존한다. 현재 R20은 별도 cycle 승인과 Timer disabled를 유지하므로 이를 무인 자동 실행으로 표기하지 않는다.

[12/9 평가 직전 사용자 실측 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/310fb14558ef6e2e168f46b0203c33fdb9068717/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): 21:05:28 KST 수동 검토 콘텐츠 9건/27 INSERT 반입 완료(EXHIBITION_CURATED_APPEND_COMMITTED, manual_content=true, automatic_supply=false, api_verified=false). 신규 제품/공급원 개발 동결 및 평가 시 무인 자동 공급 활성화 불요로 사용자 결정. 반입 당시 기존3건 유효 전제 총12건/6분야 각2 예상 및 전체 API readback 미확인으로 기록됨. 12/10 사용자 추가 직접 검증 보고(채팅; PR #156 기존 고정 인수인계 이후): 전체 API 12건 노출 및 설치 APK 맞춤 목록 표시 확인 완료. 시연 정보 품질 양호(사용자 정성 평가), 썸네일은 기본 카테고리 이미지 사용. WSL·Lightsail 스케줄러 동작과 기존 정보 등록·갱신 정상 확인, 검색 API 사용량 제한으로 중지했으며 트렌드 적합성이 낮은 정보는 APK 시연 노출에서 제외함. R20 기반·설정 구축과 신규 자동 공급 미실행은 구분하며 수동 반입9건을 자동 공급 실적으로 계산하지 않음. 원본 HTTP 전문·APK build·스케줄러 실행 로그·분야별 필터/원문 이동·전수 Acceptance는 별도 미확보임. 사용자 앱 화면의 삼성 월렛·에이피 뷰티 카드 일부 관측(삼성 월렛 세부분류·업데이트·원문 보기 표시; 실제 링크 이동 미확인). 수동 콘텐츠는 자동 공급 실적이 아니며 평가 후 별도 승인된 정리 대상이다.

R2 후보 조사 결과: Shopping 비게시 3회 후보0, 관광음식 API 직접 명칭 일치 없음, FOOD Catalog 존재·분류 근거 한정 조건부 채택/운영 Binding0, TVmaze 후순위. Apple Feed 및 TMDB 조건부 HOLD. 공급원 확장/Resolver 개발은 평가 전 동결. 동일 R20 Probe 재실행 및 Timer 활성화는 요구하지 않는다. R1 실행 직후 잔액 미확인은 역사적 사실이며 이후 별도 Dashboard 관측과 구분한다.

수동 반입 보완을 과거 공급 목표 미달의 소급 PASS로 바꾸지 않는다. 최종 APK 전체 결과와 현재 품질 분모는 미확정이다.

### 5.1 FINAL-DATA-06 최종 동결 및 실제 앱 표시 (2026-12-10)

[최종 동결 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): read-only preflight PASS, categories44/trends12/sources12/maps12, db_writes0. 기존 API 12건 사용자 보고와 별도 DB 관측이다. 신규12건/36 INSERT 승인 후 Godot 4.8 RC 3 공개(공식 아이콘 및 Andrea Calabró · CC BY 4.0 귀속), Python 3.15.3 공개(카테고리 fallback) 두 신규 카드 표시 확인. 최종 COMMITTED JSON·신규 ID·전체 API readback 미확보로 전체24건/6분야 각4는 예상치이다. FINAL-DATA-06 격리 SQLite/대역26 PASS는 별도 기록이며 제품 CI 및 실제 MariaDB smoke에 합산하지 않는다. U04/O06 부분 관측 보완이며 역사적 분류·최종 Acceptance 판정 상향 없음. 평가 12/11, 제품/APK/서버/기존 데이터 유지, Timer 비활성, 추가 공급·재배포·재반입 금지. 수동 반입을 신규 자동 공급 성공으로 계산하지 않는다.

## 6. 최종 품질·결과 증거 양식

O06의 현재 기준은 2차 시연 유효 고유 비DEMO 6분야 각1(권장2), 기존30 목표는 별도 역사적 기준. Explore Q2+ 권장50%/Q3 권장1. 12/6 2/6분야·3개·Explore0는 당시 관측이며 현재 실시간 수치가 아니다. R20 Probe/Supply의 후보/저장/노출/중복/만료/권리 상태를 서로 다른 지표로 기록한다.

| 항목 | 실제 최종 기록 (일부 관측, 전체 미확보) |
| --- | --- |
| 실행 날짜/시간대, 환경, API 배포 revision, 공급 Runtime revision | 미기록 |
| APK version/build/대상 기기 및 API 연결 기준 | 미기록 |
| 6분야별 유효 고유 비DEMO 수 및 전체 합계 | 수동 반입9 확인; API 노출12 사용자 확인, 6분야 각2는 반입 구성상 합계이며 분야별 유효성 전수 미확인 |
| 신규 COMMITTED / 중복·만료·HOLD 및 미확정 상태 | 12/9 수동 검토9 COMMITTED(자동 공급0); 전체 중복·만료·상태 재검증 미실측 |
| Explore 품질 분류 분모/비율 및 출처·권리 확인 | 미기록 |
| 동일 DB/API/APK 결과 및 원문 링크 확인 | 전체 API 12건 및 설치 APK 맞춤 목록 표시 사용자 확인, 원본 HTTP/분야별 필터·원문 이동 전수 미확인 |

개별 실행 기록 양식(빈 템플릿): 시나리오 ID, 실행 ID/일시(KST), 대상 revision/환경/앱 build, 사전 조건, 실제 행동/요청, 기대 결과, 실제 HTTP/정제 응답·화면·로그 참조, 판정, 미확인/후속. 같은 실행의 결과만 묶는다. 원본 보존 후 공개 제출에는 credentials/토큰/비밀번호/개인정보/내부 주소 및 운영 상세를 제거한다. 기존 09의 로그 양식을 재사용한다.

시스템 테스트 진행률은 승인된 최종 시나리오 분모를 확정하고 PASS/FAIL/BLOCKED/NOT_RUN/N/A를 별도 집계할 때 산정한다. N/A는 사유와 승인 근거를 기록하고 분모 변경을 명시한다. 현 단계에서 전체 운영 PASS 수 또는 요구사항 커버리지 계산하지 않는다.

## 7. 근거 및 남은 작업

- [Current Work (고정 revision)](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/prompt/Trend_Leader_Current_Work.md): EXP-R20 최신 인수인계, F-7/A04, CD-11, DEMO-DATA-01, 11/24 IGDB 최초 단회 수직 통합, 기존 E2E 목표 및 2차 시연 기준.
- [PR #153](https://github.com/Trend-Leader-capstoneProject/feature/pull/153) 및 [PR #154](https://github.com/Trend-Leader-capstoneProject/feature/pull/154) dev 통합, [PR #150](https://github.com/Trend-Leader-capstoneProject/feature/pull/150) 별도 Draft; [dev CI #47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) success.
- [PR #156 고정 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md) (사용자 제공 실측, dev 미통합): 12/8 R1-04 4/4 PASS, 12/9 R1-05 3/3 보호 검사 PASS, 적격0·Writer0·DML0, 기존 원장 및 Slot6 보존. 실행 후 실제 잔액 미확인. 별도 공급 승인 없음.
- [계정/세션 인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/designs-feature/%EC%9C%A0%EC%A0%80%20%EB%B0%8F%20%EC%84%B8%EC%85%98/%EB%82%B4%EC%A0%95%EB%B3%B4_%EA%B3%84%EC%A0%95%EA%B4%80%EB%A6%AC/README.md), [맞춤 홈 명세 H4B](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/frontend-design/screens/personalized-main-screen-spec.md), [설정 인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/designs-feature/%EC%95%B1%20%EC%84%A4%EC%A0%95/README.md), [전체 목록 확정안](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/designs-feature/%EC%A0%84%EC%B2%B4_%ED%8A%B8%EB%A0%8C%EB%93%9C_%EB%AA%A9%EB%A1%9D_%EC%A1%B0%ED%9A%8C/Trend_Leader_%EC%A0%84%EC%B2%B4_%ED%8A%B8%EB%A0%8C%EB%93%9C_%EB%AA%A9%EB%A1%9D_%EC%A1%B0%ED%9A%8C_%EC%84%A4%EA%B3%84_%ED%99%95%EC%A0%95%EC%95%88_v1.0.14.md).
- [05 API 현황](../03-backend/05_API_구현_미구현_현황표_20261206.md), [08 화면 현황](../04-frontend/08_화면_구현_미구현_현황표_20261206.md), [09 API 연동](../04-frontend/09_API_연동_요청_응답_결과서_20261206.md), [02 아키텍처](../01-development-environment/architecture/02_Architecture_Description.md).

기존 11/24 IGDB 단회 수직 통합 및 12/6 APK 조회를 보존하고, 이전 R17 HOLD·공급 목표 미달도 그대로 기록했다. 새 실행이나 실제 로그 전문 수집은 수행하지 않았다. 최종 R20/Android Acceptance 후 결과와 10번 정량 현황을 갱신하고, 11~13번 통합 제출용 PDF를 제작한다. 실제 운영 결과가 미완료여도 확인된 증거와 한계를 사실대로 제출할 수 있다.

### 제출용 PDF 편집 기준 (2026-12-10)

사용자 결정에 따른 개별 13번 PDF를 제작함. 원문의 과거 증거와 기술적 검증 기준·관측 결과 보존, 미래 Acceptance 실행 지시 및 환경별 실행 계획 열·빈 실행 기록 양식·남은 작업 절의 후속 계획은 제출용 PDF에서 제외함. 원문 4절은 검증 기준 및 최종 관측 결과 표로 편집하며 15개 ID 및 결과를 유지함(O03 '최종 시점 재확인 필요'를 '최종 시점 미확인'으로 표현만 변경). 기존 6절 실제 기록 표 보존. 원문 및 통합 Test Report는 역사적 교차 검증 자료로 유지함. 신규 시험·CI dispatch·운영 실행 없음.
