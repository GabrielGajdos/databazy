WITH rating_dates AS (
    SELECT DISTINCT rated_at_ratings::DATE AS rated_at
    FROM {{ ref('stg_ratings') }}
    WHERE rated_at_ratings IS NOT NULL
)

SELECT
    TO_CHAR(rated_at, 'YYYYMMDD')::INT AS date_id,
    rated_at,
    EXTRACT(DAY FROM rated_at)::INT AS day,
    EXTRACT(MONTH FROM rated_at)::INT AS month,
    EXTRACT(YEAR FROM rated_at)::INT AS year,
    EXTRACT(ISODOW FROM rated_at)::INT AS day_of_week,
    TRIM(TO_CHAR(rated_at, 'Day')) AS day_name,
    EXTRACT(WEEK FROM rated_at)::INT AS week,
    TRIM(TO_CHAR(rated_at, 'Month')) AS month_name,
    EXTRACT(QUARTER FROM rated_at)::INT AS quarter
FROM rating_dates
