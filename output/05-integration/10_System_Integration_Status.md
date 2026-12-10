# Trend Leader — 10 시스템 통합 진행 현황

> v1.0 검토용 | 2026-12-09 KST | feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> 마지막 확인 API 제품 Release #2 `0ee1cefae6b775a8181885296de5dca60d0f6b8e`; 최신 dev와 배포본은 다르다.
> 공통 시나리오 실행/판정의 원본: [13 시스템 테스트 결과서](../06-testing/13_System_Test_Report.md). 13번의 결과가 갱신되면 본 현황의 집계도 함께 갱신한다.

## 1. 목적 및 분모

교수 요구의 시스템 통합 진행 상황(시나리오 수/구현율)을 위해 실제 코드와 과거 검증 기록을 15개 대표 시나리오로 연결했다. U01~U08 사용자 서비스 8개, O01~O07 배포/공급/운영 7개. 작성자의 보고용 분류이며 공식 전체 요구사항 수, 1학기 전체 기능 수, 승인된 테스트 케이스 수 또는 최종 제품 완료율이 아니다. 기존 기능별 확정안/최신 R20 승인 경계를 변경하지 않는다.

사용자 서비스 8개는 05·08 및 최신 계정/관심사/목록/설정 연결 코드에 대응한다. 기존 미구현 Google 로그인/상세/북마크/검색/커뮤니티를 완료로 세지 않는다. R20 운영 및 실제 데이터 품질을 기능 구현률에 섞지 않는다.

## 2. 통합 구조

~~~mermaid
flowchart LR
  APK["Android App"] --> API["HTTPS Caddy / Auth·Reader"]
  API --> DB["MariaDB"]
  EXT["승인된 외부 공급원"] -.-> C["Collector"]
  EXT -.-> W["Independent Writer"]
  C -.-> W
  W -.-> DB
  CI["GitHub CI / 승인 기반 배포"] --> API
~~~

실선: 서비스/배포 논리 경로. 점선: 조건부 공급 경로(실행 승인 아님). R20 code 통합과 실제 Runtime 운영 전환은 별개. 자세한 구조는 02번 산출물 참조.

## 3. 정량 현황

| 집계 | 결과 | 의미 |
| --- | --- | --- |
| 사용자 대표 기능 시나리오의 코드 대응 | 8/8 (100%) | 선정된 8개 구현 경로 존재. 초기 전체 기능 구현률/실기기 통과율 아님 |
| 운영 대표 시나리오 | 7개 | 기존 실환경 경로 2, R20 전환/Probe/공급/운영 안전성 4, 데이터 결과 목표 1 |
| 전체 대표 시나리오 | 15개 | 사용자 8 + 운영 7 |
| 과거 한정 PASS | 5/15 (33.3%) | 해당 시점·환경의 좁은 핵심 관측 충족; 현재 최종 E2E 아님 |
| 부분 관측 | 6/15 (40.0%) | 일부 동작/이전 실행 관측, 전체 최신 조건 미충족 |
| 자동/번들 증거만 | 1/15 (6.7%) | 실기기 전수 결과 미확보 |
| 운영 미실행 | 1/15 (6.7%) | R20 신규 supply 별도 승인 및 실측 대기 |
| 실행 완료·적격 미달 | 1/15 (6.7%) | 비게시 Probe 실행 완료, 신규 적격 후보 없음; 공급 성공 아님 |
| 과거 목표 미달 | 1/15 (6.7%) | 데이터 품질/다양성 목표 실제 미달 기록 |
| 최종 APK 공통 시나리오 전수 검증 | 미확정 | 현재 동일 환경·revision의 결과표 미확보. 역사적 PASS를 현재 통과율로 환산하지 않음 |

서로 배타적인 증거 분류 합계 15개. 각 비율은 반올림. 실제 CI 3536 PASS/1 skip(단위·통합 혼합) 및 R20 standalone smoke 3/3은 11·12번에 기록된 동일 증거이며 이 시나리오의 독립 PASS 수에 합산하지 않는다.

