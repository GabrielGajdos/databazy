SELECT
    u.user_id,
    u.gender,
    u.zip_code,
    COALESCE(a.name_age_group, 'unknown') AS age_group,
    COALESCE(o.name_occupations, 'unknown') AS occupation
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_age_group') }} a ON a.id_age_group = u.age
LEFT JOIN {{ ref('stg_occupations') }} o ON o.id_occupations = u.occupation_id
