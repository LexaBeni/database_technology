select isbn, avg(rating) as avg_rating
from {{ ref("stg_ratings") }}
group by isbn
order by avg_rating desc