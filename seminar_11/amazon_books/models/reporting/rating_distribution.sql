with total as (
    select count(*) as total_ratings
    from {{ ref("stg_ratings") }}
)

select rating, count(*) as rating_count, 
    round(count(*)::numeric / t.total_ratings, 4) as rating_percentage
from {{ ref("stg_ratings") }} r
cross join total t
group by rating, t.total_ratings
order by rating