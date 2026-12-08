select month_name, count(*) as total_ratings
from {{ ref("fact_ratings") }} s
join {{ ref("dim_date") }} d
on d.date_key = s.date_key
group by month_name order by total_ratings desc