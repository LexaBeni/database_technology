select row_number() over(order by isbn) as book_key,
isbn, title, author, release_year, publisher
from {{ ref("stg_books") }}