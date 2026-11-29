select
    trim(orderid)::int as order_id,
    trim(customerid)::int as customer_id,
    trim(employeeid)::int as employee_id,
    trim(orderdate)::timestamp as order_date,
    trim(shipperid)::int as shipper_id
from {{ source('bronze', 'orders') }}