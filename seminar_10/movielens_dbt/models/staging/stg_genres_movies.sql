SELECT
    trim(id)::INT AS genres_movies_id,
    trim(movie_id)::INT AS movie_id,
    trim(genre_id)::INT AS genre_id
FROM {{ source('bronze', 'genres_movies') }}