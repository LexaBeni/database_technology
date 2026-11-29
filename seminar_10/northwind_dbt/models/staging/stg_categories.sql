select
    trim(categoryid)::int as category_id,
    trim(categoryname) as category_name,
    trim(description) as description
from {{ source('bronze', 'categories') }}