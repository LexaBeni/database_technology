with cities as (
    select city, country from {{ ref("stg_customers") }}
    union
    select city, country from {{ ref("stg_suppliers") }}
)

select row_number() over (order by co.name, c.city) as city_key,
c.city as name, co.country_key
from cities c join {{ ref("sdim_country") }} co
on c.country = co.name