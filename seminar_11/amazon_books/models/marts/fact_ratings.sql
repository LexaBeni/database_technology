select row_number() over (order by date_key) as rating_key,
    rating, user_key, book_key, date_key, time_key
from {{ ref("stg_ratings") }} r
join {{ ref("dim_users") }} u
on r.user_id = u.user_id
join {{ ref("dim_books") }} b
on r.isbn = b.isbn
join {{ ref("dim_date") }} d
on r.timestamp::date = d.rated_date
join {{ ref("dim_time") }} t
on r.timestamp::time = t.rated_time