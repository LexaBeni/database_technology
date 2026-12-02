select row_number() over(order by product_id) as product_key,
product_id, product_name, unit, category_key, supplier_key
from {{ ref('stg_products') }} pr join {{ ref('dim_supplier') }} su
on pr.supplier_id = su.supplier_id
join {{ ref('sdim_category') }} ca on pr.category_id = ca.category_id