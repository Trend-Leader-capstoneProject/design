# Trend Leader — Design

**관심사 기반 개인화 트렌드 큐레이션 앱 | 설계 및 제출 산출물 저장소**

이 저장소는 초기 기획, DB/IA/UI 설계, 발표 자료 및 캡스톤 제출 산출물을 관리합니다. 실제 앱 코드와 개발 환경은 [feature 저장소](https://github.com/Trend-Leader-capstoneProject/feature)에서 관리합니다.

> 2026-12-08 기준. 기존 설계 원본은 역사적 기록이며 현재 구현 계약 및 실제 운영 검증을 대체하지 않습니다.

## 1. 2학기 제출 산출물

**[산출물 인덱스](output/README.md)** — 필수 제출물 및 추가 작성 자료의 관리 진입점입니다.

| 번호 | 자료 | 상태 |
| --- | --- | --- |
| 01 | [개발 환경 가이드](output/01-development-environment/01_Development_Environment_Guide_20261208.md) | 검토용 작성본 |
| 02 | [전체 시스템 개략도](output/01-development-environment/architecture/02_Architecture_Description.md) | SVG 및 Draw.io |
| 03 | [Git Repository 및 협업 관리](output/01-development-environment/03_Git_Repository_Collaboration_20261208.md) | 실제 PR·Branch·협업 이력 |
| 04 | [DB 스키마 DDL](output/02-database/04_DB_Schema_Description_20261208.md) | 최신 Migration 기반 DDL 및 설명 |
| 05 | [API 구현·미구현 현황표](output/03-backend/05_API_구현_미구현_현황표_20261206.md) | 초기 작업표 대비 |
| 06 | [API 명세서](output/03-backend/06_API_Specification_20261208.md) | 최신 Router·Schema·오류 계약 |
| 07 | [핵심 비즈니스 로직](output/03-backend/07_Core_Business_Logic_20261208.md) | 실제 코드·설계 판단·검증 근거 |
| 08 | [화면 구현·미구현 현황표](output/04-frontend/08_화면_구현_미구현_현황표_20261206.md) | Figma 통합 시안 대비 |
| 09 | [API 연동 요청·응답 결과서](output/04-frontend/09_API_연동_요청_응답_결과서_20261206.md) | 기존 증거 및 추가 수집 계획 |
| 10 | [시스템 통합 진행 현황](output/05-integration/10_System_Integration_Status.md) | 공통 시나리오 현황 |
| 11 | [단위 테스트 리포트](output/06-testing/11_Unit_Test_Report.md) | 최신 CI 및 단위 시험 범위 |
| 12 | [통합 테스트 결과서](output/06-testing/12_Integration_Test_Report.md) | API–DB 및 R20 격리 검증 |
| 13 | [시스템 테스트 결과서](output/06-testing/13_System_Test_Report.md) | 기존 증거·최종 Acceptance 계획 |
| 14 | [버그·이슈 리포트](output/07-debugging/14_Bug_Issue_Report_20261208.md) | 실제 문제 해결 및 방어 검증 사례 |
| 15 | [CI/CD 구성 문서](output/08-ci-cd/15_CI_CD_Pipeline_20261208.md) | 실제 Workflow·CI·Release 증거 |
| 16 | [배포 가이드](output/08-ci-cd/16_Deployment_Guide_20261208.md) | Lightsail·GHCR·EAS 및 승인 기반 운영 |

최종 PPT와 Test 문서는 인덱스에서 후속 상태를 관리합니다. 위 목록은 작성 현황이지 최종 제출 완료를 의미하지 않습니다. 12/12 23:55 제출 공지 기준으로 필수 자료를 우선 정리합니다.

### 전체 시스템 개략도

![Trend Leader System Architecture](output/01-development-environment/architecture/02_System_Architecture.svg)

[Draw.io 원본](output/01-development-environment/architecture/02_System_Architecture.drawio) · [SVG 원본](output/01-development-environment/architecture/02_System_Architecture.svg) · [설명 및 검증 범위](output/01-development-environment/architecture/02_Architecture_Description.md)

현재 구현 및 마지막 확인 배포 상태를 구분한 논리 개략도입니다. 공급 점선 경로는 조건부 실행 구조이며 모든 공급원의 운영 활성화를 의미하지 않습니다.

## 2. 설계 자료 찾아보기

| 경로 | 용도 |
| --- | --- |
| [docs/idea](docs/idea) | 초기 아이디어 및 기획 |
| [docs/DB](docs/DB) | ERD, 스키마 결정 및 초기 SQL |
| [docs/output](docs/output) | 기존 설계 산출물(IA, FlowChart, API) |
| [docs/arch](docs/arch) | 아키텍처 및 설계 검토 |
| [docs/UI_UX](docs/UI_UX) | UI/UX 설계 |
| [figma_UI_UX/figma_img](figma_UI_UX/figma_img) | Figma 시안 |
| [figma_UI_UX/source](figma_UI_UX/source) | UI 원본 자료 |
| [storyboard](storyboard) | 사용자 흐름 |
| [logos](logos) | 로고 및 브랜드 |
| [docs/presentation](docs/presentation) | 발표 및 당시 진행 기록 |
| [use_submit](use_submit) | 기존 제출 자료 |
| [output](output) | 2학기 제출용 정리 자료 |

`docs/output/`은 기존 설계 원본, 루트 `output/`은 2학기 제출용입니다. Figma 시안과 실제 실기기 캡처는 구분합니다.

## 3. 구현 및 개발 문서

- [feature 저장소](https://github.com/Trend-Leader-capstoneProject/feature): Backend, Frontend, Migration, 테스트 및 CI/CD
- [feature/dev](https://github.com/Trend-Leader-capstoneProject/feature/tree/dev): 개발 통합 기준과 최신 README
- [기능별 확정안](https://github.com/Trend-Leader-capstoneProject/feature/tree/dev/docs/designs-feature): 승인된 설계와 API 계약
- [현재 작업 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/dev/docs/prompt/Trend_Leader_Current_Work.md): 개발 및 검증 상태
- [개발 환경 가이드](output/01-development-environment/01_Development_Environment_Guide_20261208.md): 제출용 환경 및 협업 정리

실행 명령·환경변수·DB 권한·현재 API 계약은 feature의 최신 원본을 참조합니다. 같은 실행 절차를 별도로 복제하여 갱신하지 않습니다.

## 4. 관리 원칙

설계와 구현, 코드 통합과 실제 배포, 자동 테스트와 실기기 검증을 구분합니다. 산출물은 기준일과 대상 revision을 기록하며 승인된 변경을 PR로 반영합니다. 실제 자격증명·개인정보·운영 데이터를 공개 제출 자료에 포함하지 않습니다.

개편 전 README는 [이전 고정본](https://github.com/Trend-Leader-capstoneProject/design/blob/b62fd5c984700605635927f4a11eaa21f3a18741/README.md)으로 보존합니다. 해당 실행 예시는 역사적 기록이며 현행 개발 절차로 사용하지 않습니다.

## License

본 프로젝트는 강남대학교 컴퓨터공학부 졸업작품 팀 프로젝트로 진행 중입니다.
라이선스 정책은 추후 팀 내부 협의 후 결정합니다.