## 4. 시나리오별 현재 상태

| ID | 범위 | 구현/운영 대응 | 실환경 증거 상태 | 기존 관측 |
| --- | --- | --- | --- | --- |
| U01 | 가입 및 최초 관심사 | 서비스 구현 대응 | 부분 관측 | OBS-03, 11/14 Expo Go 가입·최초 관심사 사용자 보고 |
| U02 | 로그인·세션 복원 | 서비스 구현 대응 | 부분 관측 | OBS-03, 로그인·재시작 복원·오프라인 안내 보고 |
| U03 | 공개 전체 목록 탐색 | 서비스 구현 대응 | 과거 한정 PASS | OBS-01, 10/5 Demo 25개 20→5, HIDDEN 제외·필터·원문 링크; 12/6 APK 조회만 확인 |
| U04 | 맞춤 목록 및 관심사 변경 | 서비스 구현 대응 | 과거 한정 PASS | OBS-02, 10/15 PUT 200→GET 200 및 변경 목록 자동 표시; 12/10 설치 APK 맞춤 목록 표시 사용자 확인 완료; 전체 관심사 변경 흐름 미확인 |
| U05 | 프로필 관리 | 서비스 구현 대응 | 부분 관측 | OBS-03, 닉네임·사진 변경/복구·유지 보고 |
| U06 | 비밀번호 변경·로그아웃 | 서비스 구현 대응 | 부분 관측 | OBS-03, 변경 후 현재 로그인 유지·재로그인·양쪽 로그아웃 보고 |
| U07 | 회원 탈퇴 및 재가입 | 서비스 구현 대응 | 부분 관측 | OBS-03, 테스트 계정 탈퇴 보고; 동일 흐름 재가입/로그인 거부 미확인 |
| U08 | 앱 설정 및 접근 | 서비스 구현 대응 | 자동/번들 증거만 | 앱 설정 인계: 자동 검사 및 Android 개발 번들 200; 최종 수동 확인 남음 |
| O01 | HTTPS API 배포·인증 보호 | 기존 실환경 경로 확보 | 과거 한정 PASS | 12/4 CD-06/07 Auth/Reader ready 및 익명 맞춤 401, Release #2 |
| O02 | 기존 IGDB 단회 수직 통합 | 기존 실환경 경로 확보 | 과거 한정 PASS | 11/24 WSL IGDB COMMITTED→Free Fire 목록/게임 필터→원문 이동 사용자 확인 |
| O03 | R20 운영 전환 적격성 | 실제 운영 전환 및 Runtime 갱신 확인 | 과거 한정 PASS | 12/7 OPS-03/05/06/07 운영 사전검사·Runtime·권한 전환·발급 완료; 12/8 R1-04 보호 상태 4/4 PASS, Runtime 17594a4 |
| O04 | R20 비게시 Probe | 실제 비게시 실행 2회 관측 | 실행 완료·적격 미달 | 12/8 ordinal1 raw149/selected0 EMPTY/HOLD; 12/9 14:05 ordinal2 raw176/selected0 EMPTY, Collector1/Writer0/DML0, 보호 검사3/3 PASS; 신규 공급 적격성 미달 |
| O05 | R20 실제 공급→API→APK | R20 코드/격리 검증, 운영 미완 | 운영 미실행 | 독립 Writer 및 Transaction/전환 smoke PASS; 실제 R20 supply 없음 |
| O06 | 실제 공급 다양성·품질 | 실제 데이터 결과 목표 | 과거 목표 미달 | 12/3 WSL Explore 신규9/30; 12/6 비DEMO 조회3(2/6분야), Explore0; 12/9 수동 검토9건 반입 후 12/10 API 12건 노출 사용자 확인, 정보 품질 양호 정성 평가; 분야별 유효성 전수 미확인 |
| O07 | 반복 공급·운영 안전성 | 보호 상태 실측, 무인 반복 미완 | 부분 관측 | 이전 WSL 4 cycle 기록, R1-04 원장 보존 및 R1-05 ordinal2/예약4/slot disabled/pending 없음 확인; WSL·Lightsail 스케줄러 동작 사용자 확인, 검색 API 사용량 제한으로 중지; 무인 반복 전수 검증 미확인 |

