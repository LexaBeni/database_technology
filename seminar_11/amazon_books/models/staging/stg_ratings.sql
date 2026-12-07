select
    trim(user_id)::int as user_id,
    trim(isbn) as isbn,
    trim(rating)::int as rating,
    trim(timestamp)::timestamp as timestamp
from {{ source('bronze', 'ratings') }}