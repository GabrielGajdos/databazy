SELECT
    TRIM(id)::INT AS id_ratings,
    TRIM(user_id)::INT AS user_id_ratings,
    TRIM(movie_id)::INT AS movie_id_ratings,
    TRIM(rating)::NUMERIC AS rating_ratings,
    CASE
        WHEN TRIM(rated_at) ~ '^[+-]?[0-9]{9,}$'
            THEN TO_TIMESTAMP(TRIM(rated_at)::BIGINT) AT TIME ZONE 'UTC'
        ELSE TRIM(rated_at)::TIMESTAMP
    END AS rated_at_ratings
FROM {{ source('bronze', 'ratings') }}
