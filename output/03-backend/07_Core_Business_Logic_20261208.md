# Trend Leader — 07 핵심 비즈니스 로직 설명서

> v1.0 검토용 | 2026-12-08 KST | feature/dev `17594a40c535fec197746f87bb604ab183e491bb`
> 실제 고정 revision 코드 발췌이며 독립 실행 예제가 아니다. 생략된 검증/예외 처리/의존성은 원본 참조.
> [06 API 명세](06_API_Specification_20261208.md) · [04 DB DDL](../02-database/04_DB_Schema_Description_20261208.md) · [02 아키텍처](../01-development-environment/architecture/02_Architecture_Description.md)

## 1. 목적 및 책임 분리

Backend Router → Service → Repository → MariaDB, Frontend Screen → Hook → API Function → API Client. 공급은 사용자 HTTP API와 별도의 Collector/Writer 및 보호 Runtime으로 실행한다. 인증, 데이터 무결성, 조회 일관성, 외부 관측의 게시 적격성을 서로 다른 책임으로 관리한다.

| ID | 로직 | 해결할 문제 |
| --- | --- | --- |
| BL01 | 인증·세션 | 토큰 재사용, 세션 만료, 동시 갱신 |
| BL02 | 관심사 전체 교체 | 부분 저장, 중복, 동시성 |
| BL03 | 개인화 조회 | 사용자 범위, cursor 재사용, 중복 |
| BL04 | 노출 정책 | HIDDEN 및 출처별 만료 |
| BL05 | 후보 분류·선정 | 모호한 검색어, 중복, 과잉 게시 |
| BL06 | 독립 검증 | Collector 결과를 그대로 신뢰하는 문제 |
| BL07 | Writer transaction/Journal | 부분 저장, commit 미확정 |
| BL08 | 실행 예산·승인 | 무단 호출, 재실행, 비용 및 시간 |

설명용 8개 분류이며 신규 기능 계약/테스트 케이스 수가 아니다. 근거: [저장소 지침](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/AGENTS.md), [인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/docs/prompt/Trend_Leader_Current_Work.md).

## 2. BL01 인증 및 Refresh Rotation

JWT만 검증하는 대신 ACTIVE 계정 및 서버 세션을 확인한다. Refresh hash/generation을 저장하고 user→session→token lock 순서로 재검증. 재사용이면 세션 폐기를 commit한 뒤 거부한다. 정상 rotation은 기존 토큰 사용 처리·세대 증가·새 pair 발급을 하나의 commit으로 묶는다.

