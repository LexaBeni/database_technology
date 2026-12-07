select 
    trim(user_id)::int as user_id,
    trim(fname) as first_name,
    trim(lname) as last_name,
    trim(age)::int as age,
    trim(gender) as gender,
    trim(occupation_id)::int as occupation_id,
    trim(education_id)::int as education_id
from {{ source('bronze', 'users') }}