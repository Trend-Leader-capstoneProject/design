# Trend Leader — 03 부록: 개발 동결 시점 PR 및 Branch 이력

> 2026-12-10 KST 최신 조회 | feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> [12/8 역사적 스냅샷](03_PR_Branch_History_20261208.md) · [03 협업 관리 본문](03_Git_Repository_Collaboration_20261208.md) · [최종 동결 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md)
> GitHub REST pulls 2페이지(100+55) 및 branches 40개. 생성일 KST, merged_at 우선 상태, head 이름 존재 여부 비교. #112는 목록에 없음. 기존 12/8 개별 404 기록의 원인 미확정. 기존 스냅샷을 보존하며 이번 PDF는 가독성을 위해 SHA 앞 7자리만 표시함. 아래 Markdown은 전체 SHA를 보존함.

## 1. 실제 PR 155개

| PR | 생성일 | 제목 | head | base | 상태 | head 현재 존재 | merge SHA |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [#1](https://github.com/Trend-Leader-capstoneProject/feature/pull/1) | 2026-06-25 | [update] .gitignore 수정, .env.example 테스트, main.py 임시 생성 | `dev` | `main` | MERGED | Y | `aba8ff4fef22ee50da9cb16ca494800b1a0208d0` |
| [#2](https://github.com/Trend-Leader-capstoneProject/feature/pull/2) | 2026-06-26 | [init] config.py 임시 초기화 | `dev` | `main` | MERGED | Y | `b8b95881e76d7c4aa1794aac1ca27e15eb18e533` |
| [#3](https://github.com/Trend-Leader-capstoneProject/feature/pull/3) | 2026-06-27 | 개발 전 초기화 작업중 | `dev` | `main` | MERGED | Y | `866a68db09c68436ca4fc4fdeac100d313a5c14d` |
| [#4](https://github.com/Trend-Leader-capstoneProject/feature/pull/4) | 2026-06-27 | [docs] requirements.txt | `dev` | `main` | MERGED | Y | `0a87c7f5b78d0322457adb5072ff2436cb186b6c` |
| [#5](https://github.com/Trend-Leader-capstoneProject/feature/pull/5) | 2026-06-28 | Dockerfile, env.example 임시 초기화 | `backend-init` | `main` | MERGED | N | `d0a14da0f15f8d28b32b84b23e1dd26dc786b626` |
| [#6](https://github.com/Trend-Leader-capstoneProject/feature/pull/6) | 2026-07-01 | 프론트엔드 초기화 작업 시작, 백엔드 구상 마무리중 - 2026.07.01. | `dev` | `main` | MERGED | Y | `2a5317c41105256b73ec34f0e279edaea629b8e8` |
| [#7](https://github.com/Trend-Leader-capstoneProject/feature/pull/7) | 2026-07-03 | [gitignore] RN 관련 .gitignore 추가 | `frontend-init` | `main` | MERGED | N | `19e84c09251f2ee1aa53fd741b2894565d6569cc` |
| [#8](https://github.com/Trend-Leader-capstoneProject/feature/pull/8) | 2026-07-04 | 프론트엔드 React Native 초기화 작업중 | `dev` | `main` | MERGED | Y | `f40ef2617d48480495be3360b48095c0951b4c04` |
| [#9](https://github.com/Trend-Leader-capstoneProject/feature/pull/9) | 2026-07-07 | [fix/init] 프론트엔드? 초기화 거의 완 | `dev` | `main` | MERGED | Y | `a9b448e0b46fa15090051d1bc1ac336e110fdd4f` |
| [#10](https://github.com/Trend-Leader-capstoneProject/feature/pull/10) | 2026-07-08 | [fix/init] 57.0.4는 나왔는데... 이게 다 버전 차이가 있었네 | `frontend-init` | `main` | MERGED | N | `fd6078d6c7fe3ed68b0e5eca32a99cd3ca21e91b` |
| [#11](https://github.com/Trend-Leader-capstoneProject/feature/pull/11) | 2026-07-09 | [README] README 초안 작성 | `dev` | `main` | MERGED | Y | `4b27b30534e61ab1cc24a642ad39d500e711b831` |
| [#12](https://github.com/Trend-Leader-capstoneProject/feature/pull/12) | 2026-07-10 | [feat] main.py 진입점 작성중 | `dev` | `main` | MERGED | Y | `d8566186f0eaab9cb507dfeacce7a4b415563a94` |
| [#13](https://github.com/Trend-Leader-capstoneProject/feature/pull/13) | 2026-07-11 | [init] 패키지 명시 | `dev` | `main` | MERGED | Y | `3f8c0d1d8637d6562cb5c9e674284e30643ff8ad` |
| [#14](https://github.com/Trend-Leader-capstoneProject/feature/pull/14) | 2026-07-13 | [docs, feat] 가상환경 실행 관련, DB 백엔드 처리 구조 변경중 | `dev` | `main` | MERGED | Y | `7d06ba2ffcb78d21995e485e05f4bdcb0b569f45` |
| [#15](https://github.com/Trend-Leader-capstoneProject/feature/pull/15) | 2026-07-14 | DB, 환경변수, pip 패키지 등 작업 | `dev` | `main` | MERGED | Y | `fe1ac3095f52ba6449b4397c881672651de5892d` |
| [#16](https://github.com/Trend-Leader-capstoneProject/feature/pull/16) | 2026-07-15 | 환경변수, 프론트엔드 초기화 작업 | `dev` | `main` | MERGED | Y | `ed00944a20482028a637544a35bf5b57f53767df` |
| [#17](https://github.com/Trend-Leader-capstoneProject/feature/pull/17) | 2026-07-16 | [env.example] Expo Android Emulator 관련 | `dev` | `main` | MERGED | Y | `bf0d28a2b408d951b210b20939f62789dff02273` |
| [#18](https://github.com/Trend-Leader-capstoneProject/feature/pull/18) | 2026-07-19 | [app.json] Expo 이름 변경 | `dev` | `main` | MERGED | Y | `4fe5e3c31da7aafa8f89b400f029515dadc66ad9` |
| [#19](https://github.com/Trend-Leader-capstoneProject/feature/pull/19) | 2026-07-20 | [frontend-init] app.json, package.json 일단 설정 완 | `dev` | `main` | MERGED | Y | `7b132109c09d6b0bd1367930abae20f2e12795fd` |
| [#20](https://github.com/Trend-Leader-capstoneProject/feature/pull/20) | 2026-07-20 | 백엔드 sqlalchemy alembic 초기 설정중 | `dev` | `main` | MERGED | Y | `f6ae667dbbbde19d0f32c3e4a40803fdd53f5d61` |
| [#21](https://github.com/Trend-Leader-capstoneProject/feature/pull/21) | 2026-07-21 | DB 환경 변수랑 로고 아이콘 | `dev` | `main` | MERGED | Y | `e914226fcc2c0e3e6893b8ca79180e8f926ab314` |
| [#22](https://github.com/Trend-Leader-capstoneProject/feature/pull/22) | 2026-07-21 | [2026.07.21] DB 설정 관련 여러가지 | `init-b` | `main` | MERGED | Y | `97ea858a95d4fe3f49e3ff405a804636dfbf3027` |
| [#23](https://github.com/Trend-Leader-capstoneProject/feature/pull/23) | 2026-07-21 | [env] compare_server_default 값 디폴트로 수정 | `dev` | `main` | MERGED | Y | `a131f3e19b77dc670055257c7d22847716300dcb` |
| [#24](https://github.com/Trend-Leader-capstoneProject/feature/pull/24) | 2026-07-21 | [fix, add] mako 추가, 온라인 측 compare_server_default False 변경(딕셔너리 처리), init 대문자 수정, 클래스명 수정 | `init-b` | `main` | MERGED | Y | `3a2e2f76e5b610e4c73e362cc51d85d1d7b678d6` |
| [#25](https://github.com/Trend-Leader-capstoneProject/feature/pull/25) | 2026-07-21 | [fix] target_metadata 이중 등록 처리 제거 | `dev` | `main` | MERGED | Y | `8fcaaa7f396039533833b0adf4dca50cb8ddbd6c` |
| [#26](https://github.com/Trend-Leader-capstoneProject/feature/pull/26) | 2026-07-21 | 의존성 및 gitignore 등 수정, 파일 추가 | `dev` | `main` | MERGED | Y | `c0dde945821a4516061e3d43442e3395b749ebac` |
| [#27](https://github.com/Trend-Leader-capstoneProject/feature/pull/27) | 2026-07-21 | [fix] env.compose.example 커밋 | `init-b` | `main` | MERGED | Y | `52f37060a2f44d04a43dfb296bb913ba25188c79` |
| [#28](https://github.com/Trend-Leader-capstoneProject/feature/pull/28) | 2026-07-22 | [docker] root 계정 로그인 펑 터지는 거 옵션 바꿔서 해결 | `init-b` | `main` | MERGED | Y | `a8e3a9e182083336f7cca3f34377e6eae4be9df8` |
| [#29](https://github.com/Trend-Leader-capstoneProject/feature/pull/29) | 2026-07-22 | [2026.07.22] README.md 업데이트, .dockerignore 추가 | `dev` | `main` | MERGED | Y | `09236cd2c433472f807771e002fb59df1eca3100` |
| [#30](https://github.com/Trend-Leader-capstoneProject/feature/pull/30) | 2026-07-22 | [2026.07.22] README.md 업데이트(Docker 파트) | `dev` | `main` | MERGED | Y | `2ab5f91f04523b6788c8abab888fe4888c734d9a` |
| [#31](https://github.com/Trend-Leader-capstoneProject/feature/pull/31) | 2026-07-22 | [2026.07.22] README.md 권장 구조 파트 업데이트 | `init-b` | `main` | MERGED | Y | `05529eca000f23748b916e6a4dbbccfc967616c8` |
| [#32](https://github.com/Trend-Leader-capstoneProject/feature/pull/32) | 2026-07-22 | 문법 오류 수정 | `dev` | `main` | MERGED | Y | `7dc32079fa174394ba0edbafd68b84e3e829c7d7` |
| [#33](https://github.com/Trend-Leader-capstoneProject/feature/pull/33) | 2026-07-23 | [2026.07.23] ORM 모델 작성 시작 | `dev` | `main` | MERGED | Y | `d3b6a6f242c21bd1ff061eb01bb71609ec54b3c1` |
| [#34](https://github.com/Trend-Leader-capstoneProject/feature/pull/34) | 2026-07-23 | init-b 브랜치 더이상 만지지 말자!!! 초기화 필요한 부분만 가져올 것! | `init-b` | `main` | MERGED | Y | `450c7b3a94abb29fe5a06518d360be6b5b1b1ae5` |
| [#35](https://github.com/Trend-Leader-capstoneProject/feature/pull/35) | 2026-07-23 | [2026-07-23] 예시 md 파일화, Category 클래스 수정 | `dev` | `main` | MERGED | Y | `c69055ddd0d532e91fb39f01186bdc335f8e68ab` |
| [#36](https://github.com/Trend-Leader-capstoneProject/feature/pull/36) | 2026-07-23 | [2026-07-23] 아마도 백엔드 폴더 구조는 이게 최종...? | `dev` | `main` | MERGED | Y | `1255dbd53d65de35cc89cd630fcc4cf0c90e0b6e` |
| [#37](https://github.com/Trend-Leader-capstoneProject/feature/pull/37) | 2026-07-24 | [2026.07.23~24] ORM 모델 작업 본격적으로 시작 PR | `dev` | `main` | MERGED | Y | `ac386ee39d7d6eb04bad03e82697c0e5d703e973` |
| [#38](https://github.com/Trend-Leader-capstoneProject/feature/pull/38) | 2026-07-25 | [2026.07.25] Feature/orm  브랜치 생성 후 작업 내용 | `feature/orm` | `dev` | MERGED | Y | `96cec03fd661e4ff2779c361b1f4c4770bfd2c5d` |
| [#39](https://github.com/Trend-Leader-capstoneProject/feature/pull/39) | 2026-07-25 | [2026.07.25] Feature/orm user profile oauth 측 작업 | `feature/orm-user-profile-oauth` | `feature/orm` | MERGED | N | `729dbd7d9cfc160a9df5235d0abfdcaa55543039` |
| [#40](https://github.com/Trend-Leader-capstoneProject/feature/pull/40) | 2026-07-26 | [2026.07.25] ORM 모델 작업 일부 | `feature/orm` | `dev` | MERGED | Y | `8eddbc40df97fe9cbebcfebf45c309e4fcc34ded` |
| [#41](https://github.com/Trend-Leader-capstoneProject/feature/pull/41) | 2026-07-27 | [2026.07.27] 브랜치간 병합 및 init 초기화 | `feature/orm` | `dev` | MERGED | Y | `e09e25a62048c4b271b1a30e768fa4185ced7e2c` |
| [#42](https://github.com/Trend-Leader-capstoneProject/feature/pull/42) | 2026-07-27 | 2026년 7월 26일까지의 작업(ORM 모델) | `dev` | `main` | MERGED | Y | `b942670676129b738e3b2c9392e3be059631f80e` |
| [#43](https://github.com/Trend-Leader-capstoneProject/feature/pull/43) | 2026-07-27 | README.md 업데이트(기술 스택 파트) | `dev` | `main` | MERGED | Y | `ad425d7513fba21151efde844aef3bda22a04679` |
| [#44](https://github.com/Trend-Leader-capstoneProject/feature/pull/44) | 2026-07-28 | [2026.07.27~28] 의존성 교체 및 여러 작업 | `dev` | `main` | MERGED | Y | `5c6d6109a1f99b9b97600323ab144468c31fb7ef` |
| [#45](https://github.com/Trend-Leader-capstoneProject/feature/pull/45) | 2026-07-29 | [2026.07.28] 트렌드 랭크 스냅샷 작업 | `dev` | `main` | MERGED | Y | `f094cb90ce32b81ff23cad425569e2d9858cde87` |
| [#46](https://github.com/Trend-Leader-capstoneProject/feature/pull/46) | 2026-07-30 | [2026.07.29] ORM 작업 초안 마무리 | `dev` | `main` | MERGED | Y | `f07bc8d81329fa92a48ce550d1488d544eb84e6b` |
| [#47](https://github.com/Trend-Leader-capstoneProject/feature/pull/47) | 2026-07-30 | [fix] MariaDB 외래 키 인덱스 충돌로 인한 downgrade 오류 수정, initial schema 파일 커밋 | `dev` | `main` | MERGED | Y | `5b4a9ca5766d000b66370754da476696d89d6e6c` |
| [#48](https://github.com/Trend-Leader-capstoneProject/feature/pull/48) | 2026-07-31 | [2026.07.30~31] 전체 응답 구조 변경 및 카테고리 작업들 | `dev` | `main` | MERGED | Y | `ea5cc3280acfbb56f20b4e93595f0955ab4c4aa9` |
| [#49](https://github.com/Trend-Leader-capstoneProject/feature/pull/49) | 2026-08-03 | [2026.08.02~03] 의존성 및 테스트 추가, 백엔드 측 카테고리 코드 완성인가... | `dev` | `main` | MERGED | Y | `28d953dca384bb2bf6b6ca90f6d48e1b1d4f0bf7` |
| [#50](https://github.com/Trend-Leader-capstoneProject/feature/pull/50) | 2026-08-03 | [2026.08.03] 프론트엔드 작업 시작 및 README.md 조금 수정 | `dev` | `main` | MERGED | Y | `f352cf6831f56d10ffb0906747b6363c928df256` |
| [#51](https://github.com/Trend-Leader-capstoneProject/feature/pull/51) | 2026-08-05 | [2026.08.03~04] 프론트 초기화 및 카테고리 화면 첫 작업 | `dev` | `main` | MERGED | Y | `afe54ca9993c181d299ee124c799aa8c4d91b8a8` |
| [#52](https://github.com/Trend-Leader-capstoneProject/feature/pull/52) | 2026-08-05 | [2026.08.05] 전체적인 프론트 쪽 서류 작업 | `dev` | `main` | MERGED | Y | `ba47c13e918e206370bf45b2126784c298649b3e` |
| [#53](https://github.com/Trend-Leader-capstoneProject/feature/pull/53) | 2026-08-06 | [2026.08.05] 카테고리 선택 화면 재설정, 공통 상태 컴포넌트 등 추가 | `dev` | `main` | MERGED | Y | `18bb83e03f1d562d5782dc5bf6928ba1eac5dd13` |
| [#54](https://github.com/Trend-Leader-capstoneProject/feature/pull/54) | 2026-08-07 | [2026.08.06] 관심사 측 레포 및 스키마 작업 | `dev` | `main` | MERGED | Y | `5b040609dc31cf59bbbef7a04911119d3498c482` |
| [#55](https://github.com/Trend-Leader-capstoneProject/feature/pull/55) | 2026-08-08 | [2026.08.06~07] 카테고리 관심사 테스트까지 | `dev` | `main` | MERGED | Y | `250f2450c902c213b44786d638f2c8456dce7b26` |
| [#56](https://github.com/Trend-Leader-capstoneProject/feature/pull/56) | 2026-08-10 | [2026.08.08~09] 백엔드 카테고리 관심사 pytest 위주 작업 | `dev` | `main` | MERGED | Y | `f1a20aadc596e88919e00b9c37453b949472c376` |
| [#57](https://github.com/Trend-Leader-capstoneProject/feature/pull/57) | 2026-08-12 | [2026.08.10~11] 관심사 저장 mutation까지 작업 완료! | `dev` | `main` | MERGED | Y | `2c1c476980f9d111ab8c0b1e2cb80be0496f6625` |
| [#58](https://github.com/Trend-Leader-capstoneProject/feature/pull/58) | 2026-08-13 | [2026.08.12] Auth 작업 및 테스트 | `feat-auth` | `dev` | MERGED | Y | `28ef11660ef1e5f5d0b6d30cf973de05203e1503` |
| [#59](https://github.com/Trend-Leader-capstoneProject/feature/pull/59) | 2026-08-13 | [2026.08.12] 의존성, Auth 작업 및 테스트 | `dev` | `main` | MERGED | Y | `7ef78753033eec8afda70e9e790c0ffc12906c14` |
| [#60](https://github.com/Trend-Leader-capstoneProject/feature/pull/60) | 2026-08-15 | [2026.08.13~14] 로그인 서비스 관련 작업 | `feat-auth` | `dev` | MERGED | Y | `5ca848a1e701320a2fd52cdda9559ce43e4089e4` |
| [#61](https://github.com/Trend-Leader-capstoneProject/feature/pull/61) | 2026-08-16 | [2026.08.13~16] auth 백엔드 파트 일단 완료 판정 | `dev` | `main` | MERGED | Y | `ef926e44f49f441cfea5bd2b09e00e71bb73e714` |
| [#62](https://github.com/Trend-Leader-capstoneProject/feature/pull/62) | 2026-08-18 | [2026.08.16~18] 로그인 작업 1차 마무리 | `dev` | `main` | MERGED | Y | `9c52396b8228b94a1032198872278eb0a9551b65` |
| [#63](https://github.com/Trend-Leader-capstoneProject/feature/pull/63) | 2026-08-20 | [2026.08.19] API 클라이언트 관련 작업 | `feat-auth` | `dev` | MERGED | Y | `7a8ef0f1e1c779076e300f55d66eb36305d6790f` |
| [#64](https://github.com/Trend-Leader-capstoneProject/feature/pull/64) | 2026-08-22 | [2026.08.18~20] 로그인 로그아웃 세션 완성된 부분까지 머지 작업 | `dev` | `main` | MERGED | Y | `e54914fbdf4fd80ad46194a9f93943068ec0940e` |
| [#65](https://github.com/Trend-Leader-capstoneProject/feature/pull/65) | 2026-08-24 | [~2026.08.24] 세션 처리 완료!! | `dev` | `main` | MERGED | Y | `208560db397e73fb0d94e1ba96e25eda88be33ce` |
| [#66](https://github.com/Trend-Leader-capstoneProject/feature/pull/66) | 2026-08-29 | [2026.08.24~29] 회원가입 Backend 일단 완료 | `dev` | `main` | MERGED | Y | `68d1b16c452dcc2a09ef91f40397d9224c221a46` |
| [#67](https://github.com/Trend-Leader-capstoneProject/feature/pull/67) | 2026-08-30 | [2026.08.29~30] 회원가입 프론트 쪽도 일단 마무리!! | `dev` | `main` | MERGED | Y | `9f8e40ca821b3e245498c1d58e7dcccde9a03ab4` |
| [#68](https://github.com/Trend-Leader-capstoneProject/feature/pull/68) | 2026-08-31 | 기존 머지 작업들 | `main` | `dev` | MERGED | Y | `2c6929841acceda56474300bcb1761c6bf1525a3` |
| [#69](https://github.com/Trend-Leader-capstoneProject/feature/pull/69) | 2026-09-06 | 카테고리 파트 개발 중 설계 관련해서 결정할 거 생김 | `feat-interest` | `dev` | MERGED | Y | `0821c9ff0a993d1cb11d8330965105f240ac9e61` |
| [#70](https://github.com/Trend-Leader-capstoneProject/feature/pull/70) | 2026-09-11 | [~2026.09.11] 여러가지 README.md 등등도 바뀌어서 PR 올림... | `dev` | `main` | MERGED | Y | `b6338ab6beffacc7f851c5e19a32c93c985bf9ea` |
| [#71](https://github.com/Trend-Leader-capstoneProject/feature/pull/71) | 2026-09-11 | [docs] GitHub Patch-first 쓰기 안전 정책 추가 | `docs/github-write-safety-policy` | `dev` | MERGED | N | `dd6520bb9a5573f78f6d471761d12bded4158f52` |
| [#72](https://github.com/Trend-Leader-capstoneProject/feature/pull/72) | 2026-09-14 | [feat] Category Master Seed 구현 및 데이터 무결성 검증 | `feat-category-seed` | `dev` | MERGED | N | `d3e9cfc9c4f6236d448f85b2e874cae64d4a65a6` |
| [#73](https://github.com/Trend-Leader-capstoneProject/feature/pull/73) | 2026-09-21 | [feat] 관심사 조회 및 수정 Frontend 구현 | `feat-interest-edit` | `dev` | MERGED | Y | `8c934018b644934aa188501140fecb16d0213051` |
| [#74](https://github.com/Trend-Leader-capstoneProject/feature/pull/74) | 2026-09-26 | [docs] 전체 트렌드 목록 조회 설계 v1.0 확정 및 프롬프트 자료 | `docs/trend-list-design-v1` | `dev` | MERGED | Y | `9144b5ff856a9be08275c4f8d7bb594ebe1cd4cf` |
| [#75](https://github.com/Trend-Leader-capstoneProject/feature/pull/75) | 2026-10-05 | [~2026.10.05] 최신 트렌드 조회 기능 초안 완료 | `feat-trend-list` | `dev` | MERGED | Y | `17ae8a3a9f1555882aea23dc9fa4a2b33057714c` |
| [#76](https://github.com/Trend-Leader-capstoneProject/feature/pull/76) | 2026-10-05 | [~2026.10.05] 최신 트렌드 조회 기능 초안 완료, 문서 작업 및 구현 계획 등 보강 | `dev` | `main` | MERGED | Y | `0a2a8f62d53f538f764ba6213466bedeecb653b3` |
| [#77](https://github.com/Trend-Leader-capstoneProject/feature/pull/77) | 2026-10-14 | feat(auth): MVP 긴급 패치 - 비밀번호 최소 8자 및 로그인 보기/숨기기 (하...) | `feat-auth-password-mvp-20261014` | `dev` | MERGED | N | `4db78ad84c683456fa82fcbde18605f265e124fd` |
| [#78](https://github.com/Trend-Leader-capstoneProject/feature/pull/78) | 2026-10-23 | [feat/trend] 관심사 기반 맞춤 트렌드 목록 조회 및 개인화 홈 | `feat-personalized-trend-list` | `dev` | MERGED | Y | `0ce3f41cba8e64a40d8175506e44a20508f55f6e` |
| [#79](https://github.com/Trend-Leader-capstoneProject/feature/pull/79) | 2026-10-23 | [~2026.10.23] 관심사 기반 트렌드 조회 기능 초안까지 | `dev` | `main` | MERGED | Y | `0f4550e5b4fa0bfe6631a80ace6c006d1d04353f` |
| [#80](https://github.com/Trend-Leader-capstoneProject/feature/pull/80) | 2026-11-02 | feat(external-trends): RSS P0~P3 기술 PoC 구현 및 v1.1 FROZEN 반영 | `feat-rss-p1-parser` | `dev` | MERGED | Y | `c71dd4aaa38cdbdad50551346d68a998283dd6c2` |
| [#81](https://github.com/Trend-Leader-capstoneProject/feature/pull/81) | 2026-11-08 | [chore] API 전용 DB 계정 분리 및 Docker 실행 문서 정합성 보완 | `docs/g5-c4-api-db-onboarding` | `dev` | MERGED | N | `42f307bde8649a67ab5788422e64a0eb4f22854d` |
| [#82](https://github.com/Trend-Leader-capstoneProject/feature/pull/82) | 2026-11-08 | [docs/p4] A1·B2 Writer Final Review v0.2 DRAFT 정합성 보완 | `docs/p4-a1-b2-final-review-20261108` | `dev` | MERGED | N | `2369b136c177f3d359f3ba3e2bab7094814abb1f` |
| [#83](https://github.com/Trend-Leader-capstoneProject/feature/pull/83) | 2026-11-08 | [docs/p4] FR-B01 운영 Gate v0.3 정합성 및 FR-B02b 관측 증거 설계 보완 | `docs/p4-frb01-observation-contract-20261108` | `dev` | MERGED | N | `f104997bf75e4a6f2329ae53cffb9de4885087af` |
| [#84](https://github.com/Trend-Leader-capstoneProject/feature/pull/84) | 2026-11-08 | [docs] 게시 운영 Gate v0.3 및 G4/G5 검증 문서 선별 복원 | `docs/restore-trend-publication-20261108` | `dev` | MERGED | N | `c1f1dc874b54e59f7a7c86d5886324de3a2e9cb6` |
| [#85](https://github.com/Trend-Leader-capstoneProject/feature/pull/85) | 2026-11-09 | [docs] RSS 원문 출처 및 관측 근거 Fallback 검토안 v0.1 | `docs/rss-source-evidence-fallback-review-20261109` | `dev` | MERGED | N | `08e0dff73eb4e0fed0c14fadc01b8c90d723cde3` |
| [#86](https://github.com/Trend-Leader-capstoneProject/feature/pull/86) | 2026-11-09 | [docs] FR-B02b 관측 증거 계약 및 Phase 4A CLI 설계 v1.0 확정 | `docs/fr-b02b-lean-observation-evidence-20261109` | `dev` | MERGED | N | `8f36f296e94465245dd24b637f2401bcc488f2ec` |
| [#87](https://github.com/Trend-Leader-capstoneProject/feature/pull/87) | 2026-11-09 | [~2026.11.09] 공급 파이프라인 관련 서류 작업들 | `dev` | `main` | MERGED | Y | `b4bdcf5d274cc41ac858770a62f6972da8175f88` |
| [#88](https://github.com/Trend-Leader-capstoneProject/feature/pull/88) | 2026-11-09 | feat/fr b02b phase4a cli 관측 증거 검증 과정 | `feat/fr-b02b-phase4a-cli` | `dev` | MERGED | N | `b12841390bd40e6126291e27b4d5488771d8f314` |
| [#89](https://github.com/Trend-Leader-capstoneProject/feature/pull/89) | 2026-11-09 | [test/observation] Windows 파일시스템 동작 관련 테스트 추가 | `test/fr-b02b-filesystem-safety-20261109` | `dev` | MERGED | N | `1e98b59cd9762971686facb866ce13288b363651` |
| [#90](https://github.com/Trend-Leader-capstoneProject/feature/pull/90) | 2026-11-10 | fix: Demo Seed 실제 DB 대상 검증 가드 보강 | `fix/demo-seed-db-target-guard` | `dev` | MERGED | Y | `08a1633d0e13bfd280b042d98dd879658bbbef3f` |
| [#91](https://github.com/Trend-Leader-capstoneProject/feature/pull/91) | 2026-11-10 | docs: 실데이터 출처 확인 기록 기능명으로 문서 정리 | `docs/real-data-source-evidence-naming` | `dev` | MERGED | N | `e10d2579db12f0328535453aced2fdbf2752ddcd` |
| [#92](https://github.com/Trend-Leader-capstoneProject/feature/pull/92) | 2026-11-10 | feat: 실데이터 출처 확인 기록 자동 검증·연결 (Phase 4B-1) | `feat/phase4b1-review-candidate` | `dev` | MERGED | N | `8b427dc7af92c4ff15e1a967ea01cc79bfde4edd` |
| [#93](https://github.com/Trend-Leader-capstoneProject/feature/pull/93) | 2026-11-10 | [docs/observation-evidence] Phase 4B-2 최소 검토·등록 계약 v1.0 동결 | `feat/phase4b2-protected-review-registration` | `dev` | MERGED | N | `1ec1c1765ac52b12886a82cc37ec161d42024a75` |
| [#94](https://github.com/Trend-Leader-capstoneProject/feature/pull/94) | 2026-11-12 | docs(infra): Phase 3-B-2 Compose, DB privileges and migration design drafts | `docs/phase-3-b-2-design-drafts-20261112` | `dev` | MERGED | N | `100c759fe508eb33c97b15c0c9d2807889643d37` |
| [#95](https://github.com/Trend-Leader-capstoneProject/feature/pull/95) | 2026-11-13 | docs(infra): freeze M-A1 design decisions and index (#Phase 3-B-2) | `docs/phase-3-b-2-ma1-v1-20261113` | `dev` | MERGED | N | `07a0d51f506823aedd30afc23ca704e08c284808` |
| [#96](https://github.com/Trend-Leader-capstoneProject/feature/pull/96) | 2026-11-13 | feat(infra): isolate Alembic migration DB settings (Phase A) | `feat/phase-3-b-2-migration-db-settings-20261113` | `dev` | MERGED | N | `a204058edb1174f5c683c91eccd391a10e94f912` |
| [#97](https://github.com/Trend-Leader-capstoneProject/feature/pull/97) | 2026-11-13 | docs(g5): record isolated MariaDB P1 HOLD-probe PASS (2026-11-13) | `docs/g5-p1-mariadb-hold-pass-20261113` | `dev` | MERGED | N | `9f031b5c9bef42da0ccc55be6bd751cc0c564c5c` |
| [#98](https://github.com/Trend-Leader-capstoneProject/feature/pull/98) | 2026-11-13 | Feat/responses web search s1 normalizer 브랜치 dev 병합 | `feat/responses-web-search-s1-normalizer` | `dev` | MERGED | N | `eddc4ce0f50bca28d8f365a0a744457912ad88d4` |
| [#99](https://github.com/Trend-Leader-capstoneProject/feature/pull/99) | 2026-11-13 | feat(p4): FR-B02b 단일 후보 순수 바인딩 검증 | `feat/p4-fr-b02b-pure-binding` | `dev` | MERGED | N | `e0bf17d263569907f23d309febd36873b7a0455a` |
| [#100](https://github.com/Trend-Leader-capstoneProject/feature/pull/100) | 2026-11-13 | feat(infra): fail-closed Migration Guard entrypoint — Phase B-1 | `feat/phase-3-b-2-guard-deny-b1-20261113` | `dev` | MERGED | N | `aca8c5155ff548bcec97b750be642ce816a730d4` |
| [#101](https://github.com/Trend-Leader-capstoneProject/feature/pull/101) | 2026-11-14 | [2026.11.14] AWS CI CD B-2 문서 백업 | `docs/phase-3-b-2-preflight-b2-20261114` | `dev` | MERGED | N | `82ce9bb8446f03969d3916b1b97e917e170644f7` |
| [#102](https://github.com/Trend-Leader-capstoneProject/feature/pull/102) | 2026-11-14 | Revert "[feat/infra] B-2 preflight 추가" | `fix/revert-accidental-b2-on-dev` | `dev` | MERGED | N | `7eb81a1e6e723dda2cc00d7638be5ce563f77e7a` |
| [#103](https://github.com/Trend-Leader-capstoneProject/feature/pull/103) | 2026-11-14 | [feat/infra] B-2 preflight 추가 | `feat/phase-3-b-2-preflight-b2-clean-v2` | `dev` | MERGED | N | `0a731da4b38f8be808400711ec635982cea3a76c` |
| [#104](https://github.com/Trend-Leader-capstoneProject/feature/pull/104) | 2026-11-14 | [docs/infra] B-2 Preflight P0 운영 계약 동결 | `docs/infra-b2-p0-frozen-20261114` | `dev` | MERGED | N | `cd079ed3886234e6f9df21613f31613f13c8bdd2` |
| [#105](https://github.com/Trend-Leader-capstoneProject/feature/pull/105) | 2026-11-14 | [feat/account] 내 정보·계정 관리와 로그인 세션 확장 (by. ys(dbstjq)) | `feat/my-info-account-auth` | `dev` | MERGED | Y | `3a370e02a9f9e4d2167c265a853cd890159934c8` |
| [#106](https://github.com/Trend-Leader-capstoneProject/feature/pull/106) | 2026-11-14 | [docs/account] SD-005 회원 탈퇴 Hard Delete 후속 결정 및 통합 검증 게이트 | `docs/sd005-hard-delete-followup-20261114` | `dev` | MERGED | N | `ce2c370c0b4703e3ac4e765bf3755d5249334824` |
| [#107](https://github.com/Trend-Leader-capstoneProject/feature/pull/107) | 2026-11-15 | [fix/account] 구형 계정 Migration --apply 차단 및 회귀 테스트 | `fix/account-migration-apply-guard` | `feat/my-info-account-auth` | CLOSED WITHOUT MERGE | N | — |
| [#108](https://github.com/Trend-Leader-capstoneProject/feature/pull/108) | 2026-11-15 | [fix/test] 테스트 Migration 대상 승인값 검증 및 Alembic 사전 차단 | `fix/test-migration-target-guard` | `dev` | MERGED | N | `5e38d462b33b3456d563ee3a2c65aa1327969ce3` |
| [#109](https://github.com/Trend-Leader-capstoneProject/feature/pull/109) | 2026-11-15 | [integration-only] Account MVP 후보에 #105 + #107 반영 | `fix/account-migration-apply-guard` | `integration/account-mvp-20261115` | MERGED | N | `4ec52063975b9393b21f7ca5919645305d627ede` |
| [#110](https://github.com/Trend-Leader-capstoneProject/feature/pull/110) | 2026-11-15 | [integration-only] Account MVP 후보에 #108 Fixture guard 반영 | `fix/test-migration-target-guard` | `integration/account-mvp-20261115` | MERGED | N | `5e38d462b33b3456d563ee3a2c65aa1327969ce3` |
| [#111](https://github.com/Trend-Leader-capstoneProject/feature/pull/111) | 2026-11-15 | [MVP] 개인화 홈 헤더·관심사 필터 복원 및 회원가입 키보드 대응 | `fix/mvp-ui-final-20261115` | `integration/account-mvp-20261115` | MERGED | N | `07608f45da1a1793f31cee5731f6e7bf94ad583e` |
| [#113](https://github.com/Trend-Leader-capstoneProject/feature/pull/113) | 2026-11-15 | [feat/mvp] 계정·인증·트렌드 UI MVP 통합 (11/15 검증 후보) | `integration/account-mvp-20261115` | `dev` | MERGED | Y | `c83e86d2615e1f54d48ce8de52f0adc036594434` |
| [#114](https://github.com/Trend-Leader-capstoneProject/feature/pull/114) | 2026-11-15 | docs(infra): Backend image handoff gate v0.1 | `docs/backend-image-handoff-gate-20261115` | `dev` | MERGED | N | `7fa77169f951c0c6289f49c4946b6aa8b4490a89` |
| [#115](https://github.com/Trend-Leader-capstoneProject/feature/pull/115) | 2026-11-15 | build(backend): Python 기반 이미지 고정 및 런타임 파일 빌드 제외 | `review/backend-image-preflight-20261115` | `dev` | MERGED | N | `ecaf9e3d3ce0543f3ccc874c038f8b4a5239c44d` |
| [#116](https://github.com/Trend-Leader-capstoneProject/feature/pull/116) | 2026-11-17 | fix(responses): 전시 검색 pending open_page 한정 호환 | `fix/responses-demo-open-page-partial-20261117` | `feat/responses-live-mvp-20261116` | MERGED | N | `5a61685a0b8cf4cdc66928ee5857a1c7e9c0d59b` |
| [#117](https://github.com/Trend-Leader-capstoneProject/feature/pull/117) | 2026-11-17 | [feat/migration] Alembic 외부 Connection 지원 및 회귀 테스트 추가 | `feat/p3b2-l2-external-connection` | `dev` | MERGED | N | `b6831cf5d855fa5b3b02adaf8a350f83ded86487` |
| [#118](https://github.com/Trend-Leader-capstoneProject/feature/pull/118) | 2026-11-17 | [test/migration] D-2 격리 환경 L-2 Connection Lock 통합 테스트 준비 | `feat/p3b2-l2-external-connection` | `dev` | MERGED | N | `1aa516a09a9e1810d19066047cc159f0022fa7fc` |
| [#119](https://github.com/Trend-Leader-capstoneProject/feature/pull/119) | 2026-11-17 | [feat/migration] B-3 승인 Manifest 및 Preflight 증거 대조 | `feat/phase-3-b-2-b3-manifest` | `dev` | MERGED | N | `641cde6b748a69d54930dc3415ed71e5955fac9a` |
| [#120](https://github.com/Trend-Leader-capstoneProject/feature/pull/120) | 2026-11-17 | [feat/migration] Guard APPLY 내부 통합과 운영 차단 유지 | `feat/phase-3-b-2-guard-apply` | `dev` | MERGED | N | `0d01fc046adde21d49b33ea805ff30ddc96294e4` |
| [#121](https://github.com/Trend-Leader-capstoneProject/feature/pull/121) | 2026-11-17 | [build] apk 빌드 초안 | `feat/exhibition-apk-config-20261117` | `dev` | MERGED | Y | `83f3cd70989acf806cf809c53739c2f68dad471f` |
| [#122](https://github.com/Trend-Leader-capstoneProject/feature/pull/122) | 2026-11-19 | [docs/trend-collection] 제한적 자동 게시 정책 개정안 v0.1 | `docs/auto-trend-publication-policy-20261119` | `dev` | MERGED | N | `cc969371ac65d4f808bec88a22812b172c98df2b` |
| [#123](https://github.com/Trend-Leader-capstoneProject/feature/pull/123) | 2026-11-19 | [20261119] YS 앱 안정화 수정 작업 반영 | `fix/app-adjustments-20261118` | `dev` | MERGED | Y | `b2b5b09b9c2e7c7e10daf2f540f3672de773bd91` |
| [#124](https://github.com/Trend-Leader-capstoneProject/feature/pull/124) | 2026-11-19 | docs: 로컬 개발 및 Lightsail 배포 환경 가이드 추가 | `docs/local-lightsail-environment-guide-20261119` | `dev` | MERGED | N | `e40b5da13ccba0686e8f7ec30d55576af6d4d580` |
| [#125](https://github.com/Trend-Leader-capstoneProject/feature/pull/125) | 2026-11-19 | [~2026.11.19] 작업 내역 반영 | `dev` | `main` | MERGED | Y | `1e6a45d3bc5134d479c792cf492f44ea724e9845` |
| [#126](https://github.com/Trend-Leader-capstoneProject/feature/pull/126) | 2026-11-19 | [feat/trend-collection] AP-1 읽기 전용 Godot 수집기 추가 | `feat/ap1-source-first-collector` | `dev` | MERGED | N | `3e9af3ebbb882abda2c34d4f5ae05973284059c8` |
| [#127](https://github.com/Trend-Leader-capstoneProject/feature/pull/127) | 2026-11-19 | [feat/trend-publication] AP-3 격리 DB 대상 사전 검증 추가 | `feat/ap3-writer-isolation` | `dev` | MERGED | N | `142005ad6a6bf9acd72ca86f1d4921fda9c92ec9` |
| [#128](https://github.com/Trend-Leader-capstoneProject/feature/pull/128) | 2026-11-19 | [feat/trend-publication] AP-3 격리 권한 관측 및 Release 중복 조회 추가 | `feat/ap3-writer-db-observation` | `dev` | MERGED | N | `2bc6df88a79f35359241f8b585081804eeff6c3e` |
| [#129](https://github.com/Trend-Leader-capstoneProject/feature/pull/129) | 2026-11-19 | [fix/trend-publication] MariaDB GRANT 계정 백틱 표기 검증 수정 | `fix/ap3-mariadb-grant-quoting` | `dev` | MERGED | N | `10e6c83c67a3261b8c850f0b40563bc06f6e863c` |
| [#130](https://github.com/Trend-Leader-capstoneProject/feature/pull/130) | 2026-11-19 | [feat/trend-publication] AP-3 합성 Transaction 및 영속 Journal 시험 추가 | `feat/ap3-writer-transaction-core` | `dev` | MERGED | N | `b2b4becffda9033e83c5c030488f0dcea40c60f6` |
| [#131](https://github.com/Trend-Leader-capstoneProject/feature/pull/131) | 2026-11-19 | [feat/trend-publication] AP-3 격리 MariaDB 합성 저장 시험 진입점 추가 | `feat/ap3-mariadb-fixture` | `dev` | MERGED | N | `7d79034a0663806b65bef6e3d5cbe4a5075eea8b` |
| [#132](https://github.com/Trend-Leader-capstoneProject/feature/pull/132) | 2026-11-19 | [feat/trend-publication] AP-2 규칙 기반 비게시 Preview 및 정책 반영 | `feat/ap2-rule-first-preview` | `dev` | MERGED | N | `7eacb8682b8017f17452af5a941f0613d5904835` |
| [#133](https://github.com/Trend-Leader-capstoneProject/feature/pull/133) | 2026-11-19 | [feat/trend-publication] AP-3C 설계 확정 및 3C-1 비게시 정책·후보 계약 | `feat/ap3c1-publication-policy` | `dev` | MERGED | N | `858cb08f8a395f50e94dc83f4046db9ce5364e5d` |
| [#134](https://github.com/Trend-Leader-capstoneProject/feature/pull/134) | 2026-11-19 | [feat/trend-publication] AP-3C-2 단건 정책 Snapshot 연결 및 작업 인수인계 | `feat/ap3c2-writer-integration` | `dev` | MERGED | N | `92a71d9c6d0e6eb10b2a8b280c88219812f00d86` |
| [#135](https://github.com/Trend-Leader-capstoneProject/feature/pull/135) | 2026-11-19 | [feat/trend-publication] 실제 자동 공급 Stage 1 및 공급원 확장 경계 구현 | `feat/auto-supply-stage1` | `dev` | MERGED | N | `0d264f1a528e3ed4b50e983b06ec5b21c54fea5d` |
| [#136](https://github.com/Trend-Leader-capstoneProject/feature/pull/136) | 2026-11-19 | feat: Stage 2 자동 공급 단회 실행 및 운영 철회 제어 | `feat/auto-supply-stage2-control` | `dev` | MERGED | N | `52fe4a851a53c3d91654f859a6934df2c315c6a6` |
| [#137](https://github.com/Trend-Leader-capstoneProject/feature/pull/137) | 2026-11-20 | feat: IGDB 게임 관심도 및 복수 공급원 Scheduler 확장 (Phase 4-C/4-D) | `feat/igdb-auto-supply` | `dev` | MERGED | Y | `de08d2f3f7e0586deebd0683cab935e15b7c572a` |
| [#138](https://github.com/Trend-Leader-capstoneProject/feature/pull/138) | 2026-11-21 | feat: IGDB verified data in Expo dev-only TrendCard | `feat/igdb-expo-dev-preview` | `dev` | CLOSED WITHOUT MERGE | N | — |
| [#139](https://github.com/Trend-Leader-capstoneProject/feature/pull/139) | 2026-11-21 | chore: align IGDB 30-day lifecycle and nonblocking G6 for real supply | `feat/igdb-operational-supply` | `dev` | MERGED | N | `3a0a42a28296989d5a1c4d2f11986a2c74907b76` |
| [#140](https://github.com/Trend-Leader-capstoneProject/feature/pull/140) | 2026-11-22 | feat: SearchApi discovery and protected operational connection (draft) | `feat/searchapi-verified-discovery` | `dev` | MERGED | Y | `ca1a0e004fda1d03895e906e4a58257df3f07e18` |
| [#141](https://github.com/Trend-Leader-capstoneProject/feature/pull/141) | 2026-11-23 | ci: minimal GitHub Actions checks for capstone deliverables | `chore/minimal-ci-actions-20261123` | `dev` | MERGED | Y | `2be62764282369f24807987099a4fda53623c522` |
| [#142](https://github.com/Trend-Leader-capstoneProject/feature/pull/142) | 2026-11-28 | [feat] 시연용 트렌드 자동 공급·썸네일·관련 기사 통합 (STEP 9) | `feat/exhibition-category-thumbnail` | `dev` | MERGED | Y | `0ee1cefae6b775a8181885296de5dca60d0f6b8e` |
| [#143](https://github.com/Trend-Leader-capstoneProject/feature/pull/143) | 2026-11-28 | feat: improve automatic trend supply diversity (STEP 9-C) | `feat/auto-supply-diversity` | `dev` | MERGED | Y | `a83e1ae7589f713455fac9d0c2b68cc91bcf0a48` |
| [#144](https://github.com/Trend-Leader-capstoneProject/feature/pull/144) | 2026-12-02 | [feat] Lightsail API 반자동 CD 기반 및 읽기 전용 점검 | `feat/exhibition-cd` | `dev` | MERGED | Y | `eaeb4e10fa2c013520a1656730175f7b5dfc8df2` |
| [#145](https://github.com/Trend-Leader-capstoneProject/feature/pull/145) | 2026-12-03 | [ci] Register exhibition release workflow on default branch | `chore/exhibition-release-registration` | `main` | MERGED | Y | `6ddecf30b8f81de93ab0dd2f7e767a8ccf3abce6` |
| [#146](https://github.com/Trend-Leader-capstoneProject/feature/pull/146) | 2026-12-04 | fix(cd): separate release and Docker runtime image identity | `fix/cd-image-identity` | `dev` | MERGED | Y | `2b3c6a7c5876d98906fa4c1318f939af85419c3a` |
| [#147](https://github.com/Trend-Leader-capstoneProject/feature/pull/147) | 2026-12-04 | fix(cd): prevent profile volume initialization during candidate create | `fix/cd-profile-volume-nocopy` | `dev` | MERGED | Y | `e7fd042ce7b32e2eaa32767438257f6128dec0ee` |
| [#148](https://github.com/Trend-Leader-capstoneProject/feature/pull/148) | 2026-12-05 | docs: Lightsail CD 운영 준비 완료 및 후속 공급 인수인계 | `docs/lightsail-cd-completion-handoff` | `dev` | MERGED | N | `593d309175e4b18a1d94900f872aee03a43c398b` |
| [#149](https://github.com/Trend-Leader-capstoneProject/feature/pull/149) | 2026-12-05 | fix: OpenTelemetry 1.46.0 호환성 오류 차단 | `fix/otel-logging-compatibility` | `dev` | MERGED | Y | `8579caecf616d6c1319ae17027963a21f81b38d7` |
| [#150](https://github.com/Trend-Leader-capstoneProject/feature/pull/150) | 2026-12-05 | EXP-R17: Wikidata 제한 진단 및 비게시 사전 검사 | `feat/exp-r17-wikidata-diagnostics` | `dev` | OPEN | Y | — |
| [#151](https://github.com/Trend-Leader-capstoneProject/feature/pull/151) | 2026-12-05 | docs: EXP-R18-A 확정 및 2차 시연 범위 인수인계 | `docs/exp-r18-a-handoff` | `dev` | MERGED | Y | `20e5e6fe1ba4ef0a756664288ec456a144fa6d25` |
| [#152](https://github.com/Trend-Leader-capstoneProject/feature/pull/152) | 2026-12-06 | EXP-R19: 최소 카드 표현 개선 및 R18/R19 설계 동결 | `feat/exp-r19-card-presentation` | `dev` | MERGED | Y | `7123e7bb9aeda4a9c1c10863386414e7a60a822d` |
| [#153](https://github.com/Trend-Leader-capstoneProject/feature/pull/153) | 2026-12-06 | EXP-R20: 독립 검색 관심도 공급 및 Contextual V2 개선 | `feat/exp-r20-contextual-v2` | `dev` | MERGED | Y | `d5d3fb0b6d936740f7ee767e5ee49205698f931c` |
| [#154](https://github.com/Trend-Leader-capstoneProject/feature/pull/154) | 2026-12-07 | R20 운영 전환 준비 및 실제 preflight 증거 | `ops/r20-runtime-preparation` | `dev` | MERGED | Y | `17594a40c535fec197746f87bb604ab183e491bb` |
| [#155](https://github.com/Trend-Leader-capstoneProject/feature/pull/155) | 2026-12-08 | [docs] README 구현 현황 및 개발 환경 안내 최신화 | `docs/readme-current` | `dev` | OPEN | Y | — |
| [#156](https://github.com/Trend-Leader-capstoneProject/feature/pull/156) | 2026-12-08 | [docs] R20-R1 운영 갱신 및 공급 실증 기록 | `docs/r20-r1-operations-evidence` | `dev` | OPEN | Y | — |

## 2. 현재 원격에 없는 PR Head 이름 54개

이름 부재는 실제 삭제 이벤트와 동일하지 않음.

| 과거 PR head | 연결 PR |
| --- | --- |
| `backend-init` | [#5](https://github.com/Trend-Leader-capstoneProject/feature/pull/5) |
| `docs/auto-trend-publication-policy-20261119` | [#122](https://github.com/Trend-Leader-capstoneProject/feature/pull/122) |
| `docs/backend-image-handoff-gate-20261115` | [#114](https://github.com/Trend-Leader-capstoneProject/feature/pull/114) |
| `docs/fr-b02b-lean-observation-evidence-20261109` | [#86](https://github.com/Trend-Leader-capstoneProject/feature/pull/86) |
| `docs/g5-c4-api-db-onboarding` | [#81](https://github.com/Trend-Leader-capstoneProject/feature/pull/81) |
| `docs/g5-p1-mariadb-hold-pass-20261113` | [#97](https://github.com/Trend-Leader-capstoneProject/feature/pull/97) |
| `docs/github-write-safety-policy` | [#71](https://github.com/Trend-Leader-capstoneProject/feature/pull/71) |
| `docs/infra-b2-p0-frozen-20261114` | [#104](https://github.com/Trend-Leader-capstoneProject/feature/pull/104) |
| `docs/lightsail-cd-completion-handoff` | [#148](https://github.com/Trend-Leader-capstoneProject/feature/pull/148) |
| `docs/local-lightsail-environment-guide-20261119` | [#124](https://github.com/Trend-Leader-capstoneProject/feature/pull/124) |
| `docs/p4-a1-b2-final-review-20261108` | [#82](https://github.com/Trend-Leader-capstoneProject/feature/pull/82) |
| `docs/p4-frb01-observation-contract-20261108` | [#83](https://github.com/Trend-Leader-capstoneProject/feature/pull/83) |
| `docs/phase-3-b-2-design-drafts-20261112` | [#94](https://github.com/Trend-Leader-capstoneProject/feature/pull/94) |
| `docs/phase-3-b-2-ma1-v1-20261113` | [#95](https://github.com/Trend-Leader-capstoneProject/feature/pull/95) |
| `docs/phase-3-b-2-preflight-b2-20261114` | [#101](https://github.com/Trend-Leader-capstoneProject/feature/pull/101) |
| `docs/real-data-source-evidence-naming` | [#91](https://github.com/Trend-Leader-capstoneProject/feature/pull/91) |
| `docs/restore-trend-publication-20261108` | [#84](https://github.com/Trend-Leader-capstoneProject/feature/pull/84) |
| `docs/rss-source-evidence-fallback-review-20261109` | [#85](https://github.com/Trend-Leader-capstoneProject/feature/pull/85) |
| `docs/sd005-hard-delete-followup-20261114` | [#106](https://github.com/Trend-Leader-capstoneProject/feature/pull/106) |
| `feat-auth-password-mvp-20261014` | [#77](https://github.com/Trend-Leader-capstoneProject/feature/pull/77) |
| `feat-category-seed` | [#72](https://github.com/Trend-Leader-capstoneProject/feature/pull/72) |
| `feat/ap1-source-first-collector` | [#126](https://github.com/Trend-Leader-capstoneProject/feature/pull/126) |
| `feat/ap2-rule-first-preview` | [#132](https://github.com/Trend-Leader-capstoneProject/feature/pull/132) |
| `feat/ap3-mariadb-fixture` | [#131](https://github.com/Trend-Leader-capstoneProject/feature/pull/131) |
| `feat/ap3-writer-db-observation` | [#128](https://github.com/Trend-Leader-capstoneProject/feature/pull/128) |
| `feat/ap3-writer-isolation` | [#127](https://github.com/Trend-Leader-capstoneProject/feature/pull/127) |
| `feat/ap3-writer-transaction-core` | [#130](https://github.com/Trend-Leader-capstoneProject/feature/pull/130) |
| `feat/ap3c1-publication-policy` | [#133](https://github.com/Trend-Leader-capstoneProject/feature/pull/133) |
| `feat/ap3c2-writer-integration` | [#134](https://github.com/Trend-Leader-capstoneProject/feature/pull/134) |
| `feat/auto-supply-stage1` | [#135](https://github.com/Trend-Leader-capstoneProject/feature/pull/135) |
| `feat/auto-supply-stage2-control` | [#136](https://github.com/Trend-Leader-capstoneProject/feature/pull/136) |
| `feat/fr-b02b-phase4a-cli` | [#88](https://github.com/Trend-Leader-capstoneProject/feature/pull/88) |
| `feat/igdb-expo-dev-preview` | [#138](https://github.com/Trend-Leader-capstoneProject/feature/pull/138) |
| `feat/igdb-operational-supply` | [#139](https://github.com/Trend-Leader-capstoneProject/feature/pull/139) |
| `feat/p3b2-l2-external-connection` | [#117](https://github.com/Trend-Leader-capstoneProject/feature/pull/117), [#118](https://github.com/Trend-Leader-capstoneProject/feature/pull/118) |
| `feat/p4-fr-b02b-pure-binding` | [#99](https://github.com/Trend-Leader-capstoneProject/feature/pull/99) |
| `feat/phase-3-b-2-b3-manifest` | [#119](https://github.com/Trend-Leader-capstoneProject/feature/pull/119) |
| `feat/phase-3-b-2-guard-apply` | [#120](https://github.com/Trend-Leader-capstoneProject/feature/pull/120) |
| `feat/phase-3-b-2-guard-deny-b1-20261113` | [#100](https://github.com/Trend-Leader-capstoneProject/feature/pull/100) |
| `feat/phase-3-b-2-migration-db-settings-20261113` | [#96](https://github.com/Trend-Leader-capstoneProject/feature/pull/96) |
| `feat/phase-3-b-2-preflight-b2-clean-v2` | [#103](https://github.com/Trend-Leader-capstoneProject/feature/pull/103) |
| `feat/phase4b1-review-candidate` | [#92](https://github.com/Trend-Leader-capstoneProject/feature/pull/92) |
| `feat/phase4b2-protected-review-registration` | [#93](https://github.com/Trend-Leader-capstoneProject/feature/pull/93) |
| `feat/responses-web-search-s1-normalizer` | [#98](https://github.com/Trend-Leader-capstoneProject/feature/pull/98) |
| `feature/orm-user-profile-oauth` | [#39](https://github.com/Trend-Leader-capstoneProject/feature/pull/39) |
| `fix/account-migration-apply-guard` | [#107](https://github.com/Trend-Leader-capstoneProject/feature/pull/107), [#109](https://github.com/Trend-Leader-capstoneProject/feature/pull/109) |
| `fix/ap3-mariadb-grant-quoting` | [#129](https://github.com/Trend-Leader-capstoneProject/feature/pull/129) |
| `fix/mvp-ui-final-20261115` | [#111](https://github.com/Trend-Leader-capstoneProject/feature/pull/111) |
| `fix/responses-demo-open-page-partial-20261117` | [#116](https://github.com/Trend-Leader-capstoneProject/feature/pull/116) |
| `fix/revert-accidental-b2-on-dev` | [#102](https://github.com/Trend-Leader-capstoneProject/feature/pull/102) |
| `fix/test-migration-target-guard` | [#108](https://github.com/Trend-Leader-capstoneProject/feature/pull/108), [#110](https://github.com/Trend-Leader-capstoneProject/feature/pull/110) |
| `frontend-init` | [#7](https://github.com/Trend-Leader-capstoneProject/feature/pull/7), [#10](https://github.com/Trend-Leader-capstoneProject/feature/pull/10) |
| `review/backend-image-preflight-20261115` | [#115](https://github.com/Trend-Leader-capstoneProject/feature/pull/115) |
| `test/fr-b02b-filesystem-safety-20261109` | [#89](https://github.com/Trend-Leader-capstoneProject/feature/pull/89) |

## 3. 현재 원격 브랜치 40개

| Branch | HEAD SHA | protected | PR Head 이력 |
| --- | --- | --- | --- |
| `chore/exhibition-release-registration` | `b876c30757d55bc9ebe9889e61f024c882982fbd` | N | Y |
| `chore/minimal-ci-actions-20261123` | `78009e72b01eff0bb0db6b938d51b5a32a00a15a` | N | Y |
| `dev` | `17594a40c535fec197746f87bb604ab183e491bb` | Y | Y |
| `docs/exp-r18-a-handoff` | `a42387b55d0ea540661b424907009534f98fc774` | N | Y |
| `docs/g4-fastapi01630-evidence-a1` | `ce2c370c0b4703e3ac4e765bf3755d5249334824` | N | N |
| `docs/r20-r1-operations-evidence` | `384d471ab84b34a882b61a61dae67427de72f845` | N | Y |
| `docs/readme-current` | `a0b297c995c6769e6d2304f040792d6db83b625f` | N | Y |
| `docs/trend-list-design-v1` | `d870adf06ba5f95a0773d1afad4326809560dc5a` | N | Y |
| `feat/auto-supply-diversity` | `5ef1c62bbc51866b08e2a79cb374718ee1e71948` | N | Y |
| `feat/b2-preflight-dev-integration-20261116` | `865adaddc50708303bad9b57109dbc1cbf6ed071` | N | N |
| `feat/b-lite-exhibition-manual-20261117` | `a0fe6e025316d14adaeba9bda9f49c603f1cb551` | N | N |
| `feat/exhibition-apk-config-20261117` | `c40af70d9a2e130849442e8243ec2522f9de2745` | N | Y |
| `feat/exhibition-category-thumbnail` | `5423784ce33f050ac1143f40f932cc23eb7b55bf` | N | Y |
| `feat/exhibition-cd` | `7c925c174a594ef1a1602d7fb90d93dd435e452b` | N | Y |
| `feat/exp-r17-wikidata-diagnostics` | `b1641bf8f6abd89a138fa2b7c94e74b90d46244e` | N | Y |
| `feat/exp-r19-card-presentation` | `e920beb7e2db72837eb7572d214226bb11681150` | N | Y |
| `feat/exp-r20-contextual-v2` | `8093bbd71cfccf16277ebd96d6dfa4fa8efdac73` | N | Y |
| `feat/igdb-auto-supply` | `8668956cd471d34a241bfa0528f8ee9937f52c1d` | N | Y |
| `feat/my-info-account-auth` | `3a370e02a9f9e4d2167c265a853cd890159934c8` | N | Y |
| `feat/responses-live-mvp-20261116` | `5a61685a0b8cf4cdc66928ee5857a1c7e9c0d59b` | N | N |
| `feat/responses-web-search-gate-c1` | `3c07c0979e92b0a5b38602624b308de3be5de4fe` | N | N |
| `feat/searchapi-verified-discovery` | `5b83ba1d3ea91d1c78d73a2dd035363acb805a11` | N | Y |
| `feat-auth` | `2e5227eaade55c748df3614214cb9500b3b911cb` | N | Y |
| `feat-category` | `f70b2102a1911da75700bf73b3f390ff7da1269c` | N | N |
| `feat-interest` | `55ce6bdd45c77e8bb9a8100504244f6f62fdf92c` | N | Y |
| `feat-interest-edit` | `95f60331bd143bbbfa281fb2d6d2b707303f39f4` | N | Y |
| `feat-personalized-trend-list` | `109c0687c9ae1c02d842d6b11b4f3cb409576dd4` | N | Y |
| `feat-rss-p1-parser` | `597b2a0904cca75c3bda330ce2e3b6148f80bd58` | N | Y |
| `feat-signup` | `1ba1216b56a14cc7fd6e702d4d5671eb2c492841` | N | N |
| `feat-trend-list` | `7851519fa47f6e69cafbe2a983f1f482509757e5` | N | Y |
| `feature/orm` | `b6262d51033e910046ac1cd2a7dff2a8fc75be39` | N | Y |
| `fix/app-adjustments-20261118` | `cdb524fc0958a897a77ce471410bad4825152d46` | N | Y |
| `fix/cd-image-identity` | `07c655948e4c85071abf2027cf005f47be38cbd1` | N | Y |
| `fix/cd-profile-volume-nocopy` | `a6655ee21b1ab7c3ae18919b827262369e5e8795` | N | Y |
| `fix/demo-seed-db-target-guard` | `8c9ebdf5c15243d5b219cf430bbe50317b026eaf` | N | Y |
| `fix/otel-logging-compatibility` | `642c915c508ef9ca9ff86e8570b818e6a611b110` | N | Y |
| `init-b` | `6e82d2c730c729c73134ddda57d84fc944acc192` | N | Y |
| `integration/account-mvp-20261115` | `c83e86d2615e1f54d48ce8de52f0adc036594434` | N | Y |
| `main` | `6ddecf30b8f81de93ab0dd2f7e767a8ccf3abce6` | Y | Y |
| `ops/r20-runtime-preparation` | `cb1a5ca51aa5ec491ec15f6da53b21446543c835` | N | Y |

실제 현재 조회 가능한 원격 목록의 정적 스냅샷임. 로컬 reflog·PR 없이 삭제된 branch·전체 commit DAG 및 모든 review 이력 미포함임. 과거 브랜치 복원/삭제/PR 병합 없음. 제품/서버/APK 유지 및 개발 동결 결정에 따름.
