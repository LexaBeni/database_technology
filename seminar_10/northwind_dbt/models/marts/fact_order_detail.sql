select row_number() over(order by sod.orderdetail_id) as orderdetail_key,
so.order_id, quantity, price, quantity * price as line_amount, customer_key, product_key, employee_key, shipper_key, date_key, time_key
from {{ ref('stg_order_details')}} as sod
join {{ ref("stg_orders" )}} as so on sod.order_id = so.order_id
join {{ ref("stg_products") }} sp on sod.product_id = sp.product_id
join {{ ref("dim_product") }} as dp on sod.product_id = dp.product_id
join {{ ref("dim_customer") }} as dc on so.customer_id = dc.customer_id
join {{ ref("dim_employee") }} as de on so.employee_id = de.employee_id
join {{ ref("dim_shipper") }} as ds on so.shipper_id = ds.shipper_id
join {{ ref("dim_date") }} as dd on so.order_date::date = dd.full_date
join {{ ref("dim_time") }} as dt on so.order_date::time = dt.full_time