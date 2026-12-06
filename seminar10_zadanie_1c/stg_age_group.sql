SELECT
    TRIM(id)::INT AS id_age_group,
    UPPER(TRIM(name)) AS name_age_group
FROM {{ source('bronze', 'age_group') }}
