select row_number() over() as quarter_key,
q as quarter, 'Q' || q as quarter_label from generate_series(1, 4) as q