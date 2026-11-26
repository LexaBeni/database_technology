SELECT
    trim(id)::INT AS occupation_id,
    trim(name) AS occupation_name
FROM {{ source('bronze', 'occupations') }}