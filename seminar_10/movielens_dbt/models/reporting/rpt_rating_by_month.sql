select
    date_trunc('month', d.rated_date) as rating_month,
    count(*) as rating_count,
    round(avg(r.rating), 2) as avg_rating,
    count(distinct r.user_id) as active_users
from {{ ref('fact_rating') }} r
join {{ ref('dim_date') }} d on r.rated_date::date = d.rated_date
group by date_trunc('month', d.rated_date)