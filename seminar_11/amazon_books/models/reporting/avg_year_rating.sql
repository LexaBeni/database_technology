select year, avg(rating) as avg_rating
from {{ ref("fact_ratings") }} s
join {{ ref("dim_date") }} d
on d.date_key = s.date_key
group by year
order by avg_rating desc