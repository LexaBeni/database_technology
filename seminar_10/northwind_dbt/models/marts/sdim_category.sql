select row_number() over(order by category_id) as category_key, 
category_id, category_name as name from {{ ref("stg_categories") }}