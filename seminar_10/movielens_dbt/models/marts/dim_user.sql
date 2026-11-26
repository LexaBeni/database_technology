select u.user_id, u.gender, u.zip_code, coalesce(a.age_group_name, 'Unknown') as age_group_name, coalesce(o.occupation_name, 'Unknown') as occupation_name
    from {{ ref('stg_users') }} u left join {{ ref('stg_age_group') }} a on u.age = a.age_group_id
    left join {{ ref('stg_occupations') }} o on u.occupation_id = o.occupation_id order by u.user_id