select
    trim(productid)::int as product_id,
    trim(productname) as product_name,
    trim(supplierid)::int as supplier_id,
    trim(categoryid)::int as category_id,
    trim(unit) as unit,
    trim(price)::numeric(10, 2) as price
from {{ source('bronze', 'products') }}