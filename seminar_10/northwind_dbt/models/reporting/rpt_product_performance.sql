with cts as (select dp.product_name as product_name, dense_rank() over(partition by sc.name order by sum(line_amount) desc) as product_rank, sc.name as category_name, sum(quantity) as total_quantity, sum(line_amount) as total_sales,
count(distinct order_id) as orders
from {{ ref('fact_order_detail') }} od
join {{ ref('dim_product') }} dp on od.product_key = dp.product_key
join {{ ref('sdim_category') }} sc on dp.category_key = sc.category_key
group by product_name, category_name order by category_name)

select * from cte where product_rank = 1 order by total_sales desc