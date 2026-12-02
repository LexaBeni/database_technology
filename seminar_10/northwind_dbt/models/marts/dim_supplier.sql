select row_number() over(order by supplier_id) as supplier_key,
supplier_id, supplier_name, contact_name, address, city_key, postal_code
from {{ ref("stg_suppliers") }} su join {{ ref("sdim_city") }} ci
on su.city = ci.name