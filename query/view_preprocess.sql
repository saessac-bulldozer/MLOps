CREATE VIEW
    default_schema AS
SELECT
    "주차장코드"    ::TEXT AS "parking_lot_id",
    "주차장명"      ::TEXT AS "name",
    '서울시'        ::TEXT AS "si",
    addr_tokens.gu  ::TEXT AS "gu",
    addr_tokens.dong::TEXT AS "dong",
    "위도"          ::DOUBLE AS "latitude",
    "경도"          ::DOUBLE AS "longitude",
    -- AS "parking_category"
    SPLIT_PART("주차장 종류명", ' ', 1) AS "parking_type",
    "운영구분명" AS "operation_type",
    -- AS "is_public"
    "유무료구분" AS "is_free",
    "총 주차면"::INT AS "capacity_total",
    -- AS "has_disabled_zone"
    -- AS "payment_methods"
    "월 정기권 금액"::INT AS "monthly_pass_fee",
    "최종데이터 동기화 시간"::TIMESTAMP AS "reference_date",

    -- FEE
    "기본 주차 요금"::INT AS "base_fee",
    "기본 주차 시간(분 단위)"::INT AS "base_time_min",
    "추가 단위 요금"::INT AS "add_fee",
    "추가 단위 시간(분 단위)"::INT AS "add_time_min", 
    "일 최대 요금"::INT AS "daily_max_fee", 

    "평일 운영 시작시각(HHMM)"::INT AS weekday_open_time_min, 
    "평일 운영 종료시각(HHMM)"::INT AS weekday_close_time_min, 
    "주말 운영 시작시각(HHMM)"::INT AS weekend_open_time_min, 
    "주말 운영 종료시각(HHMM)"::INT AS weekend_close_time_min, 
    "공휴일 운영 시작시각(HHMM)"::INT AS holiday_open_time_min,
    "공휴일 운영 종료시각(HHMM)"::INT AS holiday_close_time_min, 

FROM
    read_csv_auto ('data/preprocessed/filled_coord.csv'), 
    LATERAL (
        SELECT
            (SELECT val FROM unnest(tokens) AS t(val) WHERE val LIKE '%구' LIMIT 1) AS gu,
            (SELECT val FROM unnest(tokens) AS t(val) WHERE rtrim(val) ~ '(동$|가$|로$|길$)' LIMIT 1) AS dong
        FROM
            (SELECT regexp_split_to_array("주소", '\s+') AS tokens)
    ) AS addr_tokens;

COPY(
    SELECT
        *
    FROM
        default_schema
) TO 'output.csv' (FORMAT CSV, HEADER TRUE);
