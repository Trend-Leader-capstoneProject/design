-- Trend Leader | 04 DB schema DDL | 2026-12-08 KST
-- Source: feature/dev 17594a40c535fec197746f87bb604ab183e491bb
-- Alembic logical head: d3a9f27c6b41 (5 revisions)
-- Schema-only consolidated reference, NOT an online migration or SHOW CREATE TABLE dump.
-- Do not run on existing / production database. Requires a separately approved empty schema
-- with utf8mb4 / utf8mb4_unicode_ci and InnoDB default engine (init.sql / environment).
-- No CREATE DATABASE, USE, DROP, ALTER, DML, GRANT, seed, or alembic_version stamp.
-- Column comments are logical source comments, not a guarantee of live physical comments.
-- Unspecified storage options inherit database/server defaults as in migrations.

CREATE TABLE `categories` (
  `category_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '카테고리 ID 일련번호',
  `category_name` VARCHAR(100) NOT NULL COMMENT '카테고리명',
  `sort_order` INTEGER NOT NULL DEFAULT 0 COMMENT '화면 노출 순서',
  `is_active` BOOL NOT NULL DEFAULT 1 COMMENT '사용 여부',
  `parent_id` BIGINT NULL COMMENT '상위 카테고리 ID',
  `category_code` ENUM('FASHION', 'FOOD', 'IT_DIGITAL', 'ENTERTAINMENT', 'BEAUTY', 'GAME') NULL COMMENT '카테고리 코드',
  CONSTRAINT `pk_categories` PRIMARY KEY (`category_id`),
  CONSTRAINT `uq_categories_category_code` UNIQUE (`category_code`),
  CONSTRAINT `fk_categories_parent_id_categories` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`category_id`) ON DELETE RESTRICT
) COMMENT='카테고리';
CREATE INDEX `ix_categories_parent_id_is_active_sort_order` ON `categories` (`parent_id`, `is_active`, `sort_order`);
CREATE INDEX `ix_categories_parent_id_category_name` ON `categories` (`parent_id`, `category_name`);

CREATE TABLE `trends` (
  `trend_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '트렌드 정보 ID',
  `title` VARCHAR(255) NOT NULL COMMENT '사용자에게 표시할 트렌드 제목',
  `normalized_title` VARCHAR(255) NOT NULL COMMENT '중복 비교용 정규화 트렌드 제목',
  `summary` TEXT NULL COMMENT '기본 요약',
  `thumbnail_url` TEXT NULL COMMENT '대표 이미지 URL',
  `status` ENUM('ACTIVE', 'HIDDEN') NOT NULL DEFAULT 'ACTIVE' COMMENT '조회 가능 상태',
  `first_collected_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '최초 수집 시각',
  `last_collected_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '마지막 수집 시각',
  `updated_at` DATETIME NULL COMMENT '수정 시각',
  CONSTRAINT `pk_trends` PRIMARY KEY (`trend_id`),
  CONSTRAINT `uq_trends_normalized_title` UNIQUE (`normalized_title`)
) COMMENT='트렌드 정보';
CREATE INDEX `ix_trends_status_last_collected_at` ON `trends` (`status`, `last_collected_at`);

