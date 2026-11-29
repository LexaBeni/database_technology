\set ON_ERROR_STOP on

begin;

drop schema if exists gold cascade;

create schema if not exists gold;

create table if not exists gold.sdim_country(
    country_key int generated always as identity primary key,
    name varchar(65) not null unique
);

create table if not exists gold.sdim_city(
    city_key int primary key generated always as identity,
    name varchar(50) not null,
    country_key int not null references gold.sdim_country(country_key),
    unique (name, country_key)
);

create table if not exists gold.dim_customer(
    customer_key int generated always as identity primary key,
    customer_id int not null unique,
    customer_name varchar(50) not null,
    contact_name varchar(50) not null,
    address varchar(50) not null,
    city_key int not null references gold.sdim_city(city_key),
    psc varchar(10)
);

create table if not exists gold.sdim_category(
    category_key int primary key generated always as identity,
    category_name varchar(25) unique not null
);

create table if not exists gold.dim_supplier(
    supplier_key int generated always as identity primary key,
    supplier_id int not null unique,
    supplier_name varchar(50),
    contact_name varchar(50),
    address varchar(50),
    city_key int not null references gold.sdim_city(city_key),
    psc varchar(10)
);

create table if not exists gold.dim_product(
    product_key int generated always as identity primary key,
    product_id int not null unique,
    product_name varchar(50) not null,
    product_unit varchar(25) not null,
    supplier_key int not null references gold.dim_supplier(supplier_key),
    category_key int not null references gold.sdim_category(category_key)
);

create table if not exists gold.dim_employee(
    employee_key int generated always as identity primary key,
    employee_id int not null unique,
    last_name varchar(75) not null,
    first_name varchar(75) not null
);

create table if not exists gold.dim_shipper(
    shipper_key int generated always as identity primary key,
    shipper_id int not null unique,
    shipper_name varchar(45) not null
);

create table if not exists gold.sdim_quarter(
    quarter_key int primary key generated always as identity,
    quarter int unique not null,
    quarter_label varchar(10)
);

create table if not exists gold.sdim_month(
    month_key int primary key generated always as identity,
    month int unique not null,
    month_name varchar(10),
    quarter_key int not null references gold.sdim_quarter(quarter_key)
);

create table if not exists gold.dim_date(
    date_key int generated always as identity primary key,
    full_date date not null unique,
    day int not null,
    week int not null,
    day_of_week int not null,
    year int not null,
    month_key int not null references gold.sdim_month(month_key)
);

create table if not exists gold.sdim_part_of_day(
    part_of_day_key int primary key generated always as identity,
    part_of_day varchar(20) not null unique
);

create table if not exists gold.sdim_hour(
    hour_key int primary key generated always as identity,
    hour int not null unique,
    hour_12 int not null,
    am_pm varchar(2) not null,
    part_of_day_key int not null references gold.sdim_part_of_day(part_of_day_key)
);

create table if not exists gold.dim_time(
    time_key int generated always as identity primary key,
    full_time time not null unique,
    hour_key int not null references gold.sdim_hour(hour_key),
    minute int not null,
    second int not null
);

create table if not exists gold.fact_order_detail(
    order_detail_key int generated always as identity primary key,
    order_id int not null,
    quantity int not null,
    unit_price numeric(10,2) null,
    line_amount numeric(10,2) null,
    customer_key int not null references gold.dim_customer(customer_key),
    product_key int not null references gold.dim_product(product_key),
    employee_key int not null references gold.dim_employee(employee_key),
    shipper_key int not null references gold.dim_shipper(shipper_key),
    date_key int not null references gold.dim_date(date_key),
    time_key int not null references gold.dim_time(time_key)
);


insert into gold.sdim_country(name) select distinct country from silver.stg_customers union select distinct country from silver.stg_suppliers on conflict(name) do nothing;

insert into gold.sdim_city(name, country_key) select distinct u.city, co.country_key from (select city, country from silver.stg_customers union select city, country from silver.stg_suppliers) u join gold.sdim_country co on u.country = co.name;

