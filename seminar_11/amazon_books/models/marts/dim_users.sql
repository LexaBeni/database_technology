select row_number() over (order by user_id) as user_key, user_id,
first_name, last_name, age, gender, occupation_name, education_name
from {{ ref("stg_users") }} u
join {{ ref("stg_occupations") }} o
on u.occupation_id = o.occupation_id
join {{ ref("stg_education_levels") }} e
on u.education_id = e.education_id