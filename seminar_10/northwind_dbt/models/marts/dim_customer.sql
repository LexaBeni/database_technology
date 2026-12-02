select row_number() over (order by customer_id) as customer_key,
customer_id, customer_name, contact_name, address, city_key, postal_code
from {{ ref("stg_customers") }} sc join {{ ref("sdim_country") }} co on sc.country = co.name join {{ ref('sdim_city') }} ci on sc.city = ci.name and ci.country_key = co.country_key