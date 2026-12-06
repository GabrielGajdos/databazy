SELECT
    TRIM(id)::INT AS id_occupations,
    UPPER(TRIM(name)) AS name_occupations
FROM {{ source('bronze', 'occupations') }}
