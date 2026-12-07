select
    trim(isbn) as isbn,
    trim(user_id)::int as user_id,
    trim(rating)::int as rating,
    trim(timestamp)::timestamp as timestamp
from {{ source('bronze', 'ratings') }}