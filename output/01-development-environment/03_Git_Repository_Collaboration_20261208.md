# Trend Leader — 03 Git Repository 및 협업 관리

> v1.0 역사적 본문 | 2026-12-08 KST | feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> 2026-12-10 KST v1.1 제출용 보완: 아래 기존 통계는 12/8 역사적 스냅샷이며 최신 동결 시점은 2절 보완 및 7절 인수인계를 우선함. [12/10 PR·브랜치 이력 부록](03_PR_Branch_History_20261210.md).
> [PR·브랜치 이력 부록](03_PR_Branch_History_20261208.md) · [01 개발환경](01_Development_Environment_Guide_20261208.md) · [15 CI/CD](../08-ci-cd/15_CI_CD_Pipeline_20261208.md)

## 1. 저장소 역할

| 저장소 | 역할 | 확인 기준 |
| --- | --- | --- |
| [feature](https://github.com/Trend-Leader-capstoneProject/feature) | Backend/Frontend/DB Migration/테스트/운영 도구 및 설계 확정안 | main 기본 브랜치, dev 통합 기준 `17594a4` |
| [design](https://github.com/Trend-Leader-capstoneProject/design) | 초기 기획·ERD·IA·Figma·발표 및 제출 산출물 | main `b62fd5c`, 산출물 작업 [PR #1](https://github.com/Trend-Leader-capstoneProject/design/pull/1) open |

두 저장소의 현재 PR 수를 합산하지 않는다. feature 공개 저장소 생성일 2026-06-25 KST, 최초 PR 2026-06-25, 마지막 확인 PR 2026-12-08. design PR #1은 산출물 작성 중이며 main 통합 완료가 아니다. 공개 링크는 코드 제출 진입점이며 운영 자격증명 및 사용자 데이터는 Git 관리 대상이 아니다.

## 2. 실제 PR 및 Branch 통계

GitHub REST API의 feature pulls(state=all, created asc, per_page=100, page1=100/page2=54) 및 branches(per_page=100, 39개)를 조회. PR number 중복 없이 154건. #1~155 중 #112는 목록에 없고 개별 pulls/112 조회 404; 누락 원인은 단정하지 않으며 155를 전체 PR 수로 간주하지 않는다. 상태는 merged_at 우선, 나머지는 open/closed로 분리했다.

| 항목 | 수치 |
| --- | ---: |
| PR 전체 | 154 |
| merged | 150 (97.4%) |
| closed without merge | 2 |
| open | 2 |
| 현재 원격 branch refs | 39 |
| PR Head 고유 이름 | 86 |
| PR Head 이름 중 현재 존재 | 32 |
| PR Head 이름 중 현재 부재 | 54 |
| 현재 branch 중 PR Head 이력 미발견 | 7 |

54개는 PR의 head.ref와 현재 refs 비교 결과이며 실제 삭제 이벤트의 수가 아니다. 이름 재사용/rename, PR 없는 삭제, 강제 history 변경, 로컬 미push 작업은 확인 범위 밖. 브랜치 ref가 없어도 PR metadata, 변경 diff, merge_commit_sha 및 도달 가능한 commit은 남을 수 있다. 모든 과거 commit이 영구 보존되거나 삭제 ref를 복구할 수 있다는 보장은 하지 않는다. 현재 브랜치 복원이나 삭제는 필요 없다. [전체 PR](https://github.com/Trend-Leader-capstoneProject/feature/pulls?q=is%3Apr) · [현재 브랜치](https://github.com/Trend-Leader-capstoneProject/feature/branches).

### 12/10 개발 동결 시점 최신 스냅샷

GitHub REST API 재조회 pulls 100+55 및 branches40. 155개 고유 PR, merged150(96.8%), 미병합 종료2, open3(#150 draft/HOLD, #155 open, #156 draft/open). head 고유87, 현재 존재33/부재54, 현재 branch 중 PR Head 이력 미발견7. 12/8 대비 문서 PR #156 하나와 원격 브랜치 하나가 추가됐으며 제품 병합 수는 불변임. 월별 12월13개(기존12), 총155개. 대상 dev83개(병합79), 나머지 base별 수치 불변. main `6ddecf3`, dev `17594a4` protected=true. 전체 155개의 opener는 한 GitHub 계정으로 확인됐으며 개인 기여량과 동일시하지 않음. [최신 전체 PR/ref 스냅샷](03_PR_Branch_History_20261210.md).

### 월별 생성 PR (KST 생성일 기준, 12/8 스냅샷)

| 월 | PR 수 |
| --- | ---: |
| 2026-06 | 5 |
| 2026-07 | 43 |
| 2026-08 | 20 |
| 2026-09 | 6 |
| 2026-10 | 5 |
| 2026-11 | 63 |
| 2026-12 | 12 |
| 합계 | 154 |

### 대상 브랜치별 실제 PR (12/8 스냅샷)

| base | 전체 | merged |
| --- | ---: | ---: |
| `dev` | 82 | 79 |
| `feat/my-info-account-auth` | 1 | 0 |
| `feat/responses-live-mvp-20261116` | 1 | 1 |
| `feature/orm` | 1 | 1 |
| `integration/account-mvp-20261115` | 3 | 3 |
| `main` | 66 | 66 |
| 합계 | 154 | 150 |

이는 개발 활동 및 통합 이력의 집계이며 구현 기능 수, 작업 시간 또는 개인 기여율이 아니다.

## 3. Branch 및 협업 방식

현재 main 및 dev 모두 GitHub API protected=true. 역사적으로 초기에는 dev→main 및 초기화 브랜치→main 통합이 많았으며, 이후 기능·수정·문서 브랜치→dev 중심으로 발전했다. 일부 작업은 기능/통합 후보 브랜치에 먼저 병합한다. main은 최신 dev 전체와 동일하지 않다. 배포 승인과 통합 승인 역시 구분한다.

~~~mermaid
flowchart LR
  A["기능·수정·문서 브랜치"] --> P["PR / Diff / 테스트"]
  P --> D["dev 통합"]
  D --> C["push CI"]
  C --> R["별도 승인 release / 배포"]
  D -. "승인된 범위만" .-> M["main"]
  A -. "필요 시" .-> I["통합 후보 브랜치"]
  I --> P
~~~

- 기능별 확정안 → 구현·테스트 → 최신 dev 대비 변경 검토 → PR → 사용자 승인 통합 → 로컬 동기화. 실제 과거 작업의 방식은 PR에서 확인하며 현재 정책을 전체 역사에 소급하지 않는다.
- 기본 브랜치 전환 방식 및 불필요한 worktree 최소화, force push/통합 브랜치 직접 변경/기존 브랜치 삭제는 별도 승인. 브랜치 정리는 보존해야 하는 변경·PR을 먼저 확인.
- CI 3개 제품 Job 및 CD helper 경로별 check, 별도 Release Workflow. 현재 GitHub 세부 보호 규칙 및 독립 인간 승인 전수 검증은 하지 않았다.
- AI-Led Delivery: AI는 합의 범위 내 분석/구현/테스트/PR 반영 지원, 사용자·팀원은 중요 설계, 실제 로컬/기기/운영 확인 및 최종 통합 승인. GitHub 계정 표기를 사람의 단독 저작/실제 투입량으로 환산하지 않는다.

근거: [저장소 실행 지침](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/AGENTS.md), [AI 개발 가이드라인](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_AI_Development_Guidelines.md), [GitHub 쓰기 안전 정책](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_GitHub_Write_Safety_Policy.md), [현재 작업 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md).

## 4. 개발 단계별 대표 PR

| 시기 | 실제 변경 근거 |
| --- | --- |
| 6~7월 | [#5](https://github.com/Trend-Leader-capstoneProject/feature/pull/5) Backend 초기화, [#7](https://github.com/Trend-Leader-capstoneProject/feature/pull/7)·[#10](https://github.com/Trend-Leader-capstoneProject/feature/pull/10) Frontend 초기화, [#38](https://github.com/Trend-Leader-capstoneProject/feature/pull/38)·[#39](https://github.com/Trend-Leader-capstoneProject/feature/pull/39) ORM 및 User/Profile/OAuth |
| 8월 | [#58](https://github.com/Trend-Leader-capstoneProject/feature/pull/58)·[#60](https://github.com/Trend-Leader-capstoneProject/feature/pull/60)·[#63](https://github.com/Trend-Leader-capstoneProject/feature/pull/63) 인증과 API Client, [#66](https://github.com/Trend-Leader-capstoneProject/feature/pull/66)·[#67](https://github.com/Trend-Leader-capstoneProject/feature/pull/67) 회원가입 Backend/Frontend |
| 9월 | [#71](https://github.com/Trend-Leader-capstoneProject/feature/pull/71) 쓰기 안전 정책, [#72](https://github.com/Trend-Leader-capstoneProject/feature/pull/72) Category Master Seed, [#73](https://github.com/Trend-Leader-capstoneProject/feature/pull/73) 관심사 수정 Frontend |
| 10월 | [#75](https://github.com/Trend-Leader-capstoneProject/feature/pull/75) 최신 트렌드 목록, [#77](https://github.com/Trend-Leader-capstoneProject/feature/pull/77) 비밀번호 정책 및 로그인 UI, [#78](https://github.com/Trend-Leader-capstoneProject/feature/pull/78) 맞춤 트렌드 |
| 11월 중순 | [#102](https://github.com/Trend-Leader-capstoneProject/feature/pull/102)·[#103](https://github.com/Trend-Leader-capstoneProject/feature/pull/103) 잘못된 변경 복구, [#105](https://github.com/Trend-Leader-capstoneProject/feature/pull/105)·[#113](https://github.com/Trend-Leader-capstoneProject/feature/pull/113) 계정 및 MVP 통합, [#123](https://github.com/Trend-Leader-capstoneProject/feature/pull/123) 앱 안정화·설정 |
| 11월 하순 | [#126](https://github.com/Trend-Leader-capstoneProject/feature/pull/126)~[#136](https://github.com/Trend-Leader-capstoneProject/feature/pull/136) 수집/검증/Writer 및 실행 통제, [#137](https://github.com/Trend-Leader-capstoneProject/feature/pull/137) IGDB, [#140](https://github.com/Trend-Leader-capstoneProject/feature/pull/140) SearchApi, [#141](https://github.com/Trend-Leader-capstoneProject/feature/pull/141) CI, [#142](https://github.com/Trend-Leader-capstoneProject/feature/pull/142)·[#143](https://github.com/Trend-Leader-capstoneProject/feature/pull/143) 시연 통합 |
| 12월 | [#144](https://github.com/Trend-Leader-capstoneProject/feature/pull/144)~[#148](https://github.com/Trend-Leader-capstoneProject/feature/pull/148) 반자동 CD 및 운영 증거, [#149](https://github.com/Trend-Leader-capstoneProject/feature/pull/149) OTel 호환성, [#153](https://github.com/Trend-Leader-capstoneProject/feature/pull/153)·[#154](https://github.com/Trend-Leader-capstoneProject/feature/pull/154) R20/R1 통합 |
| 12/8 당시 | [#150](https://github.com/Trend-Leader-capstoneProject/feature/pull/150) draft / [#155](https://github.com/Trend-Leader-capstoneProject/feature/pull/155) README open (dev 미통합) |

PR 제목/변경 기록은 해당 작업 이력의 증거이지 모든 과거 기능·운영 시험의 최종 성공 보장은 아니다. 실제 최신 검증은 11~16번 문서 및 Current Work 참조.

## 5. 팀 협업의 실제 증거

전체 154개 PR의 opener는 동일 GitHub 계정(DarkLight0418)으로 확인됐다. 이는 PR 관리 창구가 한 계정이었다는 뜻이며 개발 참여자가 한 명이라는 뜻이 아니다. 실제 commit author를 PR별로 직접 대조한 대표 사례:

| PR | 관측 commit | 협업 근거 |
| --- | --- | --- |
| [#105](https://github.com/Trend-Leader-capstoneProject/feature/pull/105) | 1개, dbstjq | [3a370e0](https://github.com/Trend-Leader-capstoneProject/feature/commit/3a370e02a9f9e4d2167c265a853cd890159934c8) 내 정보·계정 관리 및 로그인 세션 확장 |
| [#123](https://github.com/Trend-Leader-capstoneProject/feature/pull/123) | 8개, dbstjq 및 DarkLight0418 | [7a3fd6b](https://github.com/Trend-Leader-capstoneProject/feature/commit/7a3fd6bc6888022239bb78e97c0714378445e948) 내 정보 메뉴/프로필, [40d04f4](https://github.com/Trend-Leader-capstoneProject/feature/commit/40d04f437432ec85ea554e43716711113caa587d) 테마/앱 정보·도움말, [2a17dcc](https://github.com/Trend-Leader-capstoneProject/feature/commit/2a17dcc1d7bd03233bb4fa3ade0e20650c6a9c68) 설정 진입/사이드바 보호 |
| [#113](https://github.com/Trend-Leader-capstoneProject/feature/pull/113) | 통합 후보 PR | 계정·인증·트렌드 UI MVP 통합 이력 |

#105 reviews API는 빈 배열이었다. 이를 모든 PR의 리뷰가 없었다는 뜻으로 확대하지 않으며, GitHub formal approval이나 실제 팀원 대면 검토 여부도 임의로 주장하지 않는다. 두 계정의 실제 Git author metadata는 협업 증거이며 각자의 전체 작업량·시간·담당 비율, AI 기여 분리 및 오프라인 활동은 본 조사로 확정하지 못한다. 전체 commit 수를 PR 수와 혼동하지 않으며 전 브랜치 commit DAG는 전수 집계하지 않았다.

## 6. 변경 복구 사례: 잘못된 dev 변경

2026-11-14 [#102](https://github.com/Trend-Leader-capstoneProject/feature/pull/102) Revert PR merge `7eb81a1e6e723dda2cc00d7638be5ce563f77e7a` → [#103](https://github.com/Trend-Leader-capstoneProject/feature/pull/103) 정상 B-2 preflight PR merge `0a731da4b38f8be808400711ec635982cea3a76c`. 두 PR의 merged_at은 각각 14:03:28 / 14:06:02 KST. 원격에 두 head 이름이 현재 없지만 PR과 merge identity가 보존되어 있다. 잘못된 변경을 삭제/force push로 숨기는 대신 Revert 후 검토된 변경을 통합한 실제 사례. 상세 사고 발생 원인 및 이후 예방 정책은 14번에서 별도 검토한다.

## 7. 제출 및 검증 범위

**12/10 FINAL-DATA-06 최종 동결 인수인계:** [PR #156 고정 revision](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) 확인. 평가일 12/11, 제품 개발 및 콘텐츠 보강 종료, 제품 dev `17594a4` 및 기존 서버/APK/데이터 유지, Timer 비활성 유지, 추가 외부 공급 요청/재배포/기존 썸네일 UPDATE 금지. PR #150/#155/#156의 통합은 별도 결정이며 동결이 병합 승인을 뜻하지 않음. 반입 전 DB12건 실측, 신규 12건 계획 및 Godot/Python 신규 카드2개 표시 증거를 구분함. COMMITTED JSON·신규 ID·전체 API readback 미제공으로 24건/분야별4는 예상치임. 미확보 증거는 제출 작업 차단 조건이 아님. 최신 전체 스냅샷은 별도 부록에 보존하고 12/8 부록은 덮어쓰지 않음.

코드 제출은 feature 저장소 링크, 설계/산출물은 design 저장소 링크, 이 문서와 [PR 이력 부록](03_PR_Branch_History_20261208.md)을 함께 제공한다. 부록은 실제 조회된 154개 PR의 상태·생성일·head/base·현재 ref 존재·merge SHA 및 54개 과거 branch 이름의 PR 연결을 포함한다. 현재 39개 branch ref도 별도 기재한다.

정적 스냅샷을 재현하는 API 경로: GET /repos/Trend-Leader-capstoneProject/feature/pulls?state=all&per_page=100&sort=created&direction=asc&page=1 및 page=2; GET /repos/Trend-Leader-capstoneProject/feature/branches?per_page=100. 조회 시점이 바뀌면 결과도 달라진다. 상태/수치/브랜치명 분류는 문서 작성용 판단이며 새 Git 정책을 도입하지 않는다. 실제 로컬 Git reflog/삭제 로그/미push 작업, 전체 commit 수 및 개인별 기여율, 모든 PR review/검증 상태 전수 확인은 미수행. 브랜치 복원·삭제, 코드 변경, force push, dev/main 직접 수정, merge, 신규 CI 및 배포 없음.
