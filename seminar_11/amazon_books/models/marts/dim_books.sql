select row_number() over() as book_key,
isbn, title, author, release_year, publisher
from {{ ref("stg_books") }}