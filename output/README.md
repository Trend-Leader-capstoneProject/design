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

### FR-02-C — 산출물 무결성 및 제출 안전성 검토 (2026-12-09 KST)

- 검토 기준 design `d24b532127f31db2963901f1e9772d15a1c1cbea`, feature/dev `17594a40c535fec197746f87bb604ab183e491bb`. 19개 Markdown(16종, 이력 부록, 인덱스, 과거 점검 보고서)에서 상대 링크 91건/고정 revision 파일·디렉터리 링크 335건(중복 포함) 누락0. 15개 코드 줄 범위는 원문과 공백까지 일치. 03 이력의 feature PR 154개와 design PR #1, CI run 11개/Job 5개, 명시 커밋 4개 존재 확인. Notion 협업 Workflow 연결 계정에서 조회 성공; 제출 수신자의 접근 권한은 미확인.
- 04 DDL: 5개 Migration 연결 및 17개 ORM 모델의 116개 컬럼명/타입/nullability/PK/auto_increment/binary collation/server_default, FK18/UNIQUE20/CHECK2/비유니크 Index11 정적 대조에서 불일치 없음. 참조 대상/생성 순서/SET NULL/키 길이 등 검사. 실제 MariaDB 실행·물리 스키마 비교는 미수행(승인된 격리 환경에서만 별도 검증).
- 02 개략도: SVG와 Draw.io에 남아 있던 R20 전환 보류/이전 dev 각주를 수정하여 v1.1(12/9)로 갱신. 기존 ZIP 원본 SHA 확인, 수정 후 두 원격 blob이 로컬 검증본과 일치, Draw.io cell62/edge18 및 SVG marker3/edge18, XML 구조·좌표·연결 보존, SVG PNG 2100px 시각 검증. Draw.io GUI 및 최종 PDF/PNG/PPT 재출력은 남음. v1.0 출력물은 역사적 증거로만 보존.
- Markdown 19개에서 표83개/행1067개 및 fenced block46개 구조 검사 결과 불일치0. 이 수치는 검토 기준점의 정적 집계이며 실제 PDF 페이지 배치 검증이 아니다. 자격증명 패턴 검사에서 직접적인 토큰·개인키·credential URL 후보 없음; IP 후보는 loopback/bind, TokenPair 필드는 타입 설명. 자동 패턴 검사의 한계와 공개 Git 이력·연결된 운영 원본의 별도 노출 위험을 구분한다. 연결된 전체 저장소 이력/Notion 원문의 민감정보 전수 보증은 아님.
- 두 GitHub 저장소는 공개 상태 확인. 제출용 PDF/증거 부록에서는 내부 운영 세부정보와 개인정보를 별도 검토·최소화하고 Notion 수신자 권한을 확인한다. 실제 신규 공급·최종 APK Acceptance 및 PDF/PPT 출력 검증은 이후 단계로 유지. feature 제품/운영/DB 변경·새 공급 요청·PR 병합 없음.

### FR-04-A — 통합 Test Report 작성 (2026-12-09 KST)

- [11~13 통합 Test Report](06-testing/11-13_Integrated_Test_Report.md) v0.1 제출 준비용 편집본 작성. 기존 11·12·13번 원본은 보존하며 요구 산출물은 여전히 16종이다.
- 자동 회귀/격리 테스트 3536 PASS·0 FAIL·1 SKIP의 동일 실행 공통 집계, 단위 대표 영역 11개, 통합 I01~I08, R20 smoke 3/3 및 확인점22, 시스템 U01~U08/O01~O07와 최종 Acceptance 확인 항목을 통합했다. 대표 영역/확인점을 독립 시험 건수에 더하지 않는다.
- 12/9 기준 운영 증거 및 미확보 항목을 분리했다. FR-03-B/C의 실제 결과를 기존 원본과 함께 갱신한 후 FR-04-B에서 PDF 제작·페이지 렌더링·제출용 보안 검토를 수행한다. 실제 시험 재실행·운영 요청·DB 변경·PR 병합 없음.

### FR-04-B-1 — 공통 PDF 출력 규격 및 최신 운영 증거 (2026-12-10 KST)

