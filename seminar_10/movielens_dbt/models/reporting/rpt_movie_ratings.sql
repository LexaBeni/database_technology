select m.movie_id, m.title, count(*) as rating_count, round(avg(r.rating), 2) as avg_rating
from {{ ref('fact_rating') }} r join {{ ref('dim_movie') }} m on m.movie_id = r.movie_id
group by m.movie_id, m.title