H/P/A/N/F 및 실행 완료·적격 미달 상태는 역사적 증거의 수준이며 최종 판정 PASS/FAIL/BLOCKED/NOT_RUN과 구분한다. O02는 이미 확인한 과거 공급 경로를 보존하는 항목으로 R20 완료 조건의 대체재가 아니다.

### 4.1 최종 동결 및 서비스 통합 기여 (2026-12-10)

최신 dev `17594a40c535fec197746f87bb604ab183e491bb` 유지 및 13번 역사적 증거 분류표의 15개 ID·상태 일치 확인. 사용자 대표 코드 대응 8/8과 과거 한정 PASS 5/15, 부분 관측 6/15 등 기존 분모/집계 유지. [PR #105](https://github.com/Trend-Leader-capstoneProject/feature/pull/105), [PR #113](https://github.com/Trend-Leader-capstoneProject/feature/pull/113)의 계정·세션 통합 기여는 U01/U02/U05~U07 관련 경로와 연계한다. 내 정보·닉네임·사진·비밀번호·탈퇴·Refresh Rotation과 인증 상태 관리 포함; 개인 단독 기여/최신 전수 Acceptance로 확대하지 않는다. PR #150/#155/#156은 열린 상태이며 #156 실측 인수인계는 dev 미통합 증거이다.

## 5. 실제 공급 성과 및 미달 기준

| 기준점 | 실제 기록 | 해석 |
| --- | --- | --- |
| 11/24 WSL IGDB | COMMITTED, Free Fire 앱 카드 및 원문 이동 | 해당 단회 수직 통합 성공 |
| 12/3 WSL | API 37개: Demo25 + Explore9 + legacy3, 신규9/30·Refresh3 | 기존 공급 목표 미달; 운영 데이터 이전 HOLD |
| 12/5 Lightsail CD-11 | ELIGIBLE_NO_REQUESTS, provider_requests0/trend_dml0 | 당시 운영 준비 성공이지 신규 공급 성공 아님 |
| 12/6 Lightsail read-only | 저장/노출3, GAME2·IT_DIGITAL1, 나머지4 Root0, Explore0, 이미지/관련기사0; APK 동일 조회 보고 | 당시 비DEMO 3건/2분야, 6분야 목표 미달. 현재 재고 아님 |
| 12/7 R20 dev | #153 통합 및 동일 SHA CI 성공, 실제 격리 smoke 3/3 | 코드·격리 경계 검증 |
| 12/7~8 R20 운영 | OPS-03/05/06/07 및 R1-04 성공, 12/8 Runtime 17594a4 | 운영 전환 및 보호 상태 확인, API Release #2 유지 |
| 12/8~9 R20 Probe | raw149/176, selected0/0, 12/9 Collector1/Writer0/DML0 | 두 시점 공급 적격성 미달, 신규 게시 없음 |

기존 30건 목표와 2차 시연 유효 고유 비DEMO 6분야 각1(권장2) 기준을 구분한다. Explore Q2+ 권장50%/Q3 권장1은 필수 합격 기준이 아니다. 5 Root R20 단독으로 6분야 달성을 보장하지 않는다. Demo나 만료 시간 연장으로 목표를 충족한 것으로 계산하지 않는다.

[12/9 평가 직전 사용자 실측 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/310fb14558ef6e2e168f46b0203c33fdb9068717/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): 21:05:28 KST 수동 검토 콘텐츠 9건/27 INSERT 반입 완료(EXHIBITION_CURATED_APPEND_COMMITTED, manual_content=true, automatic_supply=false, api_verified=false). 신규 제품/공급원 개발 동결 및 평가 시 무인 자동 공급 활성화 불요로 사용자 결정. 반입 당시 기존3건 유효 전제 총12건/6분야 각2 예상 및 전체 API readback 미확인으로 기록됨. 12/10 사용자 추가 직접 검증 보고(채팅; PR #156 기존 고정 인수인계 이후): 전체 API 12건 노출 및 설치 APK 맞춤 목록 표시 확인 완료. 시연 정보 품질 양호(사용자 정성 평가), 썸네일은 기본 카테고리 이미지 사용. WSL·Lightsail 스케줄러 동작과 기존 정보 등록·갱신 정상 확인, 검색 API 사용량 제한으로 중지했으며 트렌드 적합성이 낮은 정보는 APK 시연 노출에서 제외함. R20 기반·설정 구축과 신규 자동 공급 미실행은 구분하며 수동 반입9건을 자동 공급 실적으로 계산하지 않음. 원본 HTTP 전문·APK build·스케줄러 실행 로그·분야별 필터/원문 이동·전수 Acceptance는 별도 미확보임. 사용자 앱 화면의 삼성 월렛·에이피 뷰티 카드 일부 관측(삼성 월렛 세부분류·업데이트·원문 보기 표시; 실제 링크 이동 미확인). 수동 콘텐츠는 자동 공급 실적이 아니며 평가 후 별도 승인된 정리 대상이다.

R2 후보 조사 결과: Shopping 비게시 3회 후보0, 관광음식 API 직접 명칭 일치 없음, FOOD Catalog 존재·분류 근거 한정 조건부 채택/운영 Binding0, TVmaze 후순위. Apple Feed 및 TMDB 조건부 HOLD. 공급원 확장/Resolver 개발은 평가 전 동결. 동일 R20 Probe 재실행 및 Timer 활성화는 요구하지 않는다. R1 실행 직후 잔액 미확인은 역사적 사실이며 이후 별도 Dashboard 관측과 구분한다.

과거 목표 미달 증거 분류와 15개 분모는 유지하며, 수동 반입은 별도 시연 보완의 부분 관측이다.

### 5.1 FINAL-DATA-06 최종 동결 보완 (2026-12-10)

[최종 개발 동결 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): read-only preflight PASS, categories44/trends12/sources12/maps12, db_writes0. 이전 API 12건 노출 사용자 보고와 별도로 보강 전 DB 실측 확보. 신규12건/36 INSERT 승인 이후 Godot 4.8 RC 3 공개(공식 아이콘 및 CC BY 4.0 귀속)와 Python 3.15.3 공개(카테고리 fallback) 두 카드의 실기기 표시 확인. 최종 COMMITTED JSON·신규 ID·전체 API readback 미제공으로 24건/6분야 각4는 예상치이다. U04/O06의 시연 보완 증거에 해당하며 기존 15개 역사적 증거 분류 및 R20 자동 공급 미실행(O05) 유지. 수동 반입의 신규 자동 공급 실적 합산 금지.

평가 12/11 및 사용자 Feature Freeze 결정 우선. 이하 남은 통합 순서는 역사적 검증 계획으로 보존하되 제품/APK/서버/기존 데이터 유지, Timer 비활성, 추가 공급·재배포·재반입 금지. 필요한 증거는 기존 로그 또는 별도 승인된 읽기 전용 확인 우선이며 문서 제출 작업의 차단 조건이 아니다. 13번 및 통합 Test Report 최종 편집 시 이 보완 증거와 기존 판정의 구분을 동일하게 유지한다.

## 6. 남은 통합 순서

1. 기존 11·12번 자동/격리 증거는 재사용한다. 새 revision 변경의 영향 범위만 검증.
2. O03/O04 기존 실측을 보존한다. 사용자 평가 범위에 따라 신규 자동 공급은 동결하고 O05 미실행/별도 승인 경계를 유지한다. 동일 ordinal 재실행·Timer 활성화 금지.
3. 동일 시각의 데이터 품질 O06과 승인된 cycle 안전성 O07 결과를 구분한다. 원래 무인 실행 목표를 없애지 않되 현재 승인 정책에 맞지 않는 Timer 활성화·반복 호출은 요구하지 않는다.
4. 기존 APK·서버 유지, 평가 직전 전체 최신 보기·분야 필터·대표 원문 링크 등 핵심 경로 확인. U01~U08 최종 판정 및 O06 전체 노출은 확보한 증거만 반영; O05는 별도 기술 목표로 남긴다.
5. 13번의 최종 결과로 본 표/집계를 갱신한다. 미완료 또는 HOLD는 결과로 보존한다.

## 7. 근거와 검증 경계

- [Current Work (고정 revision)](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/prompt/Trend_Leader_Current_Work.md): EXP-R20 최신 인수인계, F-7/A04, CD-11, DEMO-DATA-01, 11/24 IGDB 최초 단회 수직 통합, 기존 E2E 목표 및 2차 시연 기준.
- [PR #153](https://github.com/Trend-Leader-capstoneProject/feature/pull/153) 및 [PR #154](https://github.com/Trend-Leader-capstoneProject/feature/pull/154) dev 통합, [PR #150](https://github.com/Trend-Leader-capstoneProject/feature/pull/150) 별도 Draft; [dev CI #47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) success.
- [PR #156 고정 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md) (사용자 제공 실측, dev 미통합): 12/8 R1-04 4/4 PASS, 12/9 R1-05 3/3 보호 검사 PASS, 적격0·Writer0·DML0, 기존 원장 및 Slot6 보존. 실행 후 실제 잔액 미확인. 별도 공급 승인 없음.
- [계정/세션 인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/designs-feature/%EC%9C%A0%EC%A0%80%20%EB%B0%8F%20%EC%84%B8%EC%85%98/%EB%82%B4%EC%A0%95%EB%B3%B4_%EA%B3%84%EC%A0%95%EA%B4%80%EB%A6%AC/README.md), [맞춤 홈 명세 H4B](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/frontend-design/screens/personalized-main-screen-spec.md), [설정 인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/designs-feature/%EC%95%B1%20%EC%84%A4%EC%A0%95/README.md), [전체 목록 확정안](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/designs-feature/%EC%A0%84%EC%B2%B4_%ED%8A%B8%EB%A0%8C%EB%93%9C_%EB%AA%A9%EB%A1%9D_%EC%A1%B0%ED%9A%8C/Trend_Leader_%EC%A0%84%EC%B2%B4_%ED%8A%B8%EB%A0%8C%EB%93%9C_%EB%AA%A9%EB%A1%9D_%EC%A1%B0%ED%9A%8C_%EC%84%A4%EA%B3%84_%ED%99%95%EC%A0%95%EC%95%88_v1.0.14.md).
- [05 API 현황](../03-backend/05_API_구현_미구현_현황표_20261206.md), [08 화면 현황](../04-frontend/08_화면_구현_미구현_현황표_20261206.md), [09 API 연동](../04-frontend/09_API_연동_요청_응답_결과서_20261206.md), [02 아키텍처](../01-development-environment/architecture/02_Architecture_Description.md).
- [11 단위](../06-testing/11_Unit_Test_Report.md), [12 통합](../06-testing/12_Integration_Test_Report.md).

이번 작업은 기존 증거를 읽고 보고용 시나리오를 분류한 것이며 새로운 테스트, 실제 API 호출, 공급, DB/권한 변경, APK 설치 및 배포를 수행하지 않았다. 운영 조건은 실행 전에 실제 환경에서 재확인해야 한다. 보고용 분모 및 상태 분류는 최종 제출 전 팀 확인 대상이다.