- [공통 PDF 출력 규격 v1.0](_templates/PDF_Export_Standard.md): A4 세로/가로 혼합, 한국어 기술 보고서 디자인, 자동 목차/링크/페이지 번호, 6페이지 시안 실제 렌더 및 PDF 텍스트 확인. CSS/변환 도구 ZIP과 시안 PDF는 채팅 제공(저장소 바이너리 미반영). 최종 산출물 PDF 제작은 다음 단계.
- [12/9 평가 직전 사용자 실측 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/310fb14558ef6e2e168f46b0203c33fdb9068717/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): 21:05:28 KST 수동 검토 콘텐츠 9건/27 INSERT 반입 완료(EXHIBITION_CURATED_APPEND_COMMITTED, manual_content=true, automatic_supply=false, api_verified=false). 신규 제품/공급원 개발 동결 및 평가 시 무인 자동 공급 활성화 불요로 사용자 결정. 반입 당시 기존3건 유효 전제 총12건/6분야 각2 예상 및 전체 API readback 미확인으로 기록됨. 12/10 사용자 추가 직접 검증 보고(채팅; PR #156 기존 고정 인수인계 이후): 전체 API 12건 노출 및 설치 APK 맞춤 목록 표시 확인 완료. 시연 정보 품질 양호(사용자 정성 평가), 썸네일은 기본 카테고리 이미지 사용. WSL·Lightsail 스케줄러 동작과 기존 정보 등록·갱신 정상 확인, 검색 API 사용량 제한으로 중지했으며 트렌드 적합성이 낮은 정보는 APK 시연 노출에서 제외함. R20 기반·설정 구축과 신규 자동 공급 미실행은 구분하며 수동 반입9건을 자동 공급 실적으로 계산하지 않음. 원본 HTTP 전문·APK build·스케줄러 실행 로그·분야별 필터/원문 이동·전수 Acceptance는 별도 미확보임. 사용자 앱 화면의 삼성 월렛·에이피 뷰티 카드 일부 관측(삼성 월렛 세부분류·업데이트·원문 보기 표시; 실제 링크 이동 미확인). 수동 콘텐츠는 자동 공급 실적이 아니며 평가 후 별도 승인된 정리 대상이다.
- R2 후보 조사 결과: Shopping 비게시 3회 후보0, 관광음식 API 직접 명칭 일치 없음, FOOD Catalog 존재·분류 근거 한정 조건부 채택/운영 Binding0, TVmaze 후순위. Apple Feed 및 TMDB 조건부 HOLD. 공급원 확장/Resolver 개발은 평가 전 동결. 동일 R20 Probe 재실행 및 Timer 활성화는 요구하지 않는다. R1 실행 직후 잔액 미확인은 역사적 사실이며 이후 별도 Dashboard 관측과 구분한다. 09·10·13·통합 Test Report·07·14·16번에 후속 증거 반영. 15개 기존 증거 분류와 3536 CI PASS 유지; U04/O06 최신 결과 부분 관측, O05 자동 공급 미실행·BLOCKED 유지. 별도 local 21/7 PASS는 CI 합계와 분리. FR-03-B 현재 확보 증거 반영, 최종 데이터 품질/전체 APK 미확정. 제품 코드/운영/DB 변경 및 PR merge 없음.

### FR-04-B-1 보완 — 원본 로고 및 12/10 추가 사용자 검증

- [PDF 규격 v1.1](_templates/PDF_Export_Standard.md): 사용자 원본 T&L 로고 표지/본문 헤더 삽입, 명사형 종결 규칙, 6페이지 렌더 검증. ZIP/PDF 채팅 제공.
- 12/10 사용자 추가 직접 검증 보고(채팅; PR #156 기존 고정 인수인계 이후): 전체 API 12건 노출 및 설치 APK 맞춤 목록 표시 확인 완료. 시연 정보 품질 양호(사용자 정성 평가), 썸네일은 기본 카테고리 이미지 사용. WSL·Lightsail 스케줄러 동작과 기존 정보 등록·갱신 정상 확인, 검색 API 사용량 제한으로 중지했으며 트렌드 적합성이 낮은 정보는 APK 시연 노출에서 제외함. R20 기반·설정 구축과 신규 자동 공급 미실행은 구분하며 수동 반입9건을 자동 공급 실적으로 계산하지 않음. 원본 HTTP 전문·APK build·스케줄러 실행 로그·분야별 필터/원문 이동·전수 Acceptance는 별도 미확보임.
- 10·13·통합 Test Report v0.3과 09·07·14·16번 후속 증거 갱신. 15개 역사적 증거 분류 및 CI 3536 PASS 유지. 신규 실행·운영 변경·PR 병합 없음.

### FR-04-B-1 보완 — 한 페이지 목차 (v1.2)

- [PDF 규격 v1.2](_templates/PDF_Export_Standard.md): H2 대제목/부록 중심 목차 전용 1페이지, 중앙 132mm 폭·24mm 점선·쪽 번호 우측 정렬. 원문·로고·문체·운영 판정 유지. 시안 7p 및 실제 07/09/통합 보고서 제목 기반 레이아웃 시험 통과, 초과 입력 차단. 개별 완성 PDF는 FR-04-B-2/B-3에서 검증. ZIP/PDF 채팅 제공.

### FR-04-B-2 / 01 — 개발 환경 가이드 PDF 제작 (2026-12-10 KST)

- [01 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/85ea5ec1171b0b7602e8b5eaba22f38183c7107f/output/01-development-environment/01_Development_Environment_Guide_20261208.md) blob `c5ab041c53bc6cd317d2b5b83869087c0fbeb836`을 연결 계정에서 조회하여 PDF용 명사형 편집본 제작. 원문은 보존. v1.2 템플릿, 문서 v1.1, A4 세로10쪽, 원본 로고, 목차 10항목/1쪽, 14개 PowerShell 블록 원문 일치, 52개 표 행(헤더/구분선 포함) 유지, 34개 고유 작업본 외부 링크의 PDF 주석 및 10개 목차 목적지 일치 확인. 12/10 사용자 실측 후속 증거 반영. 전체 페이지 Poppler 렌더 확인 후 frontend/ 안내·명령 분리 문제 수정 및 재출력.
- 채팅 제공 파일 `01_Trend_Leader_개발환경가이드.pdf`, SHA-256 `0a029d033d430dcd4853f5ec65109fbe931208d7182c434f1d36686d1edb9e17` (바이너리 저장소 미반영). GitHub 원문 직접 다운로드는 로컬 DNS 제한으로 실패하여 연결 원문을 보고 편집본을 구성함; 전체 바이트 동일본이 아닌 편집 산출물임. 신규 환경 설치/실행·운영 변경 없음. 다음: 02 시스템 개략도 PDF.

### FR-04-B-2 / 02 — 전체 시스템 개략도 PDF 제작 및 PDF 저장 경로 (2026-12-10 KST)

- [02 설명 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/027981d3e78886b53f4b42a8c0458142db0e7f62/output/01-development-environment/architecture/02_Architecture_Description.md) blob `ebbcdaea648c4b64cab686b612a9eda4366136bb` 기반 명사형 편집본, v1.2 PDF 템플릿 적용. 원격 SVG blob `48a9fc9523699ded1049f4d0b885f76bd07815ed`와 로컬 Git hash-object 일치. SVG v1.1 구조·각주 유지, 12/10 사용자 확인은 3절 별도 보완. A4 세로5/가로1 총6쪽, 원본 로고, 목차 5항목/1쪽 및 실제 목적지 3/4/4/5/6 일치, 외부 링크 17개 고유 URL, 3쪽 벡터 경로 및 텍스트 추출 확인. 초기 가로 설명 문단 넘침 수정 후 전체 페이지 렌더 확인. 운영 재실측·코드·배포 변경 없음.
- 사용자 요청에 따라 PDF는 design 작업 브랜치의 `output/pdf/` 아래 영문 고정 파일명으로 관리하기로 함. **바이너리 원격 등록은 미완료**: 로컬 GitHub DNS 제한 및 연결 도구의 로컬 파일 바이트 전달 경로 미확보. 01/02 파일 및 SHA256SUMS를 동일 바이트로 ZIP에 제공함. 원격 등록 후 blob 및 SHA256 확인 예정이며 현재 존재하지 않는 PDF에 링크하지 않음.
- 등록 예정 `output/pdf/01_Development_Environment_Guide.pdf` — 542477 bytes, SHA-256 `0a029d033d430dcd4853f5ec65109fbe931208d7182c434f1d36686d1edb9e17`.
- 등록 예정 `output/pdf/02_System_Architecture.pdf` — 613956 bytes, SHA-256 `96091941ac2c76ce2525168b890a707173c6a38bd8c20214c309567fca1fb250`.
- 채팅 다운로드 파일 `02_Trend_Leader_전체시스템개략도.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02.zip`. 다음: 06 API 명세서 PDF.

### FR-04-B-2 / 06 — API 명세서 PDF 제작 (2026-12-10 KST)

- [06 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/44127e3a82c2d61ab8e88e218fa66035231087a4/output/03-backend/06_API_Specification_20261208.md) blob `8349e456ccc233e2d6f8afda659d8b8831865b16` 조회 기반 명사형 편집본. 원문 서두 CI #47988821396 실행 중 표기를 실제 3개 Job success 및 기존 10절 결과와 일치하도록 한 곳만 수정함. API 계약/표/코드 변경 없음.
- 문서 v1.1, PDF 템플릿 v1.2, A4 세로10/가로2 총12쪽. 원본 로고, 목차 10항목/1쪽 및 실제 링크 목적지 3/3/5/7/8/9/10/11/11/12 확인. 전체 API 인벤토리25개 및 표107행(헤더/구분선 포함), JSON7·PowerShell1 블록과 기존 링크45건(고유41개)의 편집본 원문 일치 검증. 12/10 사용자 직접 확인 결과(API 12건 노출, 설치 APK 맞춤 목록) 추가, 총 고유 외부 링크42개 PDF 반영 확인. 실행 중인 OpenAPI export·25개 API 전수 호출·제품 코드 변경은 미수행. 처음 출력에서 login_id 정규식이 Pandoc 각주로 변환되어 코드 서식으로 보호하고 PowerShell 안내/코드 분리 수정, 전체 재렌더 및 PDF 텍스트 대조 완료.
- 등록 예정 `output/pdf/06_API_Specification.pdf` — 426355 bytes, SHA-256 `8be19557de42f2439692e38fd5620570599574e6dd642ac97a7826a751130432`. 채팅 제공 `06_Trend_Leader_API명세서.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-06.zip` (01/02/06 동일 바이트 및 SHA256SUMS). 로컬-연결 도구 간 바이너리 전달 제한으로 PDF 원격 등록 미완료. 다음: 03 Git Repository 및 협업 관리 PDF.

### FINAL-DATA-06 개발 동결 및 산출물 작업 재개 (2026-12-10 KST)

- [최종 인수인계 PR #156 고정 revision](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) 확인. 평가일 12/11, 제품 개발/콘텐츠 보강 종료, feature/dev17594a4 및 기존 제품·서버·APK·데이터 유지, Timer 비활성, 추가 외부 요청·재배포·기존 썸네일 UPDATE 금지. 추가 반입 전 DB12 실측, 24건/6분야 각4는 예상, Godot/Python 신규 카드2개 실기기 표시 확인, COMMITTED JSON·신규 ID·전체 API readback 미확보. 제출 작업의 차단 조건 아님. FR-03-B/C 및 이후 08·09·10·13·통합 Test Report·16번/PPT에서 확보된 증거 범위 내 반영. 기존 01/02/06 PDF 실물 SHA256 및 페이지 10/6/12 일치, 중복 제작/수정 없음.

### FR-04-B-2 / 03 — Git Repository 및 협업 관리 PDF와 증거 부록 (2026-12-10 KST)

- [03 본문](01-development-environment/03_Git_Repository_Collaboration_20261208.md) 개발 동결 보완 및 [12/10 최신 PR/ref 부록](01-development-environment/03_PR_Branch_History_20261210.md) 신규 등록. 기존 12/8 154개/39refs 원본 부록 보존. 최신 PR155(150 merged/2 closed without merge/3 open), refs40, Head87(존재33/부재54), 현재 refs 중 PR Head 이력 미발견7. 전체 제목·생성일·head/base·상태·SHA 원격 목록 기반, 155개 PR 및 40 refs의 PDF 작업 데이터 대조용 FNV-1a 체크섬 일치. 원래 Mermaid의 논리 연결을 벡터 도식으로 표현. PDF에는 SHA 앞7자리, Markdown 최신 부록에는 전체 SHA. 기존 3종 PDF를 보존한 누적 패키지 제공.
- 본문 PDF 7쪽(A4 세로), 7개 목차 대상/고유 외부 링크54개. 증거 부록 PDF 14쪽(A4 세로2/가로12), 3개 목차 대상/고유 외부 링크158개(PR155개 모두 포함), 원격 SHA 앞7자리 및 모든 PR ref 이름 PDF 텍스트 확인. 첫 부록 16쪽에서 여백 과다/마지막 행 분리 개선 후 재렌더. 페이지 밖 텍스트 검사 0건. 템플릿 v1.2·원본 로고·명사형 문체 유지. 공개 PR 제목은 원문 표기 보존.
- 등록 예정 `output/pdf/03_Git_Repository_Collaboration.pdf` — 394245 bytes, SHA-256 `e7930174a7c406727d7944d3e41ae9f285fed812fbe17b334afdda8a505b3757`.
- 등록 예정 `output/pdf/03_PR_Branch_History.pdf` — 447705 bytes, SHA-256 `f18190728ab22bb51f8b7484eb88659f07b43c52bd6aa35e93ad86c1a3422661`.
- 채팅 제공 `03_Trend_Leader_Git_Repository_Collaboration.pdf`, `03_Trend_Leader_PR_Branch_History.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-03-06.zip`(5 PDF 및 SHA256SUMS, 기존 3종 바이트 일치). 로컬 GitHub DNS 제한 지속 및 바이너리 전달 경로 미확보로 PDF 원격 등록 대기. 신규 제품·운영 실행·PR merge 없음. 다음: 04 DB 스키마 DDL PDF.

### FR-04-B-2 / 04 — DB 스키마 DDL 설명서 및 SQL 원본 (2026-12-10 KST)

- [04 설명 원문](02-database/04_DB_Schema_Description_20261208.md) blob `09bb0bfe8b75f39c0f1c281a9d22c5f34f4fd863`, [SQL 원본](02-database/04_Trend_Leader_Schema_DDL_20261208.sql) blob `02feecaa7d73a4e4d7bda84203b607b5f1e418ac` 보존. 기존 FR-02-C 검증 재사용. PDF 문서 v1.1/템플릿 v1.2, A4 세로7/가로1 총8쪽, 목차6개(3/3/5/5/6/8), 표70행 원문 체크섬 일치, 고유 외부 링크16개, 17개 테이블/11개 index 이름 PDF 추출 확인, 페이지 밖 텍스트0. 17개 테이블 표 가로 한 쪽 배치. 조회 인덱스/검증절 분리 후 전체 렌더 검사; 최종 전달 PDF의 8쪽 Poppler 렌더 픽셀 일치. 개발 동결/수동 반입 증거는 6.3절 보완이며 DB 구조 변경 아님.
- SQL 사본 Git blob SHA 원격 일치, 16714 bytes, SHA-256 `084b40e6f6ae765f3b4bf98f3047904dac073184a81755271be26be4022bb5eb`. CREATE TABLE17/INDEX11, 컬럼116, PK17/FK18/UQ20/CK2, CASCADE14/RESTRICT3/SET NULL1. DDL 실행, 운영 DB 연결, 물리 스키마 재검증 없음. 기존/운영 DB 적용 금지. SQL은 이미 저장소에 존재함.
- 등록 예정 `output/pdf/04_DB_Schema_DDL.pdf` — 428290 bytes, 최종 전달본 SHA-256 `7836fab1560762beed510c1079a84433e5098b1e93a76c502a0f3d00381abf97`. 채팅 제공 `04_Trend_Leader_DB스키마_DDL.pdf`, `04_Trend_Leader_Schema_DDL_20261208.sql`, `Trend_Leader_PDF_GitHub_upload_01-02-03-04-06.zip`(PDF6개/SQL1개/SHA256SUMS). 기존 01/02/03본문/03부록/06은 이전 누적 ZIP에서 원격 인덱스의 SHA256과 일치한 바이트 그대로 보존함. 별도 첨부 03 PDF의 해시는 ZIP과 달라 기존 ZIP을 정본 기준으로 선택함. 새 PDF 바이너리 원격 등록 대기, SQL 중복 추가 없음. 다음: 05 API 구현·미구현 현황표.

### FR-04-B-2 / 05 — API 구현·미구현 현황표 PDF (2026-12-10 KST)

- [05 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/6725b5504a30492382feea807620f169c362436f/output/03-backend/05_API_구현_미구현_현황표_20261206.md) blob `9c48ad345cee099b85a29cf782410c46f13cc9cd` 기반 명사형 편집본. 원문에는 6.1절 최종 동결 기준 보완만 추가함. 12/6→동결 dev 변경43파일 중 API Router/main/config/schemas 변경0, 22개 초기 매핑 및 A10/C4/N8·신규8·서비스22/상태3/전체25 유지. 63.6%는 초기 작업표 기준 대응률이며 Notion 상세 전수 대조/학교 공식 분모·MVP 완료율 미확정. 최신 CI 3 Job success 및 사용자 실측·FINAL-DATA-06 구분 반영. 실제 API 호출/Runtime OpenAPI 추출·시험 재실행·제품/운영 변경 없음.
- PDF 문서 v1.1/템플릿 v1.2, A4 세로6/가로3 총9쪽, 원본 로고, 목차7항목/전용1쪽 및 실제 내부 링크 목적지 3/5/7/8/8/9/9, 원문 표68행 FNV-1a `716b2544` 일치, 기존 링크31개 순서/값 체크섬 `690298a2` 일치, 고유 외부 링크37개 실제 PDF 주석 확인, 25개 구현 Method+Path PDF 텍스트 확인, 페이지 밖 단어0. 전체 렌더 확인 후 전체/도메인 집계표 한 페이지 배치 및 재출력. 기존 누적 ZIP의 PDF6개/SQL1개 SHA256 일치 확인 후 동일 바이트 보존.
- 등록 예정 `output/pdf/05_API_Implementation_Status.pdf` — 453327 bytes, SHA-256 `a77f361b0453d7883d96f07d538513b90db069dd406887580599702a644d31d2`. 채팅 제공 `05_Trend_Leader_API_구현_미구현_현황표.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-03-04-05-06.zip`(PDF7개/SQL1개/SHA256SUMS). 로컬-연결 도구 간 PDF 바이트 전달 제약으로 바이너리 원격 등록 대기. 다음: 07 핵심 비즈니스 로직.

### FR-04-B-2 / 07 — 핵심 비즈니스 로직 설명서 PDF (2026-12-10 KST)

- [07 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/f4a45e968406bc51c5548c1f63448ad98f2413f0/output/03-backend/07_Core_Business_Logic_20261208.md) blob `560f4b4558ca5cfac3e27b71067a8825f84df5c9` 기반 명사형 편집본. feature/dev17594a4의 9개 원본 파일 줄 범위에 대한 15개 Python 발췌 재대조 15/15 일치, 총330줄(빈 줄 포함), 로컬 작업본 FNV-1a `08c64e2f` 일치. 기존 표18행 FNV-1a `e22facd5`, 근거 링크43개 FNV-1a `866c10dc` 일치. 기존 Mermaid 노드9/연결9를 Graphviz SVG로 변환하여 논리 연결 보존. 최종 개발 동결 보완만 원문 10.1절에 추가함. 제품 코드·정책 변경 없음.
- PDF 문서 v1.1/템플릿 v1.2, 원본 T&L 로고, A4 세로18쪽, H2 목차11개/전용1쪽, 실제 내부 목적지 3/4/5/7/9/10/12/14/16/17/18. PDF 텍스트에서 공백 정규화 후 발췌15개 모두 각 단일 페이지에서 일치, 외부 링크44개 PDF 주석 확인, 페이지 밖 단어0, 코드 제외 일반 서술의 다. 종결0. 첫 출력19쪽에서 BL06 도식/링크/코드 분리 문제를 수정해 최종18쪽 전체 렌더 확인. 기존 누적 ZIP PDF7개·SQL1개 manifest SHA256 일치 및 동일 바이트 보존. 제품 재시험·운영 요청·DB/서버/APK 변경·PR 병합 없음.
- 등록 예정 `output/pdf/07_Core_Business_Logic.pdf` — 499654 bytes, SHA-256 `f1ff5689d480d743d4a395ea68efb78a9dc7d57c2127d94355b559c3a222c763`. 채팅 제공 `07_Trend_Leader_핵심_비즈니스_로직.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-03-04-05-06-07.zip`(PDF8개/SQL1개/SHA256SUMS). PDF 바이너리 원격 등록 대기(로컬 파일 전달 경로 미확보). 다음: 08 화면 구현·미구현 현황표.

### FR-04-B-2 / 08 — 화면 구현·미구현 현황표 PDF (2026-12-10 KST)

- [08 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/0050efc261b38928ecb67b492f68c0c244c84ec7/output/04-frontend/08_화면_구현_미구현_현황표_20261206.md) blob `6075dc71f8ee2e027e28c6da2bfbf13585b882d4` 기반 명사형 편집본. 원문 7.1/8.1절에만 팀원 PR #105와 #113 통합 기여 및 FINAL-DATA-06 보완 추가. 13개 초기 시안 I8/P2/N3, 신규3, 기능11/고유Route13/Root상태2 유지. 최종 dev 대비 Frontend 변경0 확인. #105 커밋 작성 계정·변경 파일 및 최종 계정 화면/컴포넌트 5개 직접 확인. Git 작성 이력과 개인 단독 기여 동일시 금지. Figma 통합 원본 Git blob `31faaead2d5212d0ceb466837cbc70447e4dc747` 로컬 일치 및 4개 시안 발췌 삽입(실제 APK 캡처 아님). 최종 사용자 화면 원본 미확보로 PR #156 기록 근거, 12건 실측/24건 예상/신규 카드2개 구분. 공식 분모·전수 Acceptance 미확정 유지.
- PDF 문서 v1.1/템플릿 v1.2, A4 세로8/가로3 총11쪽, 목차8개/전용1쪽 및 목적지3/4/5/7/8/8/9/11 검증. 원문 7개 표 64행 체크섬 각각 일치(`f454578e`, `9bb7227e`, `93326923`, `e2c73927`, `c795afd8`, `e5acddd5`, `0145b66a`), 원문 고유 외부 링크50개 FNV-1a `899cde5e` 일치, 최종 PDF 고유 외부 링크62개 일치(URL 인코딩 정규화), 페이지 밖 단어0, 원본 로고 SHA256 일치. 첫 출력12쪽에서 집계표/시안 배치 개선 후 최종11쪽 전체 Poppler 렌더 확인. 이전 누적 ZIP PDF8개/SQL1개 manifest 해시 일치 및 동일 바이트 보존.
- 등록 예정 `output/pdf/08_Screen_Implementation_Status.pdf` — 591426 bytes, SHA-256 `c155c46f07d2826dac4c723f617a215c59d904b7ac691f5df04d32452329b7b3`. 채팅 제공 `08_Trend_Leader_화면_구현_미구현_현황표.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-03-04-05-06-07-08.zip`(PDF9개/SQL1개/SHA256SUMS). PDF 바이너리 등록 대기(로컬 파일 바이트 전달 제약). 신규 제품·운영 실행·PR 병합 없음. 다음: 09 API 연동 요청·응답 결과서.

### FR-04-B-2 / 09 — API 연동 요청·응답 결과서 PDF (2026-12-10 KST)

- [09 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/a5c10596d1cabe6ed3a54aedb63cfe3306afae4c/output/04-frontend/09_API_연동_요청_응답_결과서_20261206.md) blob `388316fb039f315c2630fd9c3108e68c24e5bb40` 기반 명사형 편집본. 원문 2.1/OBS-08/5.1 보완만 추가. 기존 22개 연동 인벤토리 행 FNV-1a `11ccf347` 일치, OBS-01~07 및 E2 예시 3개 유지. 12/6→동결 dev 변경43파일 중 Frontend/API/Schema/API test 경로 변경0. PR #105/#113 팀원·공동 통합 기여, 12건 DB/API 사용자 실측과 24건 예상 및 신규 카드2개 표시 구분. 최종 원본 HTTP 전문 및 전수 E2E 미확보. 새 API/DB/외부 공급 실행 또는 제품 변경 없음.
- PDF 문서 v1.1/템플릿 v1.2, A4 세로10/가로3 총13쪽, 목차8개/전용1쪽 및 목적지3/4/7/10/11/12/12/13 확인, 전체 렌더 확인, 페이지 밖 단어0, PDF 고유 외부 링크36개. 기존 누적 ZIP PDF9개/SQL1개 manifest SHA256 일치 및 동일 바이트 보존, 신규 포함 ZIP 무결성 확인.
- 등록 예정 `output/pdf/09_API_Integration_Results.pdf` — 423017 bytes, SHA-256 `05fdb2c1a8dea15870b42857c0d81c6c434a53faad35688e6793d50298bc14ef`. 채팅 제공 `09_Trend_Leader_API_연동_요청_응답_결과서.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-03-04-05-06-07-08-09.zip`(PDF10개/SQL1개/SHA256SUMS). PDF 바이너리 원격 등록 대기. 다음: 10 시스템 통합 진행 현황.

### FR-04-B-2 / 10 — 시스템 통합 진행 현황 PDF (2026-12-10 KST)

- [10 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/ae7c30351eb6a289a203dc554b05c086725d4a0d/output/05-integration/10_System_Integration_Status.md) blob `2fe0e178fab0f32187fb6c4c664015b5c3e74727` 기반 명사형 편집본. 원문 4.1/5.1 동결 보완만 추가. 최신 dev17594a4, 13번 기존 15개 ID·증거 분류 유지(사용자8/운영7, 코드 대응8/8, 과거 한정5/부분6/자동·번들1/운영 미실행1/실행·적격 미달1/과거 목표 미달1). 기존 표32행 FNV-1a `a1d0a40b`/`c3a4d7c2`/`bcd152b3` 일치(원본 15행 표는 PDF에서 사용자/운영 분할, 재결합 해시 일치). 기존 Mermaid 노드7/연결7(실선3·점선4) Graphviz SVG 변환. 팀원 계정·세션 연동 기여 및 FINAL-DATA-06 12건 DB/API 실측, 24건 예상, 신규 카드2개 표시, R20 신규 공급 미실행 분리. 최종 전수 E2E 및 자동 공급 성공 미확정 유지.
- PDF 문서 v1.1/템플릿 v1.2, 원본 로고, A4 세로7/가로3 총10쪽, H2 목차7항목/전용1쪽 및 실제 목적지3/3/4/5/8/10/10, 외부 링크21개 작업본과 PDF 주석 일치, 페이지 밖 단어0, Poppler 전체 렌더 확인. 기존 누적 ZIP PDF10개/SQL1개 manifest SHA256 일치 및 동일 바이트 보존.
- 등록 예정 `output/pdf/10_System_Integration_Status.pdf` — 444833 bytes, SHA-256 `6f09c261476d7e1b3e3612a5ff93a791a466ceb851e1d9a233354c1f6be8222a`. 채팅 제공 `10_Trend_Leader_시스템_통합_진행_현황.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-03-04-05-06-07-08-09-10.zip`(PDF11개/SQL1개/SHA256SUMS). PDF 바이너리 원격 등록 대기. 신규 테스트/API/DB/공급/운영/제품 변경 및 PR 병합 없음. 다음: 14 버그·이슈 리포트.

### FR-04-B-2 / 14 — 버그·이슈 리포트 PDF (2026-12-10 KST)

- [14 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/4f7d9208c223d595388a5797cf78200f10fda9f1/output/07-debugging/14_Bug_Issue_Report_20261208.md) blob `5eed381c664ed646959ac1b67b0a71d4d4cbd267` 기반 명사형 편집본. I01~I13 사례별 재현/원인/수정/검증/한계 및 원래 집계 유지(해결7/방어 검증3/보류1/개선·검증 중1/상태 복구·원인 미확정1). 기존 표19행 FNV-1a `7b557d66`/`6ec7b0b2` 일치. 원문 I11 보완 및 3.1/4절 동결 기록만 추가. 원문의 7개 CI 실행 상태 재조회 성공5/실패2 일치. 팀원 PR #105/#113 계정·세션 공동 통합 기여, FINAL-DATA-06 실측12/예상24/신규 카드2 분리. I10/I11/I13 상향 판정 없음; I11 추가 개선은 동결로 중단. 신규 재현·시험 실행 및 운영 변경 없음.
- PDF 문서 v1.1/템플릿 v1.2, 원본 로고 SHA256 일치, A4 세로10쪽, 목차4항목/전용1쪽 및 실제 목적지3/4/9/10, 13개 사례 설명 단일 페이지 내 배치, PDF 고유 외부 링크45개, 페이지 밖 단어0, Poppler 전체 렌더 확인. 최초 12쪽에서 사례 단위 자동 배치로 불필요한 여백 감소. 이전 누적 ZIP PDF11개/SQL1개 manifest SHA256 일치 및 동일 바이트 보존.
- 등록 예정 `output/pdf/14_Bug_Issue_Report.pdf` — 456909 bytes, SHA-256 `9a71799ff1845068bfadec6563e2e6d903203fc0cfddc0f32084195abb60e216`. 채팅 제공 `14_Trend_Leader_버그_이슈_리포트.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-03-04-05-06-07-08-09-10-14.zip`(PDF12개/SQL1개/SHA256SUMS). PDF 바이너리 원격 등록 대기. 제품/DB/서버 변경 및 PR 병합 없음. 다음: 15 CI/CD 구성 문서.

### FR-04-B-2 / 15 — CI/CD 구성 문서 PDF (2026-12-10 KST)

- [15 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/9480f58a59b0ae95d99a923134c8246d7a181807/output/08-ci-cd/15_CI_CD_Pipeline_20261208.md) blob `c9baf948268da33f0736d7e8a164a464999b7ce7` 기반 명사형 편집본. 원문 2절/7.1 동결 보완만 추가. 4개 표22행 FNV-1a `908b5f24`/`dbe4a261`/`725681f4`/`a4abb8cf` 일치. 기존 Mermaid 11노드/12연결(실선10·점선2)을 SVG로 재배치. 최신 dev YAML3개 및 EAS 설정 직접 재대조, CI3 Job/CD check1/Release2, CI3536 PASS·1 skip 및 별도 R20 smoke3, 기존 제품 Release #2 0ee1cefa와 공급 Runtime17594a4 구분. CI/Release run 및 Job 성공 재조회, B-1 승인 기반 반자동 CD 유지. FINAL-DATA-06 동결 및 12건 실측/24건 예상/카드2개 구분.
- PDF 문서 v1.1/공통 템플릿 v1.2, 원본 로고 SHA256 일치, A4 세로6/가로2 총8쪽, 목차7개/전용1쪽(표시 쪽 3/4/5/6/7/8/8), 외부 링크24개 작업본과 PDF 주석 일치, 페이지 밖 단어0, Poppler 전체 렌더 확인. 이전 누적 ZIP PDF12개/SQL1개 manifest SHA256 일치 및 동일 바이트 보존.
- 등록 예정 `output/pdf/15_CI_CD_Pipeline.pdf` — 438129 bytes, SHA-256 `72beb33aba45fd5c3e9b69a647a62901425921d3c57c81e9849af582a1d3ad6f`. 채팅 제공 `15_Trend_Leader_CI_CD_구성_문서.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-03-04-05-06-07-08-09-10-14-15.zip`(PDF13개/SQL1개/SHA256SUMS). PDF 바이너리 원격 등록 대기. 새 CI dispatch·GHCR 발행·배포·제품/DB/운영 변경 및 PR 병합 없음. 다음: 16 배포 가이드 완료 후 FR-04-B-3(11~13 통합 Test Report).

### FR-04-B-2 / 16 — 배포 가이드 PDF 및 개별 산출물 제작 완료 (2026-12-10 KST)

- [16 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/a1b1c44992a903321a1a7017ebfa27f3d92b622f/output/08-ci-cd/16_Deployment_Guide_20261208.md) blob `59ff38e717aafbb0e021b75b0219d66cadf84a14` 기반 명사형 편집본. 원문 2절/6.1/7절/8절 동결 보완만 추가. 7개 표45행 FNV-1a `0513db97`/`4e43a6bf`/`d5522ef1`/`ab43b7ce`/`63192149`/`9b92c645`/`953ac6f5` 일치, PowerShell 명령6줄 PDF 텍스트 보존 확인. dev17594a4, API Release #2 0ee1cefa, CD helper e7fd042c, 공급 Runtime17594a4 구분. EAS 설정3파일 직접 대조, CD-01~11 및 R20 실제 이력 보존. FINAL-DATA-06 12건 DB/API 사용자 실측, 24건 예상, 신규 카드2개 표시 구분. 재배포 및 신규 자동 공급 금지, 실제 rollback/최종 APK 전체 Acceptance 미확정 유지.
- PDF 문서 v1.1/공통 템플릿 v1.2, 원본 로고 SHA256 일치, A4 세로8/가로2 총10쪽, H2 목차9항목/전용1쪽 및 실제 목적지3/4/4/5/6/7/9/10/10, 고유 외부 링크22개, 페이지 밖 단어0, Poppler 전체 렌더 확인. 최초12쪽에서 불필요한 단독 문단 페이지를 줄여 10쪽으로 조정. 기존 누적 ZIP PDF13개/SQL1개 manifest SHA256 일치 및 동일 바이트 보존.
- 등록 예정 `output/pdf/16_Deployment_Guide.pdf` — 455817 bytes, SHA-256 `866995e2668d1e4ddf1e9883ab8c2b235f31755bd9df7d5bc63c9673b73aa37c`. 채팅 제공 `16_Trend_Leader_배포_가이드.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-03-04-05-06-07-08-09-10-14-15-16.zip`(PDF14개/SQL1개/SHA256SUMS). FR-04-B-2 개별 산출물13/13 PDF 제작 완료(03 부록 포함 PDF14개), 바이너리 원격 등록 및 최종 제출 승인 대기. 새 CI/SSH/DB/EAS/공급/배포/rollback 실행, 제품 변경 및 PR 병합 없음. 다음: 사용자 결정에 따라 FR-04-B-3(11~13 통합 Test Report), 이후 최종 통합 검토.

### FR-04-B-3-A / 11 — 단위 테스트 리포트 PDF (2026-12-10 KST)

- 사용자 확정: FR-04-B-3에서 11·12·13번을 별도 PDF 3개로 제작(기존 통합 PDF 1개 계획 대체). 기존 11-13_Integrated_Test_Report.md는 교차 검증 자료로 그대로 보존하며 요구 산출물16종/03 부록 포함 최종 PDF17개 예정. 순서 11→12→13, 이후 최종 통합 검토.
- [11 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/6309196f155291cbfa2dc5bd0cce396a1546f3d1/output/06-testing/11_Unit_Test_Report.md) blob `83747bd7c608b9b335b8bd9dcc6c27488ad62997` 로컬 Git blob 일치 확인. 명사형 PDF 작업본, 원문 3.1/6.1 보완만 추가. 두 표16행 FNV-1a `787b5b52`/`abb65c4d`, 통합 원문 두 표와 완전 일치. d5d3fb0→17594a4 변경26파일 중 대표 시험 경로3개 diff 재대조(분류/후보/예산), 최신 링크 추가 및 기존 근거 보존. CI #47988821396 정확 SHA, 3 Job 및 3 smoke step 성공 재조회. 3536 PASS/0 FAIL/1 SKIP은 단위·통합 혼합 집계이며 smoke 3개 및 과거 누적 수치 별도. 단위별 독립 수·skip 이유/경고 전수 원인 미확정 유지. 신규 시험·CI dispatch·운영 실행 없음.
- PDF v1.1/템플릿 v1.2, A4 세로5/가로1 총6쪽, H2 목차6항목/전용1쪽(쪽 번호3/3/4/5/5/6), 기존 로그8줄·명령6줄 PDF 텍스트 공백 정규화 일치, 외부 링크38개 작업본과 PDF 주석 일치, 페이지 밖 단어0, 원본 로고 SHA256 일치, Poppler 전체 렌더 검토. 최초8쪽에서 표 열 폭·내부 여백/페이지 경계 조정으로 6쪽, 본문/표 글자 크기 및 페이지 여백 유지. 기존 ZIP PDF14개/SQL1개 manifest SHA256 일치 및 바이트 보존.
- 등록 예정 `output/pdf/11_Unit_Test_Report.pdf` — 430669 bytes, SHA-256 `2f5e8d964ee4435614326045590e8b619289a2b982ae8676ca53d2f1a8e452d2`. 채팅 제공 `11_Trend_Leader_단위_테스트_리포트.pdf`, `Trend_Leader_PDF_GitHub_upload_01-02-03-04-05-06-07-08-09-10-11-14-15-16.zip`(PDF15개/SQL1개/SHA256SUMS). 전체 요구 산출물 PDF 14/16 완료, PDF 바이너리 원격 등록 및 최종 제출 승인 대기. 제품/운영 변경 및 PR 병합 없음. 다음: FR-04-B-3-B / 12 통합 테스트 결과서.

### FR-04-B-3-A 이후 제출용 PDF 정리 (2026-12-10 KST, 사용자 요청)

- 사용자 확정: 완료한 요구 산출물 14종(03 부록 포함 PDF15개)을 전체 검토하여 최종 제출 전 보완/확인/판정, 추가 증거 수집 계획, 남은 작업 순서 및 내부 제출 준비 문구를 제출용 PDF에서 제외함. 실제 구현/미구현·검증/미검증·과거 실패·운영 승인/안전 경계, 수치 및 기술적 근거는 보존함. Markdown 원문 및 통합 Test Report는 변경하지 않음. 향후 12/13에도 동일 출력 기준 적용.
- 05/09/10/11의 별도 후속 계획 절 삭제, 01의 README 갱신 권고 제거 및 참고 링크 보존, 08 검증 결과 중심으로 정리, 14 재발 방지 및 대응 현황 중심으로 정리, 07/16 내부 제출 준비 문구 제거. 02/03/03부록/04/06/15 PDF 6개와 SQL1개 기존 바이트 유지. PDF9개 수정, 총152→150쪽(09 13→12, 11 6→5), 나머지 페이지 수 유지. 수정 PDF 전체 Poppler 렌더, 목차·페이지 번호·내부 링크·페이지 밖 단어0 검증. 직접 편집본의 미수정 페이지 래스터 일치; 수정본 8개 외부 근거 링크 집합 보존, 11의 삭제된 마지막 절에만 있던 동결 인수인계 링크1개 제외. 이전 패키지 manifest 검증 및 새 manifest/ZIP CRC 검증 완료.
- 최신 누적 기준: `Trend_Leader_PDF_제출용_정리본_01-02-03-04-05-06-07-08-09-10-11-14-15-16.zip` (7,802,149 bytes; SHA-256 `43de26248be104a1d0d53f36d8686f90d726cb7797b25d9666b912b394dcd6e2`; PDF15개/SQL1개/SHA256SUMS). 아래 파일은 기존 제작 이력의 PDF 바이너리 해시를 대체하는 제출용 최신본임. 원본 패키지는 이력 보존. 다음 12·13 누적 작업은 반드시 이 정리본을 기반으로 수행. 바이너리 원격 등록 및 제출 승인 대기. 제품/운영/테스트 변경 및 PR 병합 없음.

| output/pdf 파일 | 쪽 | bytes | SHA-256 |
| --- | ---: | ---: | --- |
| `01_Development_Environment_Guide.pdf` | 10 | 634079 | `7c90ce30b5d8d6efb757680684729a7b865599cc197451838698fe1397d38b9a` |
| `05_API_Implementation_Status.pdf` | 9 | 470129 | `22c564976b22ea1ce59118ef0995dad743b6d3bcc124ee3ddf06ec2e751ec342` |
| `07_Core_Business_Logic.pdf` | 18 | 518187 | `9cc12644e48603c6454116c1087a52ec5527f42e27cc3015b6dd32f599a3beba` |
| `08_Screen_Implementation_Status.pdf` | 11 | 689385 | `50117594229a19a802842a9b009de4f9da105bf4a7fc77dc04bf5c9692989969` |
| `09_API_Integration_Results.pdf` | 12 | 415797 | `50cf8a41524b1f1e41fc0a7f1a53ea17fbfcd036b6aa3bf482790c0636aa24be` |
| `10_System_Integration_Status.pdf` | 10 | 393470 | `1f42c0f4eb5d3106af7215fad2b42d66ed54b7e56785403496272c6ff3f506a9` |
| `11_Unit_Test_Report.pdf` | 5 | 375330 | `5aa3345c01e2f7841a263fcb3b1ac53acbd1a667e28997f523f20632eef95d26` |
| `14_Bug_Issue_Report.pdf` | 10 | 401143 | `00e5163c9132f3db9cf0317cd9d0c7829ca039496f233140fcbb67e8193c243c` |
| `16_Deployment_Guide.pdf` | 10 | 2177570 | `f33ce7a24de60225775fe59ddac0f2aa620eee812430c9786e0b98841b99371b` |

### FR-04-B-3-B / 12 — 통합 테스트 결과서 PDF (2026-12-10 KST)

- [12 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/f614cf55444c5e9409deb135d775f1ff6e5a4402/output/06-testing/12_Integration_Test_Report.md) blob `cfc8da34f93b0d6e136653fc5d5d844f17125964`. 기존 7개 표45행 FNV-1a `87d1c199`/`46aded36`/`2d025fc5`/`1f521d9e`/`606b3fe9`/`ea5f079a`/`6c0ac14d` 일치. 통합 Test Report와 대표 영역8행/marker22행/관측7행 표 완전 일치(요약표와 smoke 스크립트 표는 서로 다른 표현이나 집계 일치). dev17594a4 및 CI 3 Job/3 smoke step success 재조회, 이전 근거 revision 대비 26파일 중 기존 시험/fixture/smoke 경로 변경 없음. 팀원 공동 통합 PR #105/#113 근거, FINAL-DATA-06 DB/API12건·신규 카드2건·예상24건 및 별도 SQLite/대역26 PASS 구분. 3536 혼합 PASS/1 SKIP과 standalone smoke3 및 내부22 확인점 중복 합산 금지.
- 사용자 확정 제출용 편집 기준 적용: 원문 7절의 남은 통합/시스템 검증 및 최종 제출 전 추가 작업 계획은 PDF 독립 절에서 제외, 기존 운영 관측·검증 범위·미확정 사실은 5~6절에 유지. 원격 Markdown의 역사적 원문 및 통합 Test Report 보존. 실제 DB 사용 I01~I06/Mock 계약 I07~I08 구분. PDF v1.1/템플릿 v1.2, A4 세로7/가로1 총8쪽, H2 목차6항목/전용1쪽(3/3/4/5/7/8), marker22개 및 최종 marker4개 PDF 텍스트 확인, 외부 링크28개 작업본과 PDF 주석 일치, 페이지 밖 단어0, 원본 로고 SHA256 일치, Poppler 전체 렌더 검토. 마지막 결론 단독 페이지 대신 회귀 증거와 함께 배치.
- 등록 예정 `output/pdf/12_Integration_Test_Report.pdf` — 434861 bytes, SHA-256 `af8086c7d978b46ad57004bd70e8b556a8ce19254007bba92a74fb976a200e44`. 채팅 제공 `12_Trend_Leader_통합_테스트_결과서.pdf`. 최신 누적 `Trend_Leader_PDF_제출용_정리본_01-02-03-04-05-06-07-08-09-10-11-12-14-15-16.zip`(8,165,063 bytes, SHA-256 `742da00e675f353a2c9cb640bb99b55c0a539f737b458035a8c1183b0c7bbc28`, PDF16개/SQL1개/SHA256SUMS). 직전 제출용 정리본 PDF15개/SQL1개 바이트 및 SHA 보존, 새 manifest/CRC 검증 완료. 전체 요구 산출물 PDF 15/16 완료, 바이너리 원격 등록 및 최종 제출 승인 대기. 신규 시험·CI dispatch·운영 변경·PR 병합 없음. 다음: FR-04-B-3-C / 13 시스템 테스트 결과서.

### FR-04-B-3-C / 13 — 시스템 테스트 결과서 및 16종 PDF 제작 완료 (2026-12-10 KST)

- [13 작성 기준 원문](https://github.com/Trend-Leader-capstoneProject/design/blob/4a5540db4ef3f1eaec0ba5fe058cff1962603bd8/output/06-testing/13_System_Test_Report.md) blob `0e6533c8afdefa33a241d9cc67a49bfda616d9a7`. 원문4표43행 및 통합 원문 완전 일치, 10번 15개 ID·시나리오·상태·관측 일치. PDF 원문 3표28행 FNV-1a `e48bbaf2`/`97f81d1d`/`3f347ec2` 완전 일치; 15행 Acceptance 기준 요약/실행 지시 열 제외, 결과 상태 O03 문구만 미확인으로 정규화한 ID·결과 FNV-1a `b7018b52` 일치. 15개 ID 모두 유지. 과거 한정 PASS5/부분6/자동·번들1/미실행1/실행·적격미달1/과거 목표미달1 분류 유지. 5/15는 최종 E2E 통과율 아님. 최신 CI3536 혼합 PASS/skip1, 3 Job 및 R20 smoke3 step success 재조회, 11·12번 동일 증거. FINAL-DATA-06 DB/API12건 실측·신규 카드2개·예상24건 및 별도26 PASS, 팀원 PR #105/#113 공동 통합 기여 구분. 신규 시험/CI dispatch/운영 변경 없음.
- 사용자 제출용 편집 기준 적용: 원문 4절 실행 계획을 검증 기준·관측 결과로 요약, 6절 실제 기록 표 유지 및 빈 양식 제외, 7절 후속 작업 제외/근거 링크 유지. 기존 Markdown/통합 Test Report 원문 보존 및 3.1/5.1/편집 기준 추가만 수행. PDF v1.1/템플릿 v1.2, A4 세로5/가로2 총7쪽, H2 목차7개/전용1쪽(3/3/4/5/6/7/7), 외부 링크22개 작업본과 PDF 주석 일치, 페이지 밖 단어0, 원본 로고 SHA256 일치, 전체 Poppler 렌더 검토. 최초9쪽에서 표 통합 및 셀 내부 여백 조정으로 7쪽, 글자 크기와 페이지 여백 유지.
- 등록 예정 `output/pdf/13_System_Test_Report.pdf` — 428686 bytes, SHA-256 `8933edb4bba69ea01b8c088dff854c585633a300dfc25825e1b18bd22b1ac845`. 채팅 제공 `13_Trend_Leader_시스템_테스트_결과서.pdf`. 최종 누적 `Trend_Leader_PDF_제출용_정리본_01-02-03-04-05-06-07-08-09-10-11-12-13-14-15-16.zip`(8,524,162 bytes, SHA-256 `ad3468e4ac3edab6ecb976c478d4c73e859bb529a2a0e534a4357f8020596a23`, PDF17개 총165쪽/SQL1개/SHA256SUMS). 직전 제출용 정리본 PDF16개/SQL1개 바이트 및 SHA 보존, 새 manifest/CRC 검증 완료. FR-04-B-3 분리 PDF3종 제작 완료, 전체 요구 산출물16/16 PDF 제작 완료(03 부록 포함17개). 다음: 최종 산출물 통합 검토 및 바이너리 원격 등록/제출 준비. 제품 코드/운영 변경 및 PR 병합 없음.

### FR-04 Final Review — 최종 제출용 PDF 통합 검토 완료 (2026-12-10 KST)

- 사용자 요청에 따라 요구 산출물16종 및 PR 이력 부록(PDF17개/165쪽) 전체의 정합성·내부 작업 메모·실제 렌더링 검토. 제출용 작업명/템플릿 버전/출력 이력/채팅 및 제출 준비 표현을 정리하고 기술적 검증 근거·수치·미검증 사실·운영 안전 경계 유지. 이전 직접 PDF 편집의 CFF subset 한글 표시 결함 발견(특히 08번 p11). 01/05/07/08/16 관련 편집 영역 복구 및 정상 글꼴 임베딩. PDF15개 수정, 42쪽 변경/123쪽 동일 렌더링, 03 PR 이력 부록·10번 PDF 및 SQL 원본 바이트 유지. 기존 Markdown 원문 및 통합 Test Report 변경 없음.
- 실제 ZIP PDF 표 대조: 05/06/09 서비스 API22 method/path 일치, 06 상태 확인3 추가 총25. 초기 API14/22(63.6%), 화면8/13(61.5%)는 역사적 설계 대응 비중. SQL17테이블/116컬럼/17PK/18FK/20UNIQUE/2CHECK/11 비유니크 인덱스, 원격 Git blob 02feecaa7d73a4e4d7bda84203b607b5f1e418ac 일치. dev17594a4 CI3536 mixed PASS/0FAIL/1SKIP, 별도 smoke3/3 및 내부22확인점, Release #2 0ee1cefa 성공 재조회. 10/13 시스템 시나리오15개 상태 일치(과거 한정 PASS5, 부분6, 나머지4 분류 각1); 최종 E2E 통과율 아님. FINAL-DATA-06 DB/API12건 실측 및 신규 카드2개 관측, 전체24건 예상치 유지.
- feature PR155개/merged150/closed-unmerged2/open3, branches40 재조회 일치. #155 head는 4274ff6으로 변경되었으나 과거 부록의 기준 시점 기록 보존. #150/#156 유지. feature/design public 확인; 모든 외부 URL의 실제 접속 및 수신자 권한 전수 검증은 미수행. PDF165쪽 전체 재열기/텍스트 추출, 117 H2 목차 목적지/표시 쪽 번호, 내부 링크810, 외부 고유 URL506 보존, 페이지 밖 텍스트0, 수정42쪽 Poppler 렌더 재검토. 일반 credential 패턴 검사 일치0(완전한 비밀 검증 보장은 아님). 일부 PDF 저장 과정의 부가 메타데이터 경고 후 최종 재열기/렌더링 통과, 전자서명·출처 메타데이터 별도 검증 없음.
- 최종 누적 `Trend_Leader_최종_제출용_산출물_Final_Review.zip` — 9,181,543 bytes, SHA-256 `4c4a8c2a0e9ec7543611ce45b97b254b4240d20937b26a2f931280b68ef82b22`. PDF17개/165쪽, SQL1개, SHA256SUMS(18개 payload 검증, ZIP CRC PASS). 이전 누적 ZIP 및 PDF 해시를 대체하는 최종 제출용 패키지; 아래 최신 해시와 ZIP manifest 기준. 제출용 PDF에는 검토 과정 메모를 추가하지 않음. PDF 바이너리 원격 등록 및 최종 제출 승인 대기. 신규 테스트/CI dispatch/제품/운영 변경·PR 병합 없음.

| output/pdf 파일 | 최신 SHA-256 |
| --- | --- |
| 01_Development_Environment_Guide.pdf | `00506766e9da3188da35acf114770c6b5003d1efe99b13915f77915f28e26ac2` |
| 02_System_Architecture.pdf | `1395a12834098b95083c4f6cadb4c06d5b35320c25a9f38fb7658b12439a9634` |
| 03_Git_Repository_Collaboration.pdf | `156d290c5fe5015da80ef047a67b7b305b439d7b733025eed93dab265bfae56c` |
| 03_PR_Branch_History.pdf | `f18190728ab22bb51f8b7484eb88659f07b43c52bd6aa35e93ad86c1a3422661` |
| 04_DB_Schema_DDL.pdf | `cd02dca18fe9cd507ae5478ea9e20372e38cab064bc15e95e4192b1050818477` |
| 05_API_Implementation_Status.pdf | `b92880667ae0795356164441c10dd8edd272366b9189bf050f3c44a578eeca69` |
| 06_API_Specification.pdf | `cb0f4f649624ff4a737d32d61efcb4e3b624ee0682014f965a72ec8b85182f2a` |
| 07_Core_Business_Logic.pdf | `abe9376dbec35ac10620d7b1f914f2440ace900042423e4b01e4cc90b1e7bfed` |
| 08_Screen_Implementation_Status.pdf | `012f1321f2704436813990e8dd5e9b0d116d068e31c7071e76948443d5c3d419` |
| 09_API_Integration_Results.pdf | `3a33e7d06a6f8f9d3f19bc1cc78d9c5aca06a8aeda80ff55a9f1b3341fba7ab4` |
| 10_System_Integration_Status.pdf | `1f42c0f4eb5d3106af7215fad2b42d66ed54b7e56785403496272c6ff3f506a9` |
| 11_Unit_Test_Report.pdf | `d38eb3474fab884c088440ac8dcacc48c75e34827ba79459b48e2c791338daa2` |
| 12_Integration_Test_Report.pdf | `15176493c696ad2d2ee4effa97b3862d9d6a5bb3204c7e6de2921a92e67ba356` |
| 13_System_Test_Report.pdf | `a15e24c3942736e3e78ab2425316c84f6da448eeeefbe22a8d903c4abda5b476` |
| 14_Bug_Issue_Report.pdf | `f678e2585fec305a10654ea64ee3d5f7a17a20e7c59845a57b3610d8e4d25025` |
| 15_CI_CD_Pipeline.pdf | `49c09ba7b6e09db598988a2dce6efd62b1cc45115372c9b89fdfda2896137c14` |
| 16_Deployment_Guide.pdf | `958c472ea5e83a05b4615abaa0165f2a9f83b5147fa3253628fd7b77a1c969a2` |

### 최종 PDF 서체 및 중첩 교정 (2026-12-10 KST)

- 사용자 요청 범위에 따라 기존 Final Review PDF17개/165쪽의 문자 중첩 및 삽입 텍스트 서체만 전수 검사·교정. 01번 p10의 활/검, 07번 p18의 신 등 중복 3글자는 기존 PDF 텍스트 명령 자체를 제거. 삽입 텍스트 78개 run을 Noto Sans CJK KR 원본 글리프 기반 임베딩 Regular/Bold로 통일. 기존 도식/코드 서체 의도 유지. 15개 PDF/42쪽 변경, 나머지123쪽 기존 픽셀 일치, 2개 PDF 및 SQL 원본 바이트 보존. 전체 비공백 문자 집계는 중복3개 제외 동일, 링크1635개 원래 속성 및 목적지 일치. 동일 baseline의 중첩 후보 검사0, 수정42쪽 Poppler 렌더 성공/경고0. 하단은 원래 학기 정보와 페이지 번호만 유지하고 수정 이력 문구0. 본문 수치·판정·목차·페이지 구성 변경 없음.
- 최신 채팅 제공 `Trend_Leader_최종_제출용_산출물.zip` — 9,561,893 bytes, SHA-256 `14099b30df541717687ac3d86ad93457d63e2d24a3a8543a97323170cd140504`. PDF17개/165쪽·SQL1개·SHA256SUMS, 18개 payload SHA 검증 및 ZIP CRC PASS. 직전 Final Review 패키지의 바이너리 해시를 아래 값으로 대체함. 원문 변경 없음, PDF 바이너리 원격 등록 및 최종 제출 승인 대기.
- 재조회 시 feature/dev c160677e5c7d6f65e5f7033b8e3479ce3e79425a, 기존 17594a4 대비 README.md 및 docs/prompt/Trend_Leader_Current_Work.md만 변경. #155/#156 병합 및 #150 미병합 종료, 열린 PR0 확인. 이번 서체 교정 범위에서 기존 PDF의 검증 기준 시점/PR 역사적 기록은 유지함. 제품 코드/운영 변경 및 PR 병합을 이번 작업에서 수행하지 않음.

| output/pdf 파일 | 최신 SHA-256 |
| --- | --- |
| 01_Development_Environment_Guide.pdf | `b3db118a529ba4862f9186540bb08ef21bb69f7d1e19af5564f9e6124530abb8` |
| 02_System_Architecture.pdf | `6e4d02b20dc03e2e7f48e47444eff7da114dad3bf1bf18da34eae477a869e195` |
| 03_Git_Repository_Collaboration.pdf | `782febf979917150a4f83e77306fcf0d95cf00469892e1490f141fe56fe8dd2c` |
| 03_PR_Branch_History.pdf | `f18190728ab22bb51f8b7484eb88659f07b43c52bd6aa35e93ad86c1a3422661` |
| 04_DB_Schema_DDL.pdf | `6af1bacd9384fa04c37654575bde6e8a30a5048d1f90f203bf175bbff1f882af` |
| 05_API_Implementation_Status.pdf | `0a713ad7c61fcc7d3868e2f63ff87ac25ae7ebe5af400f8d268b1f92ba43c7cf` |
| 06_API_Specification.pdf | `e90aad23168fcfe6d41c06068f3146a6558e0be00dd3b5ba7523a2221a1de0de` |
| 07_Core_Business_Logic.pdf | `63062dc9dbf5d1f8c982b84c3d9b8bc222cb3b9a5d48d886a93523a341e67c06` |
| 08_Screen_Implementation_Status.pdf | `17c752060c8358174cfd64c60d9073449475af1182dabce89a6acc335353a3d5` |
| 09_API_Integration_Results.pdf | `3c9190c9d07b549de8b393f8893c3afc3b4b776e2ba5c4102e29bfd183ff96ed` |
| 10_System_Integration_Status.pdf | `1f42c0f4eb5d3106af7215fad2b42d66ed54b7e56785403496272c6ff3f506a9` |
| 11_Unit_Test_Report.pdf | `1d3874d68ef28d1ffbf0018908b8d36a85383e6b70ea303f732bbf9ac73089fe` |
| 12_Integration_Test_Report.pdf | `351f9aba1b3491357077f06a4f4feec1b2b8a9b8972d365c463948d04e15ff95` |
| 13_System_Test_Report.pdf | `0ef6b3f667ca48ba40294fde15c0236ceb14c96ea0b9d8911e6c684e4f1555c6` |
| 14_Bug_Issue_Report.pdf | `2b20def6ed2f37666f02eccb0df2230e1831bc4329bba9fd467fee4fa9def842` |
| 15_CI_CD_Pipeline.pdf | `ef2fd7c51d5ab2b5df23375b4aeb6b69a245e35667848a532dc5ed99a0c3056b` |
| 16_Deployment_Guide.pdf | `cc4e11d9e01fa3a213ccb89bbcadb80f4cddbfc88f9b040abf0ff89ff3eeb771` |

### 08번 실제 앱 UI 캡처 보완 (2026-12-10 KST)

- 사용자 제공 실제 앱 JPEG12장(1080×2111)을 08번 PDF 9절/12~16쪽에 수록. 인증2·트렌드3·계정2·프로필3·설정2 화면 및 상태로 구분. 원본 JPEG12개 SHA-256이 PDF 추출 이미지와 동일. 기존 11쪽의 목차 신규 항목/쪽 번호 및 캡처 미확보 문장만 보완, 그 외 기존 영역 2x 렌더 픽셀 일치. 기존 링크·named destination17개 보존, 새 목차 링크 추가 및 북마크 확인. Noto Sans CJK KR, 기존 헤더·푸터, 추가5쪽 Poppler 렌더 확인. 새 화면 집계·실기기 전체 검증 판정 변경 없음.
- `output/pdf/08_Screen_Implementation_Status.pdf` 최신 16쪽, 5,615,340 bytes, SHA-256 `3bd8f80a3e410f48118f3c2dd3411e9b1773720ad027f43214801a552db07731`. 채팅 제공 `08_Screen_Implementation_Status.pdf` 및 `Trend_Leader_최종_제출용_산출물_UI포함.zip` — 13,528,816 bytes, SHA-256 `011e6fb419e5f9285086c848b389895e1e7f0413237761ce5dcbf7f2aab0b3b9`. PDF17개/170쪽, SQL1개, SHA256SUMS, 기존 08번 외 payload17개 바이트 동일, 18개 payload SHA 및 CRC 검증 완료. 직전 제출용 패키지 대체. 제품 dev c160677 유지/열린 PR0 재조회, 신규 테스트·운영 변경·PR 병합 없음. 바이너리 원격 등록 대기.

- 사용자 요청에 따라 08번 PDF 마지막 16쪽 제목의 ` (계속)`만 제거. 기존 글꼴·이미지·목차·링크·나머지 15쪽 픽셀 및 마지막 쪽 제목 이외 렌더 동일 확인, Poppler 재렌더 성공. 최신 PDF `08_Screen_Implementation_Status_최종.pdf` 5,615,329 bytes, SHA-256 `d5f1c78eb9926a2caf7ef93aa30054173f963f91b9b6e92f5c9bdc8ffc2666fc`; ZIP `Trend_Leader_최종_제출용_산출물_UI포함_최종.zip` 13,528,800 bytes, SHA-256 `8c0755fb18a67b814b0effc59c7233b3911fe5584606a606243305b1b5befef3`. 기존 08번 외 17개 payload 바이트 유지, manifest 18개 SHA 및 CRC PASS. 직전 UI 포함본 대체. 바이너리 등록 대기. 제품 및 운영 변경 없음.

## 관리 기준

- 요구 산출물 01~16 번호를 유지하고, 필요한 자료가 생길 때만 파일 또는 하위 폴더를 추가한다.
- 각 자료에 기준 날짜, 대상 저장소/브랜치/커밋, 설계와 구현 상태, 검증 근거 및 미검증 사항을 명시한다.
- 원본 설계·코드·테스트는 중복 복사보다 근거 링크를 우선한다. 제출용 내보내기 파일은 필요할 때 추가한다.
- 설계 완료, 구현 완료, 자동 검증, 실환경 검증, 제출 준비를 구분한다. 기존 보고서는 기준일을 보존하며 새 검토 결과를 명시적으로 갱신한다.
- 공개 저장소에 실제 자격증명, 토큰, 비밀값, 개인정보, 비공개 운영 자료를 포함하지 않는다.
- 문서 변경은 프로젝트 GitHub 쓰기 안전 정책과 통합 승인 절차를 따른다.

## 이후 산출물 작성 순서

12월 12일 23:55 제출 공지 기준으로 최종 PPT, API 명세서 또는 전체 시스템 개략도, 개발 환경 문서, Test 문서를 우선 준비한다. 코드 링크 및 기존 작성 산출물도 제출한다. 16종 작성본을 보존하며 Final Review에서 문서 정합성, 링크·부록·민감정보, 최신 실행 증거 및 최종 제출 형식을 순차 확인한다. PPT 파일 형식/전시 자료 인정 여부는 교수 확인 대상이다. 기존 16종 전체를 최종 제출 완료로 간주하지 않는다.
