SELECT
    trim(id)::INT AS age_group_id,
    trim(name) AS age_group_name
FROM {{ source('bronze', 'age_group') }}