# Trend Leader — 2학기 산출물

이 디렉터리는 2학기 캡스톤 제출 산출물의 정리 및 검토 전용 공간이다. 기존 설계 자료인 [docs/output](../docs/output), [docs/DB](../docs/DB), [figma_UI_UX](../figma_UI_UX)는 원본으로 보존한다. 구현 및 개발 검증의 원본은 [feature 저장소](https://github.com/Trend-Leader-capstoneProject/feature)에서 관리한다.

## 현재 등록 문서

| 문서 | 기준일 | 성격 |
|---|---|---|
| [2학기 산출물 16종 정밀 점검](Trend_Leader_2학기_산출물_16종_정밀점검_20261123.md) | 2026-11-23 | 최초 증거 기반 관리 초안 (과거 기준점) |
| [03. Git Repository 및 협업 관리](01-development-environment/03_Git_Repository_Collaboration_20261208.md) | 2026-12-08 | PR 154개·현재 39개 ref·과거 branch 이력 부록 (검토용) |
| [04. DB 스키마 DDL](02-database/04_DB_Schema_Description_20261208.md) | 2026-12-08 | 17개 테이블 최종 논리 DDL 및 Migration 대조 (검토용) |
| [05. API 구현·미구현 현황표](03-backend/05_API_구현_미구현_현황표_20261206.md) | 2026-12-06 | 초기 작업표 22개 대비 실제 API 대응 현황 (검토용) |
| [06. API 명세서](03-backend/06_API_Specification_20261208.md) | 2026-12-08 | 서비스22·상태3 API 및 Swagger export 안내 (소스 기준) |
| [07. 핵심 비즈니스 로직](03-backend/07_Core_Business_Logic_20261208.md) | 2026-12-08 | 핵심 로직 8개·실제 코드 발췌 및 검증 근거 (검토용) |
| [08. 화면 구현·미구현 현황표](04-frontend/08_화면_구현_미구현_현황표_20261206.md) | 2026-12-06 | Figma 통합 시안 13개 대비 화면 대응 현황 (검토용) |
| [09. API 연동 요청·응답 결과서](04-frontend/09_API_연동_요청_응답_결과서_20261206.md) | 2026-12-06 | 기존 실측 요약·자동 검증·최종 로그 수집 계획 (검토용) |
| [02. 전체 시스템 개략도](01-development-environment/architecture/02_Architecture_Description.md) | 2026-12-08 | 전체 서비스·공급·배포 개략도 (Draw.io·SVG) |
| [01. 개발 환경 가이드](01-development-environment/01_Development_Environment_Guide_20261208.md) | 2026-12-08 | 최신 코드·환경·협업·CI/CD 대조 및 실행 안내 (검토용) |
| [11. 단위 테스트 리포트](06-testing/11_Unit_Test_Report.md) | 2026-12-08 | 최신 CI 원본 로그 및 단위/격리 시험 범위 (검토용) |
| [12. 통합 테스트 결과서](06-testing/12_Integration_Test_Report.md) | 2026-12-08 | API–DB/Frontend 계약 및 R20 격리 smoke 3/3 (검토용) |
| [10. 시스템 통합 진행 현황](05-integration/10_System_Integration_Status.md) | 2026-12-08 | 사용자 8·운영 7 공통 시나리오 현황 (검토용) |
| [13. 시스템 테스트 결과서](06-testing/13_System_Test_Report.md) | 2026-12-08 | 기존 실측·최종 R20/Android Acceptance 계획 (초안) |
| [14. 버그·이슈 리포트](07-debugging/14_Bug_Issue_Report_20261208.md) | 2026-12-08 | 대표 13개 재현·원인·대응·회귀·한계 (검토용) |
| [15. CI/CD 구성 문서](08-ci-cd/15_CI_CD_Pipeline_20261208.md) | 2026-12-08 | 실제 Workflow 3종 및 최신 CI/Release 검증 (검토용) |
| [16. 배포 가이드](08-ci-cd/16_Deployment_Guide_20261208.md) | 2026-12-08 | Lightsail·GHCR·EAS 및 R20 운영 증거 (검토용) |

11월 23일 점검 결과는 당시 상태의 기록이며, 현재 구현률이나 제출 완료율을 뜻하지 않는다. 2026-12-06 재조회에서 feature/dev HEAD는 `7123e7bb9aeda4a9c1c10863386414e7a60a822d`였고, CI와 배포 준비 관련 후속 증거가 확인되었다. 최신 상태는 [현재 작업 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/dev/docs/prompt/Trend_Leader_Current_Work.md) 및 관련 PR에서 확인한 후 각 산출물에 반영한다. 위 11월 점검 및 12월 6일 재조회는 역사적 기준점이다.

## Final Review 진행 기록 (2026-12-09 KST)

- 01~16 작성본 모두 확보(13번은 최종 Acceptance 전 검토용 초안). feature/dev `17594a40c535fec197746f87bb604ab183e491bb`, [CI #47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) success: Backend 2979 + Frontend 289 + S0 116 + S1 152 = 3536 혼합 PASS, skip1, 별도 R20 smoke 3/3. 동일 실행을 중복 합산하지 않는다.
- FR-02-B: 01/02/06/07/10/11/12/13/14/15/16번의 CI·운영 증거 및 상태 정합성 갱신. [PR #156 고정 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md)의 사용자 실측(아직 dev 미통합) 기준, 12/8 R1-04 Runtime 17594a4 갱신 및 보호 검사 4/4 PASS, 12/9 14:05:35 R1-05 ordinal2 비게시 Probe 완료(보호 검사 3/3 PASS, raw176/selected0, EMPTY, Collector1/Writer0/DML0/GRANT0). 기존 Slot6·Journal 보존, ordinal2/예약4/IDLE/slot disabled/pending 없음. 신규 공급 미실행, 실행 후 실제 잔액 미확인.
- 10·13 공통 15개 시나리오: 과거 한정 PASS 5, 부분 관측 6, 자동/번들 증거만 1, 운영 미실행 1, 실행 완료·적격 미달 1, 과거 목표 미달 1. 최종 APK/E2E 완료율 아님.
- 03/04/05/08/09번은 기존 기준점 보존. 초기 API 14/22 대응·서비스22/전체25, 화면 8/13 대응·실질11, DB17개 테이블은 유지. 09번 최종 APK 원본 로그, 13번 최종 Acceptance/실제 신규 공급 및 데이터 품질 결과는 미확보. 최종 링크·부록·민감정보 검토와 제출용 PDF/PPT는 별도 단계.

## 관리 기준

- 요구 산출물 01~16 번호를 유지하고, 필요한 자료가 생길 때만 파일 또는 하위 폴더를 추가한다.
- 각 자료에 기준 날짜, 대상 저장소/브랜치/커밋, 설계와 구현 상태, 검증 근거 및 미검증 사항을 명시한다.
- 원본 설계·코드·테스트는 중복 복사보다 근거 링크를 우선한다. 제출용 내보내기 파일은 필요할 때 추가한다.
- 설계 완료, 구현 완료, 자동 검증, 실환경 검증, 제출 준비를 구분한다. 기존 보고서는 기준일을 보존하며 새 검토 결과를 명시적으로 갱신한다.
- 공개 저장소에 실제 자격증명, 토큰, 비밀값, 개인정보, 비공개 운영 자료를 포함하지 않는다.
- 문서 변경은 프로젝트 GitHub 쓰기 안전 정책과 통합 승인 절차를 따른다.

## 이후 산출물 작성 순서

12월 12일 23:55 제출 공지 기준으로 최종 PPT, API 명세서 또는 전체 시스템 개략도, 개발 환경 문서, Test 문서를 우선 준비한다. 코드 링크 및 기존 작성 산출물도 제출한다. 16종 작성본을 보존하며 Final Review에서 문서 정합성, 링크·부록·민감정보, 최신 실행 증거 및 최종 제출 형식을 순차 확인한다. PPT 파일 형식/전시 자료 인정 여부는 교수 확인 대상이다. 기존 16종 전체를 최종 제출 완료로 간주하지 않는다.
