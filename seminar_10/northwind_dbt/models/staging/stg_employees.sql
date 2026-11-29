select
    trim(employeeid)::int as employee_id,
    trim(lastname) as last_name,
    trim(firstname) as first_name,
    trim(birthdate)::timestamp as birth_date,
    trim(photo) as photo,
    trim(notes) as notes
from {{ source('bronze', 'employees') }}