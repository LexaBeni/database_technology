SELECT
    trim(id)::INT AS genre_id,
    trim(name) AS genre_name
FROM {{ source('bronze', 'genres') }}