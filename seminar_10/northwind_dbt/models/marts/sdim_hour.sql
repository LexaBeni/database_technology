select h+1 as hour_key, h as hour, 
case when h % 12 = 0 then 12 else h % 12 end as hour_12, 
case when h < 12 then 'AM' else 'PM' end as am_pm, 
p.part_of_day_key as part_of_day_key
from generate_series(0, 23) as h 
join {{ ref('sdim_part_of_day') }} p 
on p.part_of_day = case when h < 6  then 'Night' 
when h < 12 then 'Morning' when h < 18 then 'Afternoon' 
else 'Evening' end
