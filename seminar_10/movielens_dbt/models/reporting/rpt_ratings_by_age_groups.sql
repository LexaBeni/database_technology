select u.user_id, u.age_group_name, count(*) as rating_count, round(avg(r.rating), 2) as avg_rating
from {{ ref('fact_rating') }} r join {{ ref('dim_user') }} u on u.user_id = r.user_id
group by u.user_id, u.age_group_name