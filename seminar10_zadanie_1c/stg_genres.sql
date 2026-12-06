SELECT
    TRIM(id)::INT AS id_genres,
    UPPER(TRIM(name)) AS name_genres
FROM {{ source('bronze', 'genres') }}
