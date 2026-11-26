SELECT
    trim(id)::INT AS user_id,
    trim(age)::INT AS age,
    upper(trim(gender)) AS gender,
    trim(occupation_id)::INT AS occupation_id,
    trim(zip_code) AS zip_code
FROM {{ source('bronze', 'users') }}