CREATE TABLE `users` (
  `user_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '사용자 ID 일련번호',
  `login_id` VARCHAR(50) NULL COMMENT '로그인 ID',
  `password_hash` VARCHAR(255) NULL COMMENT '비밀번호 해시값',
  `name` VARCHAR(50) NOT NULL COMMENT '사용자 이름',
  `email` VARCHAR(255) NULL COMMENT '이메일 & OAuth 연동',
  `status` ENUM('ACTIVE', 'WITHDRAWN', 'SUSPENDED') NOT NULL DEFAULT 'ACTIVE' COMMENT '계정 상태',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '사용자 가입 시각',
  `updated_at` DATETIME NULL COMMENT '계정 수정 시각',
  `withdrawn_at` DATETIME NULL COMMENT '탈퇴 시각',
  `withdraw_reason` VARCHAR(255) NULL COMMENT '회원 탈퇴 사유',
  CONSTRAINT `pk_users` PRIMARY KEY (`user_id`),
  CONSTRAINT `uq_users_email` UNIQUE (`email`),
  CONSTRAINT `uq_users_login_id` UNIQUE (`login_id`)
) COMMENT='사용자';

CREATE TABLE `oauth_accounts` (
  `oauth_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'OAuth 계정 ID 일련번호',
  `user_id` BIGINT NOT NULL COMMENT '사용자 ID',
  `provider` ENUM('GOOGLE') NOT NULL DEFAULT 'GOOGLE' COMMENT '정보 제공자',
  `provider_user_id` VARCHAR(100) NOT NULL COMMENT '외부 서비스 사용자 식별값',
  `email` VARCHAR(255) NOT NULL COMMENT 'OAuth 이메일',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'OAuth 계정 연동 시각',
  CONSTRAINT `pk_oauth_accounts` PRIMARY KEY (`oauth_id`),
  CONSTRAINT `uq_oauth_accounts_provider_provider_user_id` UNIQUE (`provider`, `provider_user_id`),
  CONSTRAINT `fk_oauth_accounts_user_id_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) COMMENT='OAuth 계정';

CREATE TABLE `search_logs` (
  `search_log_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '검색 기록 ID 일련번호',
  `keyword` VARCHAR(255) NOT NULL COMMENT '사용자가 입력한 검색어 원문',
  `normalized_keyword` VARCHAR(255) NOT NULL COMMENT '중복 비교용 정규화 검색어',
  `result_count` INTEGER NOT NULL DEFAULT 0 COMMENT '검색 결과 건수',
  `searched_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '검색 실행 시각',
  `user_id` BIGINT NOT NULL COMMENT '검색을 실행한 사용자 ID',
  `category_id` BIGINT NULL COMMENT '검색 시 적용한 카테고리 ID',
  CONSTRAINT `pk_search_logs` PRIMARY KEY (`search_log_id`),
  CONSTRAINT `uq_search_logs_user_id_normalized_keyword` UNIQUE (`user_id`, `normalized_keyword`),
  CONSTRAINT `fk_search_logs_category_id_categories` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_search_logs_user_id_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) COMMENT='사용자별 최근 검색어';
CREATE INDEX `ix_search_logs_user_id_searched_at` ON `search_logs` (`user_id`, `searched_at`);

CREATE TABLE `trend_ai_analyses` (
  `analysis_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'AI 분석 ID 일련번호',
  `analysis_version` INTEGER NOT NULL COMMENT '트렌드별 AI 분석 버전',
  `one_line_summary` VARCHAR(500) NOT NULL COMMENT 'AI 한줄 요약',
  `reason_text` TEXT NOT NULL COMMENT '유행 이유 설명',
  `detail_text` TEXT NULL COMMENT '상세 설명',
  `model_provider` VARCHAR(30) NOT NULL COMMENT 'AI 모델 제공자',
  `model_name` VARCHAR(100) NOT NULL COMMENT '사용 AI 모델명',
  `prompt_version` VARCHAR(30) NOT NULL COMMENT '분석 프롬프트 버전',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'AI 분석 생성 시각',
  `trend_id` BIGINT NOT NULL COMMENT '트렌드 정보 ID',
  CONSTRAINT `pk_trend_ai_analyses` PRIMARY KEY (`analysis_id`),
  CONSTRAINT `uq_trend_ai_analyses_trend_id_analysis_version` UNIQUE (`trend_id`, `analysis_version`),
  CONSTRAINT `fk_trend_ai_analyses_trend_id_trends` FOREIGN KEY (`trend_id`) REFERENCES `trends` (`trend_id`) ON DELETE CASCADE
) COMMENT='트렌드 AI 분석';

