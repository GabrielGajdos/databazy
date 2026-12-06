SELECT
    TRIM(id)::INT AS id_genres_movies,
    TRIM(movie_id)::INT AS movie_id,
    TRIM(genre_id)::INT AS genres_id
FROM {{ source('bronze', 'genres_movies') }}
