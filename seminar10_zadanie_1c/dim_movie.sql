SELECT
    m.id_movies AS movie_id,
    m.title_movies AS title,
    m.release_year_movies AS release_year,
    COALESCE(
        STRING_AGG(DISTINCT g.name_genres, ', ' ORDER BY g.name_genres),
        'UNKNOWN'
    ) AS genre_name
FROM {{ ref('stg_movies') }} m
LEFT JOIN {{ ref('stg_genres_movies') }} gm ON gm.movie_id = m.id_movies
LEFT JOIN {{ ref('stg_genres') }} g ON g.id_genres = gm.genres_id
GROUP BY m.id_movies, m.title_movies, m.release_year_movies
