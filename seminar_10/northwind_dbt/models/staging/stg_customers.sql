select
    trim(customerid)::int as customer_id,
    trim(customername) as customer_name,
    trim(contactname) as contact_name,
    trim(address) as address,
    trim(city) as city,
    trim(postalcode) as postal_code,
    trim(country) as country
from {{ source('bronze', 'customers') }}