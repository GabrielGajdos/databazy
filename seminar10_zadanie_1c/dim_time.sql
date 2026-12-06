WITH rating_times AS (
    SELECT DISTINCT DATE_TRUNC('second', rated_at_ratings)::TIME AS rated_at
    FROM {{ ref('stg_ratings') }}
    WHERE rated_at_ratings IS NOT NULL
)

SELECT
    TO_CHAR(rated_at, 'HH24MISS')::INT AS time_id,
    rated_at,
    EXTRACT(SECOND FROM rated_at)::INT AS second,
    EXTRACT(MINUTE FROM rated_at)::INT AS minute,
    EXTRACT(HOUR FROM rated_at)::INT AS hour,
    CASE
        WHEN EXTRACT(HOUR FROM rated_at) BETWEEN 5 AND 11 THEN 'MORNING'
        WHEN EXTRACT(HOUR FROM rated_at) BETWEEN 12 AND 17 THEN 'AFTERNOON'
        WHEN EXTRACT(HOUR FROM rated_at) BETWEEN 18 AND 21 THEN 'EVENING'
        ELSE 'NIGHT'
    END AS time_of_day
FROM rating_times
