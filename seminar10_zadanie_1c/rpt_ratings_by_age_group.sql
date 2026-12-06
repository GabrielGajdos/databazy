SELECT
    u.age_group,
    COUNT(*) AS rating_count,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    COUNT(DISTINCT r.user_id) AS active_users
FROM {{ ref('fact_rating') }} r
JOIN {{ ref('dim_user') }} u ON u.user_id = r.user_id
GROUP BY u.age_group
