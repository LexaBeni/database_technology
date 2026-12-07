select author, avg(rating) as avg_rating
from {{ ref("stg_ratings") }} r
join {{ ref("stg_books") }} b
on r.isbn = b.isbn
group by author
order by avg_rating desc