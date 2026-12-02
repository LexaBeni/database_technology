with bounds as(
    select min(order_date)::date as d_min, max(order_date)::date as d_max
    from {{ ref('stg_orders') }}
),

calendar as (
    select g.d::date as full_date from bounds,
    generate_series(bounds.d_min::timestamp, bounds.d_max::timestamp, interval '1 day') as g(d)
)

select row_number() over(order by full_date) as date_key,
full_date,
extract('day' from full_date) as day,
extract('week' from full_date) as week,
extract(isodow from full_date) as day_of_week,
extract('year' from full_date) as year,
m.month_key
from calendar c 
join {{ ref('sdim_month') }} m on extract('month' from c.full_date)::int = m.month