insert into gold.dim_customer(customer_id, customer_name, contact_name, address, city_key, psc) select customer_id, customer_name, contact_name, address, city_key, postal_code from silver.stg_customers sc join gold.sdim_city sdc on sc.city = sdc.name on conflict(customer_id) do update set customer_name = excluded.customer_name, contact_name = excluded.contact_name, address = excluded.address, city_key = excluded.city_key, psc = excluded.psc; 

insert into gold.sdim_category(category_name) select distinct category_name from silver.stg_categories on conflict(category_name) do nothing;

insert into gold.dim_supplier(supplier_id, supplier_name, contact_name, address, city_key, psc) select supplier_id, s.supplier_name, contact_name, address, city_key, postal_code from silver.stg_suppliers s join gold.sdim_city c on s.city = c.name on conflict(supplier_id) do update set supplier_name = excluded.supplier_name, contact_name = excluded.contact_name, address = excluded.address, city_key = excluded.city_key, psc = excluded.psc;

insert into gold.dim_product(product_id, product_name, product_unit, category_key, supplier_key) select product_id, product_name, unit, category_key, supplier_key from silver.stg_products sp join silver.stg_categories cat on sp.category_id = cat.category_id join gold.dim_supplier ss on sp.supplier_id = ss.supplier_id join gold.sdim_category sc on sc.category_name = cat.category_name on conflict(product_id) do update set product_name = excluded.product_name, product_unit = excluded.product_unit, category_key = excluded.category_key, supplier_key = excluded.supplier_key;

insert into gold.dim_employee(first_name, last_name, employee_id) select first_name, last_name, employee_id from silver.stg_employees on conflict(employee_id) do update set first_name = excluded.first_name, last_name = excluded.last_name;

insert into gold.dim_shipper(shipper_id, shipper_name) select shipper_id, shipper_name from silver.stg_shippers on conflict(shipper_id) do update set shipper_name = excluded.shipper_name;

insert into gold.sdim_quarter(quarter, quarter_label) select q, 'Q' || q from generate_series(1, 4) as q;

insert into gold.sdim_month(month, month_name, quarter_key) select distinct extract('month' from order_date) as month, to_char(order_date, 'Month') as month_name, quarter_key from silver.stg_orders join gold.sdim_quarter sq on extract('quarter' from order_date) = sq.quarter;

insert into gold.dim_date(full_date, day, week, day_of_week, year, month_key) select distinct order_date::date, extract('day' from order_date), extract('week' from order_date), extract(isodow from order_date)::int,  extract('year' from order_date), month_key from silver.stg_orders st join gold.sdim_month sm on extract('month' from st.order_date) = sm.month;

insert into gold.sdim_part_of_day(part_of_day) values ('Night'), ('Morning'), ('Afternoon'), ('Evening');

insert into gold.sdim_hour(hour, hour_12, am_pm, part_of_day_key) select h, case when h % 12 = 0 then 12 else h % 12 end, case when h < 12 then 'AM' else 'PM' end, p.part_of_day_key from generate_series(0, 23) as h join gold.sdim_part_of_day p on p.part_of_day = case when h < 6  then 'Night' when h < 12 then 'Morning' when h < 18 then 'Afternoon' else 'Evening' end;

insert into gold.dim_time(full_time, hour_key, minute, second) select distinct order_date::time, hour_key, extract('minute' from order_date), extract('second' from order_date) from silver.stg_orders so join gold.sdim_hour sh on extract('hour' from order_date) = sh.hour;

insert into gold.fact_order_detail(order_id, quantity, unit_price, line_amount, customer_key, product_key, employee_key, shipper_key, date_key, time_key) select so.order_id, quantity, price, quantity * price, customer_key, product_key, employee_key, shipper_key, date_key, time_key from silver.stg_order_details sod join silver.stg_orders so on sod.order_id = so.order_id join gold.dim_customer dc on so.customer_id = dc.customer_id join gold.dim_product dp on sod.product_id = dp.product_id join gold.dim_employee de on so.employee_id = de.employee_id join gold.dim_shipper ds on so.shipper_id = ds.shipper_id join gold.dim_date dd on so.order_date::date = dd.full_date::date join gold.dim_time dt on so.order_date::time = dt.full_time::time join silver.stg_products sp on sod.product_id = sp.product_id;

commit;

