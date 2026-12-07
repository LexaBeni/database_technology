select
    trim(occupation_id)::int as occupation_id,
    trim(name) as occupation_name
from {{ source('bronze', 'occupations') }}