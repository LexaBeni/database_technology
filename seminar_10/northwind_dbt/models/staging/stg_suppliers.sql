select
    trim(supplierid)::int as supplier_id,
    trim(suppliername) as supplier_name,
    trim(contactname) as contact_name,
    trim(address) as address,
    trim(city) as city,
    trim(postalcode) as postal_code,
    trim(country) as country,
    trim(phone) as phone
from {{ source('bronze', 'suppliers') }}