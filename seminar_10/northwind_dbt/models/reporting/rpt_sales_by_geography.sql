select co.name as country, ci.name as city,
sum(line_amount) as total_sales, count(distinct order_id) as orders, count(distinct cu.customer_key) as customers
from {{ ref("dim_customer") }} cu 
join {{ ref("sdim_city") }} ci
on cu.city_key = ci.city_key
join {{ ref('sdim_country') }} as co
on ci.country_key = co.country_key
join {{ ref("fact_order_detail") }} od
on od.customer_key = cu.customer_key
group by country, city order by total_sales desc
limit 10