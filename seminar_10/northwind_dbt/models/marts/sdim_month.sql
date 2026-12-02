select m as month_key,
m as month,
to_char(make_date(1000, m, 1), 'FMMonth') as month_name,
quarter_key
from generate_series(1, 12) as m
join {{ ref('sdim_quarter') }} qu
on qu.quarter = (m - 1) / 3 + 1