CREATE TABLE `trend_category_map` (
  `trend_category_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '트렌드 카테고리 매핑 ID 일련번호',
  `is_primary` BOOL NOT NULL DEFAULT 0 COMMENT '대표 카테고리 여부',
  `category_id` BIGINT NOT NULL COMMENT '카테고리 ID',
  `trend_id` BIGINT NOT NULL COMMENT '트렌드 ID',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '카테고리 연결 시각',
  CONSTRAINT `pk_trend_category_map` PRIMARY KEY (`trend_category_id`),
  CONSTRAINT `uq_trend_category_map_trend_id_category_id` UNIQUE (`trend_id`, `category_id`),
  CONSTRAINT `fk_trend_category_map_category_id_categories` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_trend_category_map_trend_id_trends` FOREIGN KEY (`trend_id`) REFERENCES `trends` (`trend_id`) ON DELETE CASCADE
) COMMENT='트렌드-카테고리 매핑 테이블';
CREATE INDEX `ix_trend_category_map_category_id_trend_id` ON `trend_category_map` (`category_id`, `trend_id`);

CREATE TABLE `trend_rank_snapshots` (
  `rank_snapshot_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '순위 기록 ID 일련번호',
  `platform` VARCHAR(30) NOT NULL COMMENT '순위 기준 플랫폼',
  `ranking` INTEGER NOT NULL COMMENT '수집 시점의 플랫폼 순위',
  `rank_delta` INTEGER NULL COMMENT '직전 순위 대비 순위 변동값',
  `score` NUMERIC(12, 4) NULL COMMENT '플랫폼에서 제공한 트렌드 점수',
  `snapshot_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '스냅샷 시각',
  `trend_id` BIGINT NOT NULL COMMENT '트렌드 정보 ID',
  CONSTRAINT `pk_trend_rank_snapshots` PRIMARY KEY (`rank_snapshot_id`),
  CONSTRAINT `uq_trend_rank_snapshots_trend_id_platform_snapshot_at` UNIQUE (`trend_id`, `platform`, `snapshot_at`),
  CONSTRAINT `fk_trend_rank_snapshots_trend_id_trends` FOREIGN KEY (`trend_id`) REFERENCES `trends` (`trend_id`) ON DELETE CASCADE
) COMMENT='트렌드 순위 스냅샷';
CREATE INDEX `ix_trend_rank_snapshots_platform_snapshot_at_ranking` ON `trend_rank_snapshots` (`platform`, `snapshot_at`, `ranking`);
CREATE INDEX `ix_trend_rank_snapshots_trend_id_snapshot_at` ON `trend_rank_snapshots` (`trend_id`, `snapshot_at`);

CREATE TABLE `trend_sources` (
  `source_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '출처 ID 일련번호',
  `source_key` CHAR(64) NOT NULL COMMENT '중복 비교용 출처 SHA-256 해시값',
  `source_url` TEXT NOT NULL COMMENT '원문 또는 수집 URL',
  `source_title` VARCHAR(255) NULL COMMENT '수집 자료 제목',
  `platform` VARCHAR(30) NOT NULL COMMENT '수집 플랫폼',
  `collected_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '수집 시각',
  `external_id` VARCHAR(255) NULL COMMENT '외부 플랫폼 사용자 또는 콘텐츠 식별값',
  `trend_id` BIGINT NOT NULL COMMENT '트렌드 정보 ID',
  CONSTRAINT `pk_trend_sources` PRIMARY KEY (`source_id`),
  CONSTRAINT `uq_trend_sources_trend_source_key` UNIQUE (`trend_id`, `source_key`),
  CONSTRAINT `fk_trend_sources_trend_id_trends` FOREIGN KEY (`trend_id`) REFERENCES `trends` (`trend_id`) ON DELETE CASCADE
) COMMENT='트렌드 출처 정보 저장';

