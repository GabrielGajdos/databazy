SELECT
    TRIM(id)::INT AS id_movies,
    UPPER(TRIM(title)) AS title_movies,
    TRIM(release_year)::INT AS release_year_movies
FROM {{ source('bronze', 'movies') }}
