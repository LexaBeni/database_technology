select row_number() over (order by t) as time_key,
t::time as full_time,
sh.hour_key,
extract('minute' from t) as minute,
extract('second' from t) as second
from generate_series(timestamp '1000-01-01 00:00:00', timestamp '1000-01-01 23:59:59', interval '1 second') as g(t)
join {{ ref('sdim_hour' )}} sh
on sh.hour = extract('hour' from t)