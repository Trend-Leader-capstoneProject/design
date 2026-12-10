# Trend Leader — 02 전체 시스템 개략도

> v1.1 | 2026-12-09 KST | B안(서비스·데이터 흐름 중심), 주요 인프라 포함
> 구현 기준 feature/dev `d5d3fb0b6d936740f7ee767e5ee49205698f931c` (#153 통합). 마지막 확인 API 배포 기준 `0ee1cefae6b775a8181885296de5dca60d0f6b8e` (Release #2). 운영 최신 상태와 코드 HEAD를 동일시하지 않는다.
> 최종 정합성 검토 2026-12-09: dev `17594a40c535fec197746f87bb604ab183e491bb`, 운영 상태 및 SVG·Draw.io 표기 갱신(개략도 구조·연결·배치 유지).

## 1. 개략도

![Trend Leader System Architecture](02_System_Architecture.svg)

[편집 가능한 Draw.io 원본](02_System_Architecture.drawio) · [SVG 벡터 원본](02_System_Architecture.svg)

기존 전시용 PPT의 Caddy–FastAPI–MariaDB 구조를 확장하여 모바일 서비스, 역할별 데이터 접근, 조건부 공급 및 개발·배포 흐름을 한 장에 배치했다. 실제 네트워크 배치도를 새로 실측한 것이 아니라 구현 및 배포 증거를 기반으로 한 논리 개략도이다. 도형의 경계는 책임과 실행 환경을 표현한다. 모든 공급원을 동시 활성화했다는 의미가 아니다.

## 2. 구성 및 책임

| 영역 | 책임 |
| --- | --- |
| Android | React Native/Expo, TypeScript, Axios, TanStack Query, SecureStore. HTTPS로 API 요청 |
| Caddy | TLS 및 API Reverse Proxy. 실제 전체 라우팅 설정의 신규 실측은 하지 않음 |
| Auth / Reader | 동일 FastAPI backend의 역할별 컨테이너. Auth는 계정·인증·맞춤 조회, Reader는 공개 목록·카테고리 SELECT. 독립 마이크로서비스로 과장하지 않음 |
| DB 및 사진 | MariaDB 공유 서비스 DB, SQLAlchemy는 Backend의 ORM. Auth의 사진 저장은 영속 Profile Volume으로 분리 |
| Collector | 선택된 공급원에 접근해 응답 정규화·분류·후보 선정 |
| Independent Writer | Collector preview를 그대로 신뢰하지 않고 독립 재조회·검증, DB 중복 및 승인/권한 검사 후 적격 데이터만 Transaction으로 저장 |
| 실행 제어 / Journal | systemd 기반 공급 실행 제어, 승인·예약·실행 간격·HOLD 및 결과 기록. Journal은 별도 관리 저장소이며 DB와 원자적 단일 Transaction이라는 의미가 아님 |
| CI/CD | GitHub PR/CI, 별도 승인된 이미지 Release와 GHCR, 승인 기반 CD 및 검증. 운영 서버 자동 배포가 무조건 실행되는 구조가 아님 |
| 모바일 빌드 | EAS exhibition 내부 배포 APK 경로, Backend 이미지 발행과 별도 |

화살표는 호출/논리 데이터 전달 및 배포 흐름이다. 외부 공급원→Collector/Writer 선은 응답 데이터 방향을 뜻하며 실제 HTTP는 각 역할이 독립적으로 요청한다. 점선 화살표는 조건부 공급 경로이다. Wikidata는 기존 개체 검증 경로이며 모든 R20 공급에 필수인 공급원으로 표시하지 않는다. SearchApi 검색 관심도, IGDB Visits 관측, Godot 공식 Release를 동일한 인기 랭킹 지표로 해석하지 않는다.

## 3. 구현과 운영 상태 구분

- 12/7 PR #153 R20 코드 dev 통합, 동일 dev SHA [CI 47744324297](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47744324297) success 확인.
- API Release #2 및 12/4 Auth/Reader cutover/health 확인 이력 유지. 12/6 사용자 읽기 전용 확인에서 3개 저장/노출 및 APK 동일 조회 보고(역사적 스냅샷, 최종 APK 전체 Acceptance 아님).
- R20 PR #154 dev 통합, R17 PR #150 Draft/HOLD. [PR #156 고정 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md)의 사용자 실측(아직 dev 미통합) 기준, 12/8 R1-04 Runtime 17594a4 갱신 및 보호 검사 4/4 PASS, 12/9 14:05:35 R1-05 ordinal2 비게시 Probe 완료(보호 검사 3/3 PASS, raw176/selected0, EMPTY, Collector1/Writer0/DML0/GRANT0). 기존 Slot6·Journal 보존, ordinal2/예약4/IDLE/slot disabled/pending 없음. 신규 공급 미실행, 실행 후 실제 잔액 미확인. 마지막 확인 Timer disabled. API 제품과 공급 Runtime revision은 구분한다.
- WSL 공급 철회 유지, WSL 데이터 이전 HOLD. 개발 및 CI 테스트 DB와 운영 DB 분리. CI의 실제 Linux/MariaDB 격리 검증은 운영 성공과 별개.
- 실제 주소, credentials, 내부 계정명, 승인 파일 경로, DB 권한 명령 등 공개 제출에 불필요한 상세는 제외.

## 4. 근거 (고정 revision)

- [Current Work](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/prompt/Trend_Leader_Current_Work.md): 최신 R20/12월 6일 조회 기록, Lightsail CD-01~11 및 기존 운영 상태.
- [PR #153](https://github.com/Trend-Leader-capstoneProject/feature/pull/153), [PR #154](https://github.com/Trend-Leader-capstoneProject/feature/pull/154), [PR #150](https://github.com/Trend-Leader-capstoneProject/feature/pull/150): 코드 통합 및 R17 별도 보류. [최신 dev CI #47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) success.
- [Local and Lightsail Environment Guide](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/docs/onboarding/Trend_Leader_Local_and_Lightsail_Environment_Guide.md): 개발/배포 논리 구조.
- [CD 구현 및 증거](https://github.com/Trend-Leader-capstoneProject/feature/tree/d5d3fb0b6d936740f7ee767e5ee49205698f931c/tools/exhibition_cd), [CI workflow](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/.github/workflows/ci.yml), [release workflow](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/.github/workflows/exhibition-release.yml), [EAS profile](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/frontend/eas.json). 초기 CI/CD guide의 CD 미구축 문구는 최신 배포 증거보다 우선하지 않는다.

## 5. 검증 및 출력

- FR-02-C: 기존 ZIP 원본의 Git blob SHA를 원격과 일치 확인한 후 SVG·Draw.io의 날짜/버전·상태 각주 3개 문자열만 갱신했다. XML 파싱, Draw.io 고유 cell ID 62개 및 연결선 18개 source·target/parent, SVG marker 3개 및 연결선 18개 검증. 구조·좌표·연결은 보존했다. Draw.io GUI에서 실제 편집/렌더는 별도 확인 필요.
- v1.0에서 SVG→Inkscape A4 가로 PDF 1페이지/PNG 3508px 출력 및 시각·텍스트 검증 이력 보존. FR-02-C에서는 v1.1 SVG를 Inkscape로 PNG(2100px 폭) 렌더링하고 상태 각주의 배치·가독성을 확인했다. 최종 PDF/PNG는 v1.1 SVG 기준 재출력 대상.
- 이전 제공 PDF/PNG 및 16:9 PPT 삽입 PNG는 v1.0 역사적 출력물이다. 최종 제출/발표 파일은 갱신된 v1.1 SVG·Draw.io를 기준으로 제작한다. GitHub에는 편집용 원본과 설명 문서를 유지한다.
- 실제 운영 재검증·테스트 재실행·코드 변경·배포 없음. 본 산출물은 12/9 검토 기준이며 이후 운영 변경은 확인 후 별도 갱신한다.