CREATE TABLE `user_interest_categories` (
  `user_interest_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '사용자 관심사 ID 일련번호',
  `user_id` BIGINT NOT NULL COMMENT '사용자 ID',
  `category_id` BIGINT NOT NULL COMMENT '카테고리 ID',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '관심 카테고리 선택 시각',
  CONSTRAINT `pk_user_interest_categories` PRIMARY KEY (`user_interest_id`),
  CONSTRAINT `uq_user_interest_categories_user_id_category_id` UNIQUE (`user_id`, `category_id`),
  CONSTRAINT `fk_user_interest_categories_category_id_categories` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_user_interest_categories_user_id_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) COMMENT='사용자 관심사 카테고리';

CREATE TABLE `user_profiles` (
  `profile_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '프로필 ID 일련번호',
  `user_id` BIGINT NOT NULL COMMENT '사용자 ID',
  `nickname` VARCHAR(10) NOT NULL COMMENT '화면 표시용 닉네임',
  `profile_image_url` TEXT NULL COMMENT '프로필 이미지 경로',
  `updated_at` DATETIME NULL COMMENT '수정 시각',
  `nickname_key` VARCHAR(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  CONSTRAINT `pk_user_profiles` PRIMARY KEY (`profile_id`),
  CONSTRAINT `uq_user_profiles_user_id` UNIQUE (`user_id`),
  CONSTRAINT `uq_user_profiles_nickname_key` UNIQUE (`nickname_key`),
  CONSTRAINT `fk_user_profiles_user_id_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) COMMENT='사용자 프로필';

CREATE TABLE `user_trend_bookmarks` (
  `bookmark_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '북마크 ID 일련번호',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '북마크 생성 시각',
  `trend_id` BIGINT NOT NULL COMMENT '트렌드 정보 ID',
  `user_id` BIGINT NOT NULL COMMENT '사용자 ID',
  CONSTRAINT `pk_user_trend_bookmarks` PRIMARY KEY (`bookmark_id`),
  CONSTRAINT `uq_user_trend_bookmarks_user_id_trend_id` UNIQUE (`user_id`, `trend_id`),
  CONSTRAINT `fk_user_trend_bookmarks_trend_id_trends` FOREIGN KEY (`trend_id`) REFERENCES `trends` (`trend_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_user_trend_bookmarks_user_id_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) COMMENT='사용자 저장 트렌드';
CREATE INDEX `ix_user_trend_bookmarks_user_id_created_at` ON `user_trend_bookmarks` (`user_id`, `created_at`);

CREATE TABLE `trend_related_keywords` (
  `related_keyword_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '관련 키워드 ID 일련번호',
  `keyword` VARCHAR(100) NOT NULL COMMENT '키워드 이름',
  `normalized_keyword` VARCHAR(100) NOT NULL COMMENT '중복 비교용 정규화 키워드',
  `keyword_type` ENUM('RELATED', 'HASHTAG', 'RECOMMENDED') NOT NULL DEFAULT 'RELATED' COMMENT '관련 키워드 유형',
  `sort_order` INTEGER NOT NULL DEFAULT 0 COMMENT '표시 순서',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '관련 키워드 생성 시각',
  `analysis_id` BIGINT NOT NULL COMMENT 'AI 분석 ID',
  CONSTRAINT `pk_trend_related_keywords` PRIMARY KEY (`related_keyword_id`),
  CONSTRAINT `uq_trend_related_keywords_analysis_id_normalized_keyword` UNIQUE (`analysis_id`, `normalized_keyword`),
  CONSTRAINT `fk_trend_related_keywords_analysis_id_trend_ai_analyses` FOREIGN KEY (`analysis_id`) REFERENCES `trend_ai_analyses` (`analysis_id`) ON DELETE CASCADE
) COMMENT='AI 분석 관련 키워드';
CREATE INDEX `ix_trend_related_keywords_analysis_id_keyword_type_sort_order` ON `trend_related_keywords` (`analysis_id`, `keyword_type`, `sort_order`);

CREATE TABLE `auth_sessions` (
  `session_id` CHAR(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `user_id` BIGINT NOT NULL,
  `created_at` DATETIME NOT NULL,
  `expires_at` DATETIME NOT NULL,
  `revoked_at` DATETIME NULL,
  `current_generation` BIGINT NOT NULL,
  CONSTRAINT `pk_auth_sessions` PRIMARY KEY (`session_id`),
  CONSTRAINT `fk_auth_sessions_user_id_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE INDEX `ix_auth_sessions_user_id` ON `auth_sessions` (`user_id`);
CREATE INDEX `ix_auth_sessions_expires_at` ON `auth_sessions` (`expires_at`);

CREATE TABLE `auth_refresh_tokens` (
  `token_id` BIGINT NOT NULL AUTO_INCREMENT,
  `session_id` CHAR(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `token_hash` CHAR(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `generation` BIGINT NOT NULL,
  `issued_at` DATETIME NOT NULL,
  `used_at` DATETIME NULL,
  CONSTRAINT `pk_auth_refresh_tokens` PRIMARY KEY (`token_id`),
  CONSTRAINT `uq_auth_refresh_tokens_token_hash` UNIQUE (`token_hash`),
  CONSTRAINT `uq_auth_refresh_tokens_generation` UNIQUE (`session_id`, `generation`),
  CONSTRAINT `fk_auth_refresh_tokens_session_id_auth_sessions` FOREIGN KEY (`session_id`) REFERENCES `auth_sessions` (`session_id`) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `profile_image_cleanup_jobs` (
  `job_id` BIGINT NOT NULL AUTO_INCREMENT,
  `file_key` VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `created_at` DATETIME NOT NULL,
  `next_attempt_at` DATETIME NOT NULL,
  `attempt_count` BIGINT NOT NULL,
  `last_error_code` VARCHAR(64) NULL,
  CONSTRAINT `pk_profile_image_cleanup_jobs` PRIMARY KEY (`job_id`),
  CONSTRAINT `uq_profile_image_cleanup_jobs_file_key` UNIQUE (`file_key`)
) ENGINE=InnoDB;

CREATE TABLE `trend_related_articles` (
  `article_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '관련 기사 ID',
  `trend_id` BIGINT NOT NULL COMMENT '부모 트렌드 ID',
  `article_url` TEXT NOT NULL COMMENT '승인된 직접 HTTPS 기사 URL',
  `url_key` CHAR(64) NOT NULL COMMENT '정규 기사 URL SHA-256',
  `publisher` VARCHAR(255) NOT NULL COMMENT '발행 매체',
  `title` VARCHAR(255) NULL COMMENT '이용 근거가 있는 경우만 저장하는 제목',
  `published_at` DATETIME NOT NULL COMMENT '기사 발행 시각(UTC)',
  `collected_at` DATETIME NOT NULL COMMENT '기사 수집 시각(UTC)',
  `selection_order` SMALLINT NOT NULL COMMENT '기사 표시 순서(1 또는 2)',
  CONSTRAINT `pk_trend_related_articles` PRIMARY KEY (`article_id`),
  CONSTRAINT `uq_trend_related_articles_trend_url_key` UNIQUE (`trend_id`, `url_key`),
  CONSTRAINT `uq_trend_related_articles_trend_selection_order` UNIQUE (`trend_id`, `selection_order`),
  CONSTRAINT `fk_trend_related_articles_trend_id_trends` FOREIGN KEY (`trend_id`) REFERENCES `trends` (`trend_id`) ON DELETE CASCADE,
  CONSTRAINT `ck_trend_related_articles_selection_order` CHECK (selection_order IN (1, 2)),
  CONSTRAINT `ck_trend_related_articles_published_at` CHECK (published_at <= collected_at)
) ENGINE=InnoDB COMMENT='트렌드 참고 기사 링크';