[원문 L160–L190](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/services/session_service.py#L160-L190)

~~~python
            user = self.repository.lock_user(user_id)
            if user is None or user.status != UserStatus.ACTIVE:
                raise reject("ACCOUNT_UNAVAILABLE")
            session = self.repository.lock_session(session_id)
            self._check_session(session, user.user_id)
            record = self.repository.lock_refresh(token_hash)
            if record is None:
                raise reject("REFRESH_TOKEN_INVALID")
            now = utc_now()
            if (
                record.used_at is not None
                or record.generation != session.current_generation
            ):
                session.revoked_at = now
                commit_started = True
                self.db.commit()  # 의존성의 예외 rollback 전에 종료를 확정한다.
                raise reject("REFRESH_TOKEN_REUSED")
            record.used_at = now
            session.current_generation += 1
            pair = self._issue_pair(session, now)
            commit_started = True
            self.db.commit()
            return pair
        except SQLAlchemyError as exc:
            if not commit_started:
                # commit을 시도하지 않았고 rollback이 확인된 경우에만 재사용 가능.
                self.db.rollback()
                error = ApplicationException(data={"reason": "REFRESH_NOT_APPLIED"})
                error.status_code = 503
                raise error from exc
            raise
~~~

commit 전 rollback이 확인된 오류만 503 REFRESH_NOT_APPLIED로 구분하며 commit 결과 미확정은 안전한 retry가 아니다. Stateless JWT보다 DB 조회/lock 비용이 추가되지만 로그인별 종료·재사용 대응이 가능하다. 비밀번호 변경은 현재 세션 유지 및 다른 세션 폐기. Frontend의 refresh 공유 및 늦은 401 방어와 연결한다. 검증: [계정 통합 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/api/test_account_integration.py), [Client 정책 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/frontend/__test__/auth/apiClientAuthPolicy.test.ts).

## 3. BL02 관심사 전체 교체

활성 대분류 검증 및 최초 저장/수정 상태 구분. 기존 관계를 lock하고 집합 차이만 삭제/추가한다. 동일 집합은 no-op commit. 전체 삭제 후 재삽입보다 불필요한 DML을 줄이고 유지되는 관계를 보존한다. DB UNIQUE/FK가 보조 무결성 경계를 제공한다.

[원문 L190–L221](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/services/interest_service.py#L190-L221)

~~~python
        remove_category_ids = (
            current_category_ids
            - requested_category_ids
        )
        add_category_ids = (
            requested_category_ids
            - current_category_ids
        )

        remove_interests = [
            current_by_category_id[category_id]
            for category_id in remove_category_ids
        ]

        add_interests = self._build_user_interests(
            user_id=user_id,
            category_ids=list(
                add_category_ids,
            ),
        )

        if remove_interests:
            self.interest_repository.delete(
                remove_interests,
            )

        if add_interests:
            self.interest_repository.save(
                add_interests,
            )

        self.db.commit()
~~~

MariaDB ER_CHECKREAD(1020)만 제한된 재시도 대상으로 두며 전체 transaction rollback 후 재시도한다. 다른 DB 오류는 전파한다.

[원문 L106–L129](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/services/interest_service.py#L106-L129)

~~~python
        for attempt in range(
            self.MAX_UPDATE_ATTEMPTS,
        ):
            try:
                return self._update_interests_once(
                    user_id=user_id,
                    category_ids=category_ids,
                )

            except DBAPIError as exc:
                self.db.rollback()

                if (
                    not self._is_er_checkread(
                        exc,
                    )
                    or attempt
                    == self.MAX_UPDATE_ATTEMPTS - 1
                ):
                    raise

            except SQLAlchemyError:
                self.db.rollback()
                raise
~~~

검증: [단위 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/services/test_interest_service.py), [실제 DB 통합 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/services/test_interest_service_integration.py).

## 4. BL03 개인화 조회 및 Cursor

선택한 활성 대분류의 활성 세부분류 범위로 조회한다. 미저장/사용 불가능은 409, 유효 범위에서 매칭 없음은 200 빈 목록. context fingerprint는 사용자 ID와 유효 세부분류 집합에 결합되어 다른 사용자/변경된 범위의 cursor를 거부한다.

[원문 L116–L151](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/services/personalized_trend_service.py#L116-L151)

~~~python
        context_fingerprint = (
            build_personalized_context_fingerprint(
                user_id=user_id,
                effective_child_category_ids=(
                    effective_child_category_ids
                ),
            )
        )

        decoded_cursor: PersonalizedTrendCursor | None = None

        if cursor is not None:
            try:
                decoded_cursor = (
                    decode_personalized_trend_cursor(
                        cursor,
                    )
                )
            except PersonalizedTrendCursorError as exc:
                raise BadRequestException(
                    message="페이지 정보가 올바르지 않습니다.",
                    data={
                        "reason": "INVALID_CURSOR",
                    },
                ) from exc

            if (
                decoded_cursor.context_fingerprint
                != context_fingerprint
            ):
                raise BadRequestException(
                    message="페이지 정보가 올바르지 않습니다.",
                    data={
                        "reason": "INVALID_CURSOR",
                    },
                )
~~~

[원문 L153–L173](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/services/personalized_trend_service.py#L153-L173)

~~~python
        page_rows = self.trend_repository.find_page(
            limit=limit + 1,
            category_ids=effective_child_category_ids,
            cursor_last_collected_at=(
                decoded_cursor.last_collected_at
                if decoded_cursor is not None
                else None
            ),
            cursor_trend_id=(
                decoded_cursor.trend_id
                if decoded_cursor is not None
                else None
            ),
        )

        if not page_rows:
            return TrendListData(
                items=[],
                next_cursor=None,
                has_next=False,
            )
~~~

Repository의 EXISTS 카테고리 매칭은 다중 관계에 의한 행 중복을 방지한다. limit+1로 has_next, 마지막 반환 항목의 last_collected_at/trend_id로 다음 경계를 계산한다. 복합 DESC 정렬은 인기 순위가 아니다. Offset보다 변경되는 목록의 위치 밀림 위험을 줄일 수 있지만 고정 snapshot을 보장하지 않는다. 검증: [개인화 DB 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/api/test_personalized_trend_router_integration.py), [전체 목록 DB 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/api/test_trend_router_integration.py).

## 5. BL04 노출 및 출처 수명

ACTIVE만 조회하며 만료된 출처가 존재하는 trend는 보수적으로 제외한다. IGDB 30일, Interest 24시간, Explore 48시간의 출처 namespace별 정책이며 모든 ETC에 일괄 TTL을 부여하지 않는다. Explore 미래 시각도 차단. 읽기 시점 비노출과 HIDDEN DML/물리 삭제는 별개이다.

[원문 L66–L86](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/repositories/trend_repository.py#L66-L86)

~~~python
    def _expired_source(self, now: datetime | None = None):
        if now is None:
            now = self._visibility_now()
        return or_(
            self._expired_igdb_source(now - timedelta(days=MAX_POLICY_DAYS)),
            and_(
                TrendSource.platform == TrendSourcePlatform.ETC,
                TrendSource.external_id.is_not(None),
                TrendSource.external_id.startswith("searchapi-interest:"),
                TrendSource.collected_at <= now - timedelta(hours=24),
            ),
            and_(
                TrendSource.platform == TrendSourcePlatform.ETC,
                TrendSource.external_id.is_not(None),
                TrendSource.external_id.startswith(EXPLORE_PREFIX),
                or_(
                    TrendSource.collected_at <= now - EXPLORE_WINDOW,
                    TrendSource.collected_at > now,
                ),
            ),
        )
~~~

[원문 L98–L109](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/repositories/trend_repository.py#L98-L109)

~~~python
        expired_source = exists(
            select(1).select_from(TrendSource).where(
                TrendSource.trend_id == Trend.trend_id,
                self._expired_source(),
            )
        )
        statement = select(
            Trend,
        ).where(
            Trend.status == TrendStatus.ACTIVE,
            ~expired_source,
        )
~~~

최신 출처, 카테고리 및 관련 기사(최대2개)를 일괄 조회/조립한다. 미적격 자료는 null/빈 배열. TTL 연장으로 공급 부족을 은폐하지 않는다. 검증: [카드 통합](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/api/test_searchapi_trend_card_integration.py), [기사 통합](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/api/test_related_articles_api_integration.py).

## 6. BL05 R20-R1 후보 분류·선정

Contextual V2는 직접 유형 문맥/카탈로그 및 입력·안전·관계 조건을 검증하는 결정적 분류이다. R1의 K1은 명시 linked policy/category 충돌을 veto하고 K2는 추가 모호 충돌 비교용. keywords 단독으로 부적격 후보를 승격하지 않는다.

[원문 L112–L135](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/trend_collection/searchapi_interest_candidate_v2.py#L112-L135)

~~~python
    ref = policy_ref(topics, keyword_trial=keyword_trial)
    decision = direct.classify_v2(lead, topics)
    keywords = context.analyze_keywords(lead, record, topics)
    title = normalize_title(lead.query) if isinstance(lead.query, str) else None
    key = _digest(["KR", title.normalized_title]) if title else None
    reason = "REVIEW"
    if keywords.status == "UNBOUND" or not _category_bound(lead, record):
        reason = "UNBOUND"
    elif (
        lead.started_at_utc.utcoffset() is None
        or not timedelta(0) <= now - lead.started_at_utc <= WINDOW
    ):
        reason = "STALE_OR_FUTURE"
    elif not decision.eligible or title is None:
        reason = "DIRECT_NOT_ELIGIBLE"
    elif (keywords.reason in {"LINKED_POLICY_CONTEXT", "LINKED_CATEGORY_CONFLICT"}
          or (keyword_trial and keywords.status in {"CONFLICT", "POLICY_CONFLICT"})):
        reason = "KEYWORD_CONFLICT"
    if reason != "REVIEW":
        return CandidateAssessment(ref, key, decision, keywords, reason)
    started = lead.started_at_utc.astimezone(timezone.utc).isoformat()
    specificity = _specificity(lead.query, decision)
    # K1 vetoes explicit linked policy/category conflicts; K2 additionally
    # compares ambiguous linked context. Neither can promote an ineligible row.
~~~

전체 원본 row의 정규화 query 그룹을 검사하고 malformed/비활성 sibling도 중복 차단에 반영한다. KR+정규화 제목 digest는 개체 사실 증명이나 서명이 아니다. 정책/관측 지문을 구분한다. Root당1/전체5, 구체성 tier 우선, 동순위 공급원 순서. 순수 선택 함수:

[원문 L149–L163](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/trend_collection/searchapi_interest_candidate_v2.py#L149-L163)

~~~python
def select_candidates(
    assessments: list[CandidateAssessment],
) -> tuple[ReviewCandidate, ...]:
    """Stable provider order within tier; at most one review per root."""
    if len({item.policy_ref for item in assessments}) > 1:
        raise ValueError("MIXED_POLICY")
    counts = Counter(item.case_key for item in assessments if item.case_key)
    candidates = [item.candidate for item in assessments
                  if item.candidate is not None and counts[item.case_key] == 1]
    selected = []
    for root in ROOT_ORDER:
        options = [item for item in candidates if item.parent_code == root]
        if options:
            selected.append(min(options, key=lambda item: item.specificity))
    return tuple(selected)
~~~

실제 batch에서 처리 완료 case_key를 제외한다. 검색량 상위 무조건 게시보다 공급량이 적을 수 있지만 적격 기준을 유지한다. 근거: [직접 분류](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/trend_collection/searchapi_interest_contextual_v2.py), [전체 응답 검토](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/trend_collection/searchapi_interest_review_v2.py), [후보 시험](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_interest_candidate_v2.py).

## 7. BL06 Collector / Writer 독립 검증

~~~mermaid
flowchart LR
  S["외부 관측"] --> C["Collector: 정규화·선정"]
  C --> P["제한 Preview"]
  P --> V["Writer: Preview 검증"]
  S --> W["Writer 독립 재조회"]
  V --> I["정확한 후보 교집합"]
  W --> I
  I --> G{"게시 승인 및 현재성"}
  G -->|충족| T["단건 Transaction / Journal"]
  G -->|불충족 또는 probe| H["비게시 / HOLD"]
~~~

Writer는 원본 Preview 10분 유효기간·정책/관측 지문·구조를 확인하고 별도 role-local client로 재조회한다. case_key뿐 아니라 전체 후보 일치 필요. 대체 후보 임의 추가 금지.

[원문 L196–L218](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/trend_collection/searchapi_interest_batch_v2.py#L196-L218)

~~~python
    before = _now(clock)
    observed, claims = _parse_preview(preview, topics, keyword_trial, before)
    payload = client.trending_now()
    now = _now(clock)
    if now < before:
        raise BatchBlocked("CLOCK_REVERSED")
    _preview_age(now, observed)
    comparison = _compare(payload, topics, now)
    current = {item.case_key: item for item in
               _chosen(comparison, keyword_trial).candidates}
    outcomes = []
    verified = []
    for claim in claims:
        match = current.get(claim.case_key)
        if match == claim:
            verified.append(match)
            outcomes.append((claim.case_key, "VERIFIED_REVIEW"))
        else:
            outcomes.append((claim.case_key, "NOT_CONFIRMED"))
    return VerifiedBatch(
        comparison, observed.isoformat(), now.isoformat(),
        tuple(outcomes), tuple(verified),
    )
~~~

동일 공급원의 독립 재조회는 관측 일치 증거이며 복수 독립 출처의 사실 검증과 다르다. Probe 저장 callback 없음, supply는 승인된 K1만 허용.

[원문 L146–L156](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/trend_collection/r20_supply_cycle.py#L146-L156)

~~~python
    # Publishing is restricted to the approved direct policy (K1). A K2
    # comparison is diagnostic, even if its result happens to match K1.
    if mode == "supply":
        direct = {item.case_key: item
                  for item in verified.comparison.direct.candidates}
        if any(direct.get(key) != item for key, item in matches.items()):
            raise CycleBlocked("TRIAL_PUBLICATION_BLOCKED")
    results = []
    for key, status in verified.outcomes:
        if status == "NOT_CONFIRMED" or mode == "probe":
            results.append((key, status))
~~~

검증: [독립 비교](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_interest_batch_v2.py), [Writer 연결](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_r20_writer_binding.py).

## 8. BL07 Writer 단건 Transaction 및 Journal

보호 Profile/Snapshot/DB session, category lock 및 중복 검사 후 Journal claim. 신규 trend/source/category map을 하나의 transaction으로 INSERT. 관련 기사 INSERT는 허용된 기존 snapshot 유형에 한하며 R20 subtype에 임의 추가하지 않는다. commit 직전 freshness 재검사.

[원문 L804–L827](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/scripts/run_auto_supply.py#L804-L827)

~~~python
            stage = "DUPLICATE_CHECK"
            if inspect_snapshot(conn, snapshot) == "SKIP_EXISTING_RELEASE":
                stage = "DUPLICATE_ROLLBACK"
                conn.rollback()
                stage = "CONNECTION_CLOSE"
                return "SKIP_EXISTING_RELEASE"
            stage = "JOURNAL_CLAIM"
            journal.claim(batch_id, digest, attempt)
            claimed = True
            try:
                stage = "SESSION_RECHECK"
                _verify_session(conn, profile)
                if conn.exec_driver_sql("SELECT @@in_transaction").scalar_one() != 1:
                    raise SupplyBlocked("TRANSACTION_NOT_ACTIVE")
                stage = "SNAPSHOT_RECHECK"
                _assert_current(profile, snapshot)
                stage = "PARENT_INSERT"
                trend_id = insert_trend_item(
                    conn, snapshot, category_id=category_id,
                    collected_at=utc(snapshot.observed_at_utc).replace(tzinfo=None),
                    summary=snapshot.summary, is_primary=True,
                    status="ACTIVE", platform=snapshot.platform,
                    thumbnail_url=snapshot.thumbnail_url,
                )
~~~

[원문 L833–L857](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/scripts/run_auto_supply.py#L833-L857)

~~~python
                stage = "PRECOMMIT_CHECK"
                _assert_current(profile, snapshot)
            except Exception as exc:
                _record_writer_failure(diagnostic, stage, exc,
                                       r20=type(profile) is R20Profile)
                stage = "ROLLBACK"
                conn.rollback()
                state = "ROLLED_BACK"
            else:
                stage = "COMMIT"
                conn.commit()
                state, result = "COMMITTED", "COMMITTED"
            stage = "CONNECTION_CLOSE"
    except Exception as exc:
        # Any error after claiming, including lost commit response, stops replay.
        _record_writer_failure(diagnostic, stage, exc,
                               r20=type(profile) is R20Profile)
        state, result = "COMMIT_UNKNOWN", "HOLD"
    finally:
        engine.dispose()
    if claimed:
        journal.finish(batch_id, digest, attempt, state)
        if type(profile) is R20Profile and diagnostic is not None:
            diagnostic["journal_state"] = state
    return result
~~~

DB와 Journal은 하나의 분산 atomic transaction이 아니다. commit 응답 유실/Journal finalization 실패 시 자동 replay 금지. 확인된 이전 단건 성공을 보존하고 첫 HOLD에서 후속 실행 중단. 전체 batch all-or-nothing이 아닌 단건 transaction+보수적 중단 방식. 실제 MariaDB smoke 및 기존 시험 근거: [12 통합](../06-testing/12_Integration_Test_Report.md), [15 최신 CI](../08-ci-cd/15_CI_CD_Pipeline_20261208.md).

## 9. BL08 실행 예산 및 승인 제어

최대6 cycle, cycle당2 선예약, 총12 예약. 선예약과 실제 요청 수는 다르다. R1의 확정 EMPTY/NO_MATCH/429 종료 시 원장을 보존하고 다음 승인된 probe로 진행 가능. 성공적인 비게시 독립 검증 전 supply 불허. 동일 ordinal replay·환급·원장 재초기화 금지.

[원문 L15–L19](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/trend_collection/r20_supply_budget.py#L15-L19)

~~~python
INTERVAL = 6 * 3600
MAX_CYCLES = 6
REQUESTS_PER_CYCLE = 2
MAX_RECORD = 8192
HASH = re.compile(r"[a-f0-9]{64}\Z")
~~~

[원문 L97–L122](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/app/trend_collection/r20_supply_cycle.py#L97-L122)

~~~python
    record("reserve", mode=mode)
    check_current()
    record("collect")
    preview = invoke_collect(ordinal, mode, handled)
    if type(preview) is RateHold:
        return finish("RATE_LIMITED", deadline=preview.retry_not_before)
    if preview is None:
        return finish("EMPTY")
    keys = _preview_keys(preview, handled)
    check_current()
    record("write", preview_ref=_digest(preview))
    result = invoke_write(ordinal, mode, preview)
    if type(result) is RateHold:
        return finish("RATE_LIMITED", deadline=result.retry_not_before)
    outcomes = _writer_outcomes(result, keys, mode)
    completed = tuple(key for key, status in outcomes
                      if status in {"COMMITTED", "SKIP_EXISTING_RELEASE"})
    if outcomes[-1][1] == "HOLD":
        return finish("HOLD", completed=completed, outcomes=outcomes)
    if all(value == "NOT_CONFIRMED" for _, value in outcomes):
        status = "NO_MATCH"
    elif mode == "probe":
        status = "PROBE_COMPLETE"
    else:
        status = "COMPLETED"
    return finish(status, completed=completed, outcomes=outcomes)
~~~

6시간 cooldown 및 별도 승인, 보호 lock/Journal, 실제 Linux role 경계는 caller에서 검사한다. 호출 전에 reserve/role claim을 영속 기록하며 미확정 결과는 pending 보호. 코드 자체는 승인/권한을 발급하지 않는다. 검증: [예산](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_r20_supply_budget.py), [cycle](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_r20_supply_cycle.py), [role launcher](https://github.com/Trend-Leader-capstoneProject/feature/blob/17594a40c535fec197746f87bb604ab183e491bb/backend/tests/trend_collection/test_r20_role_launcher.py).

## 10. 검증 증거 및 운영 한계

| 항목 | 실제 확인 |
| --- | --- |
| 최신 dev CI | [47988821396](https://github.com/Trend-Leader-capstoneProject/feature/actions/runs/47988821396) success, Backend2979+Frontend289+S0 116+S1 152=3536 혼합 PASS, skip1 |
| 실제 격리 R20 smoke | Linux IPC / MariaDB GRANT·Transaction / A04 3/3 |
| 최초 R20 probe | 12/8 외부 요청1, 원본149, 적격0, EMPTY/HOLD |
| R1 개정 | #154 통합, K1 및 원장 정책 개정 |
| R1 Runtime 갱신 | [Draft PR #156](https://github.com/Trend-Leader-capstoneProject/feature/pull/156) 사용자 보고 12/8 16:01:28 KST, revision17594a4, 4/4 검사 성공, 요청/DML/GRANT/예산/승인 변경0 |
| R1 추가 probe·신규 공급 | 12/9 14:05:35 ordinal2 비게시 Probe 완료, raw176/selected0 EMPTY, Collector1/Writer0/DML0, 보호 검사3/3 PASS; 실제 신규 공급 미실행 |

Draft HEAD `a69292394f76bb2b4828eae50bfb39e4c911f29b`의 [인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/a69292394f76bb2b4828eae50bfb39e4c911f29b/docs/prompt/Trend_Leader_Current_Work.md)는 사용자 제공 실측이며 아직 dev 미통합. 실제 서버 직접 접속 아님. 실행 후 실제 계정 잔액 미확인. [16 배포 가이드](../08-ci-cd/16_Deployment_Guide_20261208.md)와 동일 증거를 사용한다.

12/9 R2/시연 데이터 후속: R2 후보 조사 결과: Shopping 비게시 3회 후보0, 관광음식 API 직접 명칭 일치 없음, FOOD Catalog 존재·분류 근거 한정 조건부 채택/운영 Binding0, TVmaze 후순위. Apple Feed 및 TMDB 조건부 HOLD. 공급원 확장/Resolver 개발은 평가 전 동결. 동일 R20 Probe 재실행 및 Timer 활성화는 요구하지 않는다. R1 실행 직후 잔액 미확인은 역사적 사실이며 이후 별도 Dashboard 관측과 구분한다. [12/9 평가 직전 사용자 실측 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/310fb14558ef6e2e168f46b0203c33fdb9068717/docs/prompt/Trend_Leader_Current_Work.md) (PR #156, dev 미통합): 21:05:28 KST 수동 검토 콘텐츠 9건/27 INSERT 반입 완료(EXHIBITION_CURATED_APPEND_COMMITTED, manual_content=true, automatic_supply=false, api_verified=false). 신규 제품/공급원 개발 동결 및 평가 시 무인 자동 공급 활성화 불요로 사용자 결정. 반입 당시 기존3건 유효 전제 총12건/6분야 각2 예상 및 전체 API readback 미확인으로 기록됨. 12/10 사용자 추가 직접 검증 보고(채팅; PR #156 기존 고정 인수인계 이후): 전체 API 12건 노출 및 설치 APK 맞춤 목록 표시 확인 완료. 시연 정보 품질 양호(사용자 정성 평가), 썸네일은 기본 카테고리 이미지 사용. WSL·Lightsail 스케줄러 동작과 기존 정보 등록·갱신 정상 확인, 검색 API 사용량 제한으로 중지했으며 트렌드 적합성이 낮은 정보는 APK 시연 노출에서 제외함. R20 기반·설정 구축과 신규 자동 공급 미실행은 구분하며 수동 반입9건을 자동 공급 실적으로 계산하지 않음. 원본 HTTP 전문·APK build·스케줄러 실행 로그·분야별 필터/원문 이동·전수 Acceptance는 별도 미확보임. 사용자 앱 화면의 삼성 월렛·에이피 뷰티 카드 일부 관측(삼성 월렛 세부분류·업데이트·원문 보기 표시; 실제 링크 이동 미확인). 수동 콘텐츠는 자동 공급 실적이 아니며 평가 후 별도 승인된 정리 대상이다. 핵심 제품 로직 및 기존 15개 코드 발췌는 변경하지 않는다.

### 10.1 FINAL-DATA-06 최종 개발 동결 보완 (2026-12-10 KST)

- [최종 동결 인수인계](https://github.com/Trend-Leader-capstoneProject/feature/blob/384d471ab84b34a882b61a61dae67427de72f845/docs/prompt/Trend_Leader_Current_Work.md) 확인. 평가일 12/11, 제품 개발 및 콘텐츠 보강 종료, 기존 서버·APK·데이터 유지, Timer 비활성 유지. 추가 외부 공급 요청·재배포·기존 썸네일 UPDATE 금지. 신규 R20 자동 공급은 미실행이며 수동 검토 콘텐츠 반입과 분리함.
- 12/10 추가 반입 전 읽기 전용 사전검사에서 DB trends/sources/maps 각12건 확인. 신규12건 계획과 기존12건 보존, 전체24건/분야별4는 예상치임. FINAL-DATA-06의 COMMITTED JSON·신규 ID·전체 API readback은 미확보. 사용자 설치 APK 화면에서 Godot/Python 신규 카드2개 표시 확인(공식 Godot 아이콘 및 CC BY 4.0 귀속, Python 카테고리 fallback). 추가 반입 도구의 격리 SQLite/대역 26/26 PASS는 인수인계 기록이며 제품 CI와 합산하지 않음. 미확보 증거는 산출물 제작 차단 조건 아님.
- 고정 feature/dev `17594a40c535fec197746f87bb604ab183e491bb`의 실제 코드 15개 발췌(총330줄, 빈 줄 포함)를 재대조하여 줄 범위·공백까지 일치함을 확인. 설명용 8개 분류와 제품 코드/정책 변경 없음.

## 11. 결론

실제 코드 발췌와 설계상 대안 비교를 연결했다. 8개 로직 분류 및 대안 비교는 설명이며 새 계약이 아니다. 사용자 기능의 인증·집합·페이지·노출 무결성과 공급의 적격 분류·독립 검증·최소권한·단건 저장·미확정 중단을 구분한 것이 핵심 성과이다. 공급량 부족 및 최종 APK Acceptance는 별도 검증 대상으로 남긴다. 기존 CI 증거를 재사용했으며 신규 시험, 외부 요청, 제품 코드·DB·운영 변경 및 PR 병합 없음.
