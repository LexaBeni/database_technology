select
    trim(orderdetailid)::int as orderdetail_id,
    trim(orderid)::int as order_id,
    trim(productid)::numeric(10, 2) as product_id,
    trim(quantity)::int as quantity
from {{ source('bronze', 'orderdetails') }}