select row_number() over(order by shipper_id) as shipper_key,
shipper_id, shipper_name from {{ ref("stg_shippers") }}