# Trend Leader — 06 API 명세서

> v1.0 | 2026-12-08 KST | 소스 기반 구현 계약
> 상세 소스 확인 기준 feature/dev `d5d3fb0b6d936740f7ee767e5ee49205698f931c`; 쓰기 직전 최신 dev `17594a40c535fec197746f87bb604ab183e491bb`까지 비교 검증.
> 두 revision의 [변경 비교](https://github.com/Trend-Leader-capstoneProject/feature/compare/d5d3fb0b6d936740f7ee767e5ee49205698f931c...17594a40c535fec197746f87bb604ab183e491bb)에서 R20 공급 코드·스크립트·테스트·설계/인수인계 26개 변경만 확인; API Router/Schema/Service/인증 계약 변경 없음. 최신 CI [47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396)는 completed/success 확인, 기존 [47744324297](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47744324297) success와 구분.
> 마지막 확인 운영 API 제품 Release #2 `0ee1cefae6b775a8181885296de5dca60d0f6b8e`는 최신 dev와 다르다.
> [05 구현 현황](05_API_구현_미구현_현황표_20261206.md) · [09 연동 결과](../04-frontend/09_API_연동_요청_응답_결과서_20261206.md) · [01 개발 환경](../01-development-environment/01_Development_Environment_Guide_20261208.md).

## 1. 범위

기본 prefix /api, root GET / 별도. 서비스22개(인증7, 계정9, 카테고리/관심사4, 트렌드2), 상태3개, 총25개 Method+Path. docs/redoc/openapi 자동 등록 제외. Access Bearer14개, Refresh 본문2개, 나머지9개 Bearer/Refresh 불필요. Router 기준이며 실제 Auth/Reader proxy의 모든 공개 경로와 동일하다고 보장하지 않는다.

개발 예 http://localhost:8000, 운영은 승인된 HTTPS 주소; 모바일 Base URL은 /api 포함. 초기 Notion 상세 명세는 변경하지 않음. 미구현 비교는 05번 참조. R20 Collector/Writer 및 공급 CLI는 사용자 HTTP API가 아니다. 실제 실행 중인 API에서 생성한 OpenAPI JSON은 미확보. 아래 예시는 계약 설명이며 실측 로그가 아니다.

## 2. 공통 응답과 인증

일반 JSON은 success:boolean, statusCode:int, message:string, data:API별 값. statusCode는 직렬화 alias. HTTP status와 함께 확인. null data 성공도 200. 사진 조회는 바이너리 예외. proxy/네트워크 장애가 항상 공통 JSON을 반환한다고 가정하지 않는다.

~~~json
{"success":true,"statusCode":200,"message":"처리했습니다.","data":null}
~~~

~~~json
{"success":false,"statusCode":401,"message":"로그인이 필요합니다.","data":{"reason":"ACCESS_TOKEN_REQUIRED"}}
~~~

Authorization: Bearer <ACCESS_TOKEN>. HTTPBearer(auto_error=False, BearerAuth), AuthContext/CurrentUser dependency로 JWT, ACTIVE 계정, 서버 세션 및 만료 검증. Access 최대15분(세션 기한 제한), 로그인별 세션30일, Refresh rotation은 기존 세션 기한 연장하지 않음. refresh/logout은 refresh_token 본문 사용.

| HTTP | 의미 및 data |
| --- | --- |
| 400 | 비즈니스 규칙 위반; reason/ID 배열/null |
| 401 | 인증 실패; UnauthorizedException의 WWW-Authenticate: Bearer, reason 또는 null |
| 403 | 공통 ForbiddenException 지원; 특정 Route에 임의 배정하지 않음 |
| 404 | 리소스 부재; reason/ID 배열/null |
| 405 | 허용되지 않은 Method |
| 409 | 중복/상태 충돌; field/reason, reason 또는 null |
| 413 | 사진 용량/픽셀 한도 |
| 415 | 이미지 미지원 |
| 422 | data.errors[] (field,message,type) |
| 500 | 예상하지 못한 서버 오류, 내부 상세 비노출 |
| 503 | readiness/이미지 busy/refresh 미적용 등 |

422 형식(실제 message/type은 원인별 상이):

~~~json
{"success":false,"statusCode":422,"message":"요청 데이터가 올바르지 않습니다.","data":{"errors":[{"field":"body.category_ids","message":"<validation message>","type":"<validation type>"}]}}
~~~

401 reason: ACCESS_TOKEN_REQUIRED, ACCESS_TOKEN_INVALID, ACCESS_TOKEN_EXPIRED, ACCOUNT_UNAVAILABLE, SESSION_REVOKED, SESSION_EXPIRED. refresh의 REFRESH_TOKEN_INVALID/REFRESH_TOKEN_REUSED. 일반 로그인 오류는 reason을 항상 제공하지 않는다. 503 REFRESH_NOT_APPLIED는 commit 시도 전 rollback 경계; commit 결과 미확정을 같은 안전한 재시도로 간주하지 않는다. 비밀번호/토큰 공개 금지.

근거: [CommonResponse](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/schemas/common_schema.py), [ErrorResponse](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/schemas/error_schema.py), [예외 handler](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/exception_handler.py), [예외 타입](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/core/exceptions.py), [Bearer dependency](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/dependencies/auth_dependency.py), [SessionService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/services/session_service.py).

## 3. 전체 인벤토리

요청 타입은 별도 표시 없는 경우 JSON body. 주요 업무/검증 오류만 기재; 공통500, 미등록 경로/Method, proxy 장애는 매 행 반복하지 않음. —는 별도 업무 오류 미기재. 응답 타입은 data 내부(바이너리 제외). ID는 문서 내부 식별자이며 10/13 시나리오 ID와 독립.

| ID | Method / Path | 인증 | 요청 | 성공 | data/형식 | 주요 오류 |
| --- | --- | --- | --- | ---: | --- | --- |
| A01 | `POST /api/auth/signup` | 공개 | SignupRequest | 201 | SignupData | 409,422 |
| A02 | `GET /api/auth/check-login-id` | 공개 | query login_id | 200 | CheckLoginIdData | 422 |
| A03 | `GET /api/auth/check-nickname` | 공개 | query nickname | 200 | NicknameAvailability | 422 |
| A04 | `POST /api/auth/login` | 공개 | LoginRequest | 200 | LoginData | 401,422 |
| A05 | `GET /api/auth/session` | Bearer | 없음 | 200 | SessionData | 401 |
| A06 | `POST /api/auth/refresh` | Refresh body | RefreshRequest | 200 | TokenPair | 401,422,503 |
| A07 | `POST /api/auth/logout` | Refresh body | RefreshRequest | 200 | null | 422 |
| U01 | `GET /api/users/me` | Bearer | 없음 | 200 | ProfileData | 401,404 |
| U02 | `GET /api/users/me/check-nickname` | Bearer | query nickname | 200 | NicknameAvailability | 401,422 |
| U03 | `PATCH /api/users/me/nickname` | Bearer | NicknameRequest | 200 | ProfileData | 401,404,409,422 |
| U04 | `PUT /api/users/me/profile-image` | Bearer | multipart image | 200 | ProfileData | 400,401,404,413,415,422,503 |
| U05 | `DELETE /api/users/me/profile-image` | Bearer | 없음 | 200 | ProfileData | 401,404 |
| U06 | `GET /api/users/{user_id}/profile-image/{image_id}` | Bearer | path user_id,image_id | 200 | image/jpeg 또는 image/png | 401,404,422 |
| U07 | `PUT /api/users/me/password` | Bearer | PasswordChangeRequest | 200 | null | 400,401,422 |
| U08 | `POST /api/users/me/withdrawal/verify-password` | Bearer | VerifyPasswordRequest | 200 | {verified:true} | 400,401,422 |
| U09 | `POST /api/users/me/withdrawal` | Bearer | VerifyPasswordRequest | 200 | null | 400,401,404,422 |
| I01 | `GET /api/categories` | 공개 | 없음 | 200 | CategoryListData | — |
| I02 | `POST /api/users/me/interests` | Bearer | InterestCreateRequest | 201 | InterestCreateData | 400,401,404,409,422 |
| I03 | `GET /api/users/me/interests` | Bearer | 없음 | 200 | InterestReadData | 401 |
| I04 | `PUT /api/users/me/interests` | Bearer | InterestUpdateRequest | 200 | InterestUpdateData | 400,401,404,409,422 |
| T01 | `GET /api/trends` | 공개 | query cursor,limit,category_id | 200 | TrendListData | 400,404,422 |
| T02 | `GET /api/trends/personalized` | Bearer | query cursor,limit | 200 | TrendListData | 400,401,409,422 |
| H01 | `GET /` | 공개 | 없음 | 200 | HealthData | — |
| H02 | `GET /api/health` | 공개 | 없음 | 200 | HealthData | — |
| H03 | `GET /api/health/ready` | 공개 | 없음 | 200 | HealthData | 503 |

## 4. 인증 상세

| 요청/위치 | 필드 | 타입 | 제약 |
| --- | --- | --- | --- |
| SignupRequest | nickname | string | 필수, NFC/trim, 한글 완성형·영문·숫자·밑줄 2~10자, 비교 key 소문자 |
| SignupRequest | login_id | string | 필수 4~50자, ^[a-z][a-z0-9_]*$ |
| SignupRequest | password | SecretStr | 필수 8~128자, 원문 정규화 없음 |
| SignupRequest | password_confirm | SecretStr | 필수, 정확히 일치 |
| SignupRequest | name | string | 필수 trim 후 1~50자 |
| SignupRequest | email | EmailStr/null | 선택 default null, 최대255자, trim/lower, 공백만이면 null |
| A02 query | login_id | string | 필수, 가입 제약 동일 |
| A03 query | nickname | string | 필수, 닉네임 제약 동일 |
| LoginRequest | login_id | string | 필수 1~50자, 가입 정규식 미적용 |
| LoginRequest | password | SecretStr | 필수, 가입 길이 validator 미적용 |
| RefreshRequest | refresh_token | SecretStr | 필수, refresh 서비스 URL-safe43자 확인, logout 해시 조회 |

SecretStr은 JSON 문자열. 예시(실제 계정/자격증명 아님):

~~~json
{"nickname":"DemoUser","login_id":"demo_user","password":"<test-password>","password_confirm":"<test-password>","name":"테스트 사용자","email":null}
~~~

| 응답 data 타입 | 필드/타입 |
| --- | --- |
| LoginUserData | user_id:int, login_id:string, name:string, status:UserStatus |
| SessionData | user:LoginUserData, has_selected_interests:boolean, next_step:MAIN/INTEREST_SELECTION |
| TokenPair | access_token:string, refresh_token:string, token_type:Bearer, access_expires_at:datetime, refresh_expires_at:datetime |
| LoginData / SignupData | TokenPair 5필드 + SessionData 3필드, 평탄한 object |
| CheckLoginIdData | login_id:string, is_available:boolean, reason:DUPLICATED_LOGIN_ID/null |
| NicknameAvailability | nickname:string, is_available:boolean, reason:DUPLICATED_NICKNAME/null |
| SignupConflictData | field:nickname/login_id/email, reason:DUPLICATED_NICKNAME/DUPLICATED_LOGIN_ID/DUPLICATED_EMAIL |

UserStatus enum ACTIVE/WITHDRAWN/SUSPENDED; 정상 인증 계정 ACTIVE.

- A01 가입 User·Profile·세션 생성, 201, has_selected_interests=false 및 next_step=INTEREST_SELECTION. 409 SignupConflictData, 422 입력 위반. 사전 확인이 최종 unique 보장 대체하지 않음.
- A02/A03 중복도 200 is_available=false, 해당 reason; 422 query 위반.
- A04 로그인별 세션 발급 200, 부적격 계정/자격증명401, 형식422. 일반 실패 메시지.
- A05 SessionData 반환, 토큰 재발급 없음; 401.
- A06 새 TokenPair만 반환, 401 무효/재사용/종료/만료, 422, 503 REFRESH_NOT_APPLIED. 재사용 감지 시 해당 세션 폐기, 다른 로그인 유지.
- A07 200 null, Refresh 기록의 세션 종료. 대상 없는 토큰/종료된 세션도 idempotent 성공. body 누락/타입422.

근거: [Auth Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/routes/auth_router.py), [가입 닉네임 Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/routes/account_router.py), [Auth Schema](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/schemas/auth_schema.py), [AuthService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/services/auth_service.py), [Nickname 정책](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/core/nickname.py), [SessionService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/services/session_service.py).

## 5. 계정 관리 상세

| 요청/위치 | 필드 | 타입 | 제약 |
| --- | --- | --- | --- |
| U02 query / NicknameRequest | nickname | string | 필수, 공통 정책 |
| U04 multipart | image | binary file | 필수 정확히 파일1개, 다른 form 필드 불허 |
| U06 path | user_id | int | 필수, 별도 양수 제약 미선언 |
| U06 path | image_id | string | 필수, 현재 참조 key 일치 |
| VerifyPasswordRequest(U08/U09) | current_password | SecretStr | 필수, 현재 비밀번호 일치 |
| PasswordChangeRequest(U07) | current_password | SecretStr | 필수 |
| PasswordChangeRequest | new_password | SecretStr | 필수 8~128자, 기존과 달라야 함 |
| PasswordChangeRequest | new_password_confirm | SecretStr | 필수, 새 비밀번호 일치 |

ProfileData = user_id:int, nickname:string, profile_image_url:string/null(보호 상대 경로, null 기본 사진). U01은 name/email 등 전체 사용자 정보가 아니다. U02 NicknameAvailability, U08 {"verified":true}, U07/U09 null. 닉네임 요청 예 {"nickname":"DemoUser"}.

- U01/U03/U04/U05/U09 프로필 부재404 가능. 보호 API401. U02 본인 닉네임 사용 가능, U03 unique 충돌409 DUPLICATED_NICKNAME.
- U04 파일 최대5,000,000 bytes, multipart 전체6,000,000 bytes, 픽셀20,000,000. 실제 JPEG/PNG 단일 프레임, EXIF 방향 보정, 최대1024×1024 축소 및 메타데이터 제거 재인코딩. 잘못된 form422 data.errors(field=body.image), 손상400 PROFILE_IMAGE_INVALID, 413 PROFILE_IMAGE_TOO_LARGE/PROFILE_IMAGE_PIXEL_LIMIT_EXCEEDED, 415 PROFILE_IMAGE_UNSUPPORTED, 503 PROFILE_IMAGE_PROCESSING_BUSY.
- U06 인증 필요하나 본인 사진으로만 제한하는 계약 아님. 요청 프로필의 현재 key 일치, 부재/이전 key/읽기 실패404 PROFILE_IMAGE_NOT_FOUND. 성공 Content-Type image/jpeg 또는 image/png, Cache-Control: private, no-store, JSON wrapper 없음.
- U05 사진 참조 제거 및 기본 복구, 파일 정리는 durable job으로 후속 가능; 성공과 물리 삭제 완료 구분.
- U07/U08/U09 현재 비밀번호 오류400 CURRENT_PASSWORD_MISMATCH. U07 동일 비밀번호400 PASSWORD_UNCHANGED, 길이/확인422, 현재 세션 유지·다른 세션 폐기.
- U08 사전 확인은 삭제 승인 토큰을 발행하거나 잠금을 유지하지 않음. U09 잠금 후 재검증·User 물리 삭제(DB cascade), 사진 정리 job. 탈퇴 시험은 별도 승인된 폐기 가능 계정만.

근거: [Account Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/routes/account_router.py), [Account Schema](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/schemas/account_schema.py), [AccountService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/services/account_service.py), [SessionService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/services/session_service.py), [ImageService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/services/image_service.py), [body limit](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/middleware/image_body_limit.py).

## 6. 카테고리 및 관심사 상세

| 타입 | 필드/타입 |
| --- | --- |
| CategoryListData | categories:CategoryItem[] |
| CategoryItem | category_id:int, category_code:CategoryCode/null, category_name:string, parent_id:int/null, sort_order:int, children:CategoryItem[] (default []) |
| CategoryCode | FASHION, FOOD, IT_DIGITAL, ENTERTAINMENT, BEAUTY, GAME |
| InterestCreateRequest / InterestUpdateRequest | category_ids:StrictInt[], 필수 최소1, 중복 불허, 활성 대분류만 |
| InterestCreateData / InterestReadData / InterestUpdateData | selected_category_ids:int[], selected_count:int |

I01 활성 대분류/세부 계층·노출 순서. 세부 code=null 가능. 배열 max_length 미선언, 실제 활성 대분류 집합으로 제한.

~~~json
{"category_ids":[1,2]}
~~~

ID 예시, 실제 활성 ID는 GET /api/categories로 확인.

~~~json
{"success":true,"statusCode":201,"message":"관심사를 저장했습니다.","data":{"selected_category_ids":[1,2],"selected_count":2}}
~~~

- I02 이미 저장409(고정 reason 없음), I03 미저장200 빈 배열/0, I04 최초 저장 전 수정409 INTERESTS_NOT_INITIALIZED.
- I02/I04 404 data.category_ids(없는 ID), 400 data.inactive_category_ids/child_category_ids, 422 빈 목록/중복/타입. I04 전체 집합 교체, 동일 집합 no-op, 반환 ID 정렬; I02 입력 순서 반환. 순서는 선호 순위 아님.
- I04 내부 MariaDB ER_CHECKREAD(1020) 최대3회 시도, 실패를 성공으로 변환하지 않음.

근거: [Category Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/routes/category_router.py), [Interest Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/routes/interest_router.py), [Category Schema](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/schemas/category_schema.py), [Interest Schema](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/schemas/interest_schema.py), [InterestService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/services/interest_service.py), [Enum](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/models/db_enums.py).

## 7. 트렌드 상세

| API | Query | 타입/default | 제약 |
| --- | --- | --- | --- |
| T01/T02 | cursor | string/null, default null | 서버 반환 opaque cursor, 최초 생략 |
| T01/T02 | limit | int, default20 | 1~50 |
| T01만 | category_id | int/null, default null | >=1, 활성 대분류 또는 세부 ID |

T02 별도 category_id 미선언, 인증 사용자 관심사 하위 활성 범위. ACTIVE, 노출 정책, last_collected_at DESC, trend_id DESC. 표시 순번은 인기 순위 아님. T01 cursor category scope, T02 개인화 context 일치. 관심사/필터 변경 시 첫 페이지 요청.

| 타입 | data 필드/타입 |
| --- | --- |
| TrendListData | items:TrendListItem[], next_cursor:string/null, has_next:boolean |
| TrendListItem | trend_id:int, title:string, summary:string/null, thumbnail_url:string/null, last_collected_at:datetime, categories:TrendCategoryItem[], latest_source:TrendLatestSource/null, related_articles:TrendRelatedArticleItem[] (default [], 최대2) |
| TrendCategoryItem | category_id:int, category_name:string, parent:TrendCategoryParent |
| TrendCategoryParent | category_id:int, category_code:CategoryCode/null, category_name:string |
| TrendLatestSource | source_id:int, platform:TrendSourcePlatform, source_title:string/null, source_url:string |
| TrendRelatedArticleItem | publisher:string, title:string/null, url:string, published_at:datetime |
| TrendSourcePlatform | GOOGLE, YOUTUBE, SNS, ETC |

최신 출처 collected_at DESC, source_id DESC. 관련 기사는 선택적 읽을거리이지 검증 사건 증거 아님. 미적격/미확보 이미지·기사 null/[] 가능. 수집 시각과 인기 지표 구분.

~~~json
{"success":true,"statusCode":200,"message":"맞춤 트렌드를 조회했습니다.","data":{"items":[],"next_cursor":null,"has_next":false}}
~~~

유효 관심사 범위의 정상 빈 목록 예. T01 400 INVALID_CURSOR/CATEGORY_NOT_AVAILABLE, 404 CATEGORY_NOT_FOUND, 422 query 오류. T02 401, 400 INVALID_CURSOR, 409 INTERESTS_NOT_INITIALIZED/INTERESTS_NOT_AVAILABLE, 422. 다음 페이지 없으면 has_next=false/next_cursor=null. HTTP 조회와 실제 공급 성공 별도.

근거: [Trend Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/routes/trend_router.py), [Trend Schema](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/schemas/trend_schema.py), [TrendService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/services/trend_service.py), [PersonalizedTrendService](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/services/personalized_trend_service.py), [TrendRepository](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/repositories/trend_repository.py).

## 8. 상태 확인 상세

| API | 성공 data (string 필드) | 의미 |
| --- | --- | --- |
| H01 | service, environment, status=running | 기본 실행 |
| H02 | service, environment, status=healthy, checkedAt | Liveness, DB 독립 |
| H03 | service, environment, status=ready, database=available, checkedAt | SELECT 1 |

H03 SQLAlchemyError 시503 success=false, status=not_ready, database=unavailable; SELECT 결과1 아니면 database=unexpected_response. 내부 DB 상세 비노출. H01/H02 200만으로 DB/전체 기능 정상 판정 금지. 근거: [Health Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/routes/health.py).

## 9. Swagger/OpenAPI 정합성

[main.py](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/main.py)의 /docs, /redoc, /openapi.json, version 0.1.0 및 [통합 Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/api/router.py), [prefix 설정](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/app/core/config.py) 확인.

| 항목 | 소스의 OpenAPI 명시 수준 |
| --- | --- |
| Auth/Account/최초 관심사 | 성공 response_model 중심, 업무 오류 responses 미선언 |
| 관심사 GET/PUT | GET 401/500; PUT 400/401/404/409/422/500 |
| 트렌드 | 전체400/404/422/500, 맞춤400/401/409/422/500 |
| Readiness | 503 ErrorResponse 명시 |
| 사진 업로드 | openapi_extra multipart image binary required; custom form/size/type 오류 별도 |
| 사진 다운로드 | 일반 Response 반환, 상세 MIME/cache header 선언 없음 |
| custom validator | 비밀번호 확인, 닉네임 정규화, 관심사 중복 등의 전체 조건 표시 불충분 가능 |

공통 handler의 실제 422 wrapper와 FastAPI 자동 생성 오류 모델이 항상 일치하지 않는다. 실제 export 결과 확인 전 구체적 생성 스키마 단정 금지. Markdown은 업무 오류/validation 보충 문서이다.

승인된 로컬 API 기동 및 실제 실행 revision/port 확인 후 읽기 전용 PowerShell export:

~~~powershell
git rev-parse HEAD
if (Test-Path .\openapi_20261208.json) { throw '기존 파일 존재: 새 이름 사용' }
Invoke-WebRequest -Uri 'http://localhost:8000/openapi.json' -OutFile .\openapi_20261208.json
$spec = Get-Content .\openapi_20261208.json -Raw | ConvertFrom-Json
$methods = @('get','post','put','patch','delete','head','options','trace')
$routes = @(
    foreach ($p in $spec.paths.PSObject.Properties) {
        foreach ($m in $p.Value.PSObject.Properties) {
            if ($m.Name -in $methods) { "$($m.Name.ToUpperInvariant()) $($p.Name)" }
        }
    }
)
$routes | Sort-Object
$routes.Count
~~~

기대 비교 기준 25개 Method+Path(기본 prefix). 실제 runtime paths/security/requestBody/responses/schema와 사진 MIME/422/업무 오류 누락 확인. Swagger UI /docs, ReDoc /redoc. Postman import 가능하나 요청 일괄 실행 금지. 공개 전 환경 주소/개인정보/Secret 확인. 이번 작업은 export 미실행, 실제 Swagger JSON/캡처/Postman 파일 미확보.

## 10. 검증 및 한계

6개 Router의 prefix/decorator 및 25개 인벤토리를 대조, 05번 서비스22개와 대응. Schema/validator 및 주요 업무 오류 소스 확인. 최신 dev 변경 비교로 사용자 API 계약 불변 확인. 기존 12/7 CI success는 이전 SHA의 실행 증거이며 최신 dev 17594a4의 [CI #47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) completed/success를 원본 Job 로그로 재확인했다. 기존 시험: [Auth Router](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_auth_router.py), [계정 통합](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_account_integration.py), [관심사 Router/OpenAPI](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_interest_router.py), [전체 목록](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_trend_router_integration.py), [맞춤 목록](https://github.com/Trend-Leader-capstoneProject/feature/blob/d5d3fb0b6d936740f7ee767e5ee49205698f931c/backend/tests/api/test_personalized_trend_router_integration.py). 11~13번과 같은 기존 증거로 중복 집계하지 않는다.

소스 기반 명세 작성 완료. runtime Swagger export/비교 및 최종 PDF, Notion 갱신, 실제 운영 proxy의 역할별 노출 확인은 미수행. API 전수 호출·테스트 재실행·API 계약/코드 변경·배포/공급·DB 쓰기·PR 병합 없음.
