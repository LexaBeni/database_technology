select
    trim(shipperid)::int as shipper_id,
    trim(shippername) as shipper_name,
    trim(phone) as phone
from {{ source('bronze', 'shippers') }}