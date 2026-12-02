select row_number() over(order by employee_id) as employee_key,
first_name, last_name, employee_id from {{ ref("stg_employees") }}