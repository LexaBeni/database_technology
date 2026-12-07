select
    trim(isbn) as isbn,
    trim(title) as title,
    trim(author) as author,
    trim(release_year)::int as release_year,
    trim(publisher) as publisher
from {{ source('bronze', 'books') }}