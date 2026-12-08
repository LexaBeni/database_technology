with times as
    (select g.t::time from
    generate_series('2000-01-01 00:00:00'::timestamp, '2000-01-01 23:59:59'::timestamp, interval '1 second') as g(t))

select
    row_number() over(order by t::time) as time_key,
    t::time as rated_time,
    extract(hour from t)::int as hour,
    extract(minute from t)::int as minute,
    extract(second from t)::int as second,
    case
        when extract(hour from t) between 5 and 11 then 'Morning'
        when extract(hour from t) between 12 and 16 then 'Afternoon'
        when extract(hour from t) between 17 and 21 then 'Evening'
        else 'Night'
    end as part_of_day
from times order by t