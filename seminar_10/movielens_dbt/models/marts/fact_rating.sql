select r.rating_id, r.user_id, r.movie_id, d.rated_date, t.rated_time, r.rating, 1 as rating_count, (r.rating / 5.0 * 100)::numeric(5, 2) as rating_percentage
    from {{ ref('stg_ratings') }} r join {{ ref('dim_date') }} d on r.rated_at::date = d.rated_date
    join {{ ref('dim_time') }} t on r.rated_at::time = t.rated_time