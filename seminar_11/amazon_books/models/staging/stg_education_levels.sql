select
    trim(education_id)::int as education_id,
    trim(name) as education_name
from {{ source('bronze', 'education_levels') }}