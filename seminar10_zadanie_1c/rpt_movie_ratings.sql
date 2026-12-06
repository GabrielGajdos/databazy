SELECT
    m.movie_id,
    m.title,
    m.release_year,
    COUNT(*) AS rating_count,
    AVG(r.rating) AS avg_rating
FROM {{ ref('fact_rating') }} r
JOIN {{ ref('dim_movie') }} m ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title, m.release_year
