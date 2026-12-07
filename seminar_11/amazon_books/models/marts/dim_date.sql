with calendar as (
    select g.d
    from generate_series(
        (select min(timestamp)::date from {{ ref('stg_ratings') }})::timestamp,
        (select max(timestamp)::date from {{ ref('stg_ratings') }})::timestamp,
        interval '1 day'
    ) as g(d))

select
    row_number() over(order by d::date) as date_key,
    d::date as rated_date,
    extract(day from d)::int as day,
    extract(month from d)::int as month,
    extract(year from d)::int as year,
    extract(isodow from d)::int as day_of_week,
    trim(to_char(d, 'Day')) as day_name,
    extract(isoyear from d)::int as week,
    trim(to_char(d, 'Month')) as month_name,
    extract(quarter from d)::int as quarter
from calendar order by d

