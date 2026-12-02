select
    row_number() over (order by country) as country_key,
    country as name
from (
    select country from {{ ref('stg_customers') }}
    union
    select country from {{ ref('stg_suppliers') }}
) c