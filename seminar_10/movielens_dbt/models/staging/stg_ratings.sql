SELECT
    trim(id)::INT AS rating_id,
    trim(user_id)::INT AS user_id,
    trim(movie_id)::INT AS movie_id,
    trim(rating)::NUMERIC(2, 1) AS rating,
    trim(rated_at)::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}