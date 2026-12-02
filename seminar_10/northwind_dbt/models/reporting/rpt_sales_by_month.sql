select sm.month_name, dd.year,
sum(quantity) as total_quantity, sum(line_amount), count(distinct order_id) as orders, count(distinct customer_key) as customers, sum(line_amount) as sales
from {{ ref('fact_order_detail') }} od
join {{ ref('dim_date') }} dd on od.date_key = dd.date_key
join {{ ref("sdim_month") }} sm
on dd.month_key = sm.month_key
group by sm.month_name, dd.year order by sales desc