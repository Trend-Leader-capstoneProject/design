# Trend Leader — 04 DB 스키마 DDL

> v1.0 검토용 | 2026-12-08 KST | feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> Alembic head `d3a9f27c6b41` | MariaDB
> [통합 DDL SQL](04_Trend_Leader_Schema_DDL_20261208.sql)

## 1. 산출물의 성격

실제 5개 Migration의 최종 논리 테이블 구조를 재구성한 제출용 schema-only DDL이다. 초기 ERD v2.1의 13개 테이블과 비교하여 4개 신규 테이블 및 카테고리/닉네임 변경을 반영한다. 실제 운영 DB dump 또는 SHOW CREATE TABLE 결과가 아니며 기존 DB에 적용하는 migration script도 아니다. 실제 운영 배포 revision 및 실제 DB revision은 별도 확인 대상이다.

기존 [초기 ERD v2.1](../../docs/DB/trend_leader_erd_v2.1_working.vuerd.json), [Schema Decisions v2.1](../../docs/DB/schema_decisions_v2.1.md), [초기 SQL 보관본](../../docs/DB/이전/Trend_Leader_fixed.sql)을 그대로 보존한다. 현재 스키마의 권위 원본은 [Alembic revisions](https://github.com/Trend-Leader-capstoneProject/feature/tree/17594a40c535fec197746f87bb604ab183e491bb/backend/alembic/versions)과 [ORM 모델](https://github.com/Trend-Leader-capstoneProject/feature/tree/17594a40c535fec197746f87bb604ab183e491bb/backend/app/models)이다.

## 2. 스키마 요약

| 항목 | 수량 |
| --- | ---: |
| 초기 ERD v2.1 | 13 |
| 현재 애플리케이션 테이블 | 17 |
| 신규 테이블 | 4 |
| 컬럼 | 116 |
| PK | 17 |
| FK | 18 |
| 명시적 UNIQUE | 20 |
| 명시적 CHECK | 2 |
| 명시적 비유니크 조회 Index | 11 |

PK/UNIQUE/비유니크 Index를 구분 집계. InnoDB의 FK 지원 자동 인덱스, 실제 엔진이 생성하는 이름/속성, Alembic 자체 alembic_version 테이블은 제외한다. SQL에는 사용자 데이터, Seed, 권한 및 인증 정보 없음.

| 테이블 | 목적 | 컬럼 | PK | FK | UQ | CK | IDX | 활용 범위 |
| --- | --- | ---: | --- | ---: | ---: | ---: | ---: | --- |
| categories | 대분류/세부분류 자기 참조 | 6 | category_id | 1 | 1 | 0 | 2 | 현재 기능 연결 |
| trends | 트렌드 본체 | 9 | trend_id | 0 | 1 | 0 | 1 | 현재 기능 연결 |
| users | 계정 및 비밀번호 해시 | 10 | user_id | 0 | 2 | 0 | 0 | 현재 기능 연결 |
| oauth_accounts | OAuth 연결 | 6 | oauth_id | 1 | 1 | 0 | 0 | 설계 기반 보존; 독립 기능 미구현/후속 |
| search_logs | 최근 검색어 | 7 | search_log_id | 2 | 1 | 0 | 1 | 설계 기반 보존; 독립 기능 미구현/후속 |
| trend_ai_analyses | AI 분석 버전 | 10 | analysis_id | 1 | 1 | 0 | 0 | 설계 기반 보존; 독립 기능 미구현/후속 |
| trend_category_map | 트렌드와 카테고리 연결 | 5 | trend_category_id | 2 | 1 | 0 | 1 | 현재 기능 연결 |
| trend_rank_snapshots | 순위 시계열 | 7 | rank_snapshot_id | 1 | 1 | 0 | 2 | 설계 기반 보존; 독립 기능 미구현/후속 |
| trend_sources | 수집 근거·출처 | 8 | source_id | 1 | 1 | 0 | 0 | 현재 기능 연결 |
| user_interest_categories | 사용자 관심 카테고리 | 4 | user_interest_id | 2 | 1 | 0 | 0 | 현재 기능 연결 |
| user_profiles | 닉네임·이미지 참조 | 6 | profile_id | 1 | 2 | 0 | 0 | 현재 기능 연결 |
| user_trend_bookmarks | 저장 트렌드 | 4 | bookmark_id | 2 | 1 | 0 | 1 | 설계 기반 보존; 독립 기능 미구현/후속 |
| trend_related_keywords | 분석별 관련 키워드 | 7 | related_keyword_id | 1 | 1 | 0 | 1 | 설계 기반 보존; 독립 기능 미구현/후속 |
| auth_sessions | 로그인별 세션 | 6 | session_id | 1 | 0 | 0 | 2 | 현재 기능 연결 |
| auth_refresh_tokens | Refresh 해시·세대 이력 | 6 | token_id | 1 | 2 | 0 | 0 | 현재 기능 연결 |
| profile_image_cleanup_jobs | 사진 파일 정리 의도/재시도 | 6 | job_id | 0 | 1 | 0 | 0 | 현재 기능 연결 |
| trend_related_articles | 선택적 관련 기사 | 9 | article_id | 1 | 2 | 2 | 0 | 현재 기능 연결 |

11개 현재 서비스·공급 연결 구조와 6개 설계 기반 테이블을 구분한 설명용 분류이며 데이터 보유/실제 운영 사용률이 아니다. OAuth/검색/북마크/AI 상세/순위 전용 API의 구현을 뜻하지 않는다. [05 API 구현 현황](../03-backend/05_API_구현_미구현_현황표_20261206.md) 참조.

## 3. Migration 이력

| Revision | 변경 |
| --- | --- |
| [2f29fa23597c](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/alembic/versions/2f29fa23597c_create_initial_schema.py) | 초기 13개 테이블, PK/FK/UQ 및 조회 인덱스 |
| [7e9d740c5df1](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/alembic/versions/7e9d740c5df1_add_category_code.py) | categories.category_code nullable native ENUM, UNIQUE |
| [a4d7c9e21f3b](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/alembic/versions/a4d7c9e21f3b_relax_category_name_uniqueness.py) | category_name 전역 UNIQUE 제거, (parent_id,category_name) 비유니크 Index |
| [b7f2c81d9e04](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/alembic/versions/b7f2c81d9e04_add_account_sessions_and_profiles.py) | nickname 50→10, nickname_key NOT NULL UNIQUE, 기존 프로필 backfill, auth_sessions/auth_refresh_tokens/profile_image_cleanup_jobs |
| [d3a9f27c6b41](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/alembic/versions/d3a9f27c6b41_add_trend_related_articles.py) | trend_related_articles 및 2개 UNIQUE, 2개 CHECK |

b7f2c81d9e04는 온라인 데이터 사전검사 및 backfill이 필수이며 as_sql이면 RuntimeError로 차단한다. 따라서 전체 이력의 단순 alembic upgrade head --sql로 DDL을 얻을 수 없다. 본 SQL은 초기 CREATE TABLE에서 이후 컬럼/제약 변경을 접어 넣은 최종 구조 표현이며 데이터 보정·검사·재시도·revision 기록은 재현하지 않는다. MariaDB DDL의 implicit commit 때문에 실제 Migration은 승인된 변경 절차 필요.

## 4. FK 삭제 정책

| 자식 | 컬럼 | 부모 | ON DELETE |
| --- | --- | --- | --- |
| categories | parent_id | categories.category_id | RESTRICT |
| oauth_accounts | user_id | users.user_id | CASCADE |
| search_logs | category_id | categories.category_id | SET NULL |
| search_logs | user_id | users.user_id | CASCADE |
| trend_ai_analyses | trend_id | trends.trend_id | CASCADE |
| trend_category_map | category_id | categories.category_id | RESTRICT |
| trend_category_map | trend_id | trends.trend_id | CASCADE |
| trend_rank_snapshots | trend_id | trends.trend_id | CASCADE |
| trend_sources | trend_id | trends.trend_id | CASCADE |
| user_interest_categories | category_id | categories.category_id | RESTRICT |
| user_interest_categories | user_id | users.user_id | CASCADE |
| user_profiles | user_id | users.user_id | CASCADE |
| user_trend_bookmarks | trend_id | trends.trend_id | CASCADE |
| user_trend_bookmarks | user_id | users.user_id | CASCADE |
| trend_related_keywords | analysis_id | trend_ai_analyses.analysis_id | CASCADE |
| auth_sessions | user_id | users.user_id | CASCADE |
| auth_refresh_tokens | session_id | auth_sessions.session_id | CASCADE |
| trend_related_articles | trend_id | trends.trend_id | CASCADE |

카테고리 계층/관심사/트렌드 매핑은 RESTRICT, 검색 카테고리는 SET NULL, 사용자·트렌드·분석·세션 종속 행은 CASCADE. 이미지 정리 job은 계정 FK 없이 별도 생명주기를 갖는다. 초기 SD-005 soft-delete 설명과 달리 현재 AccountService.withdraw는 User 물리 삭제 및 DB CASCADE를 수행한다. 기존 status/withdrawn_at/withdraw_reason 컬럼은 Migration에서 제거하지 않았으므로 DDL에 유지했다. 최신 구현을 근거로 초기 설계 원본을 변경하지 않는다.

## 5. 무결성과 주요 조회 정책

- categories.category_code만 UNIQUE, category_name 및 (parent_id,category_name)은 UNIQUE 아님. 대분류/세부분류 2단계, 활성 여부 및 이름 정합성은 DB 구조만으로 전부 보장되지 않고 서비스/Seed 검증 범위이다.
- user_interest_categories(user_id,category_id) 및 trend_category_map(trend_id,category_id) 중복 방지. 대표 카테고리 하나의 규칙은 DB UNIQUE로 강제되지 않는다.
- trends.normalized_title UNIQUE, trend_sources(trend_id,source_key) UNIQUE, platform 및 rank platform은 VARCHAR(30) (ORM enum validation; DB native ENUM/CHECK 아님).
- user_profiles.user_id UNIQUE와 nickname_key UNIQUE; key collation utf8mb4_bin. auth_sessions.session_id CHAR(36), auth_refresh_tokens.token_hash CHAR(64) binary collation, UNIQUE hash 및 (session_id,generation). 원문 Refresh Token 저장하지 않음.
- trend_related_articles는 (trend_id,url_key), (trend_id,selection_order) UNIQUE와 selection_order IN (1,2), published_at <= collected_at CHECK로 최대2개 위치 및 시간 관계 제한. URL 적격성/권리/게시 기간 등은 별도 서비스 정책.
- 명시적 조회 인덱스는 다음과 같다. FK 자동 지원 Index는 포함하지 않음.

| 테이블 | Index | 컬럼 순서 |
| --- | --- | --- |
| categories | ix_categories_parent_id_is_active_sort_order | parent_id, is_active, sort_order |
| categories | ix_categories_parent_id_category_name | parent_id, category_name |
| trends | ix_trends_status_last_collected_at | status, last_collected_at |
| search_logs | ix_search_logs_user_id_searched_at | user_id, searched_at |
| trend_category_map | ix_trend_category_map_category_id_trend_id | category_id, trend_id |
| trend_rank_snapshots | ix_trend_rank_snapshots_platform_snapshot_at_ranking | platform, snapshot_at, ranking |
| trend_rank_snapshots | ix_trend_rank_snapshots_trend_id_snapshot_at | trend_id, snapshot_at |
| user_trend_bookmarks | ix_user_trend_bookmarks_user_id_created_at | user_id, created_at |
| trend_related_keywords | ix_trend_related_keywords_analysis_id_keyword_type_sort_order | analysis_id, keyword_type, sort_order |
| auth_sessions | ix_auth_sessions_user_id | user_id |
| auth_sessions | ix_auth_sessions_expires_at | expires_at |

ORM의 Python default/onupdate는 DB server_default/ON UPDATE와 동일하지 않다. DDL은 Migration의 server_default만 반영한다. 초기 Migration의 comment를 설명용으로 보존한다. categories.category_name comment는 ORM의 '카테고리 표시명'과 초기 Migration의 '카테고리명'이 다르며, nickname 변경 시 실제 MariaDB column comment 보존 여부는 미실측이다. DB/서버의 default engine/charset/collation, auto-generated FK index, 실제 physical comment는 SHOW CREATE TABLE로 별도 검증해야 한다. 신규 4개 테이블의 명시적 ENGINE=InnoDB 및 binary collation 컬럼은 유지한다.

## 6. 검증 및 적용 경계

Migration의 CREATE TABLE/ADD COLUMN/ALTER COLUMN/UNIQUE/INDEX 변경을 정적 추출·합성하고, 초기 ERD의 13개 이름 및 4개 추가 테이블을 대조했다. PK 및 FK 참조 대상, 컬럼 존재, FK 타입, 생성 순서, SET NULL 대상 nullable, 키명 길이 및 중복 테이블을 검사했다. 독립적인 ORM 소스 대조에서 등록 모델 17개/컬럼 116개 전체의 컬럼명·타입·nullable·PK·auto_increment·binary collation·server_default, FK 18개의 참조 및 ON DELETE, UNIQUE 20개와 조회 Index 11개의 이름·컬럼 순서, CHECK 2개의 이름·식이 DDL과 일치했다(불일치 0). 실제 MariaDB 연결/실행은 하지 않았다.

[init.sql](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/sql_script/init.sql)은 DB 생성/선택만 수행하며 전체 DDL이 아니다. 본 SQL은 DB 선택을 포함하지 않는다. 원래 Migration에 없는 DB 생성, DROP/ALTER, DML, Seed, GRANT, alembic_version 삽입을 제공하지 않는다. 기존/운영 DB에 적용하지 않는다. 개발·운영 설치 및 변경은 [01 개발환경 가이드](../01-development-environment/01_Development_Environment_Guide_20261208.md)와 승인된 Alembic 절차 우선.

실제 물리 스키마 확인이 필요하면 승인된 격리 MariaDB에서 정상 online migration으로 빈 DB를 구축한 뒤 schema-only export와 SHOW CREATE TABLE, information_schema를 대조한다. 테스트용 임시 스키마에도 DDL 실행은 별도 승인 범위에서만 수행. 최신 DB revision/데이터/GRANT 및 운영 스키마 동일성, 실제 DDL 실행 성공을 본 산출물로 주장하지 않는다.
