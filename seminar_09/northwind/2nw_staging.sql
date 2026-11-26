create schema if not exists silver;

create or replace view silver.stg_customers as
select
    trim(customerid)::int as customer_id,
    trim(customername) as customer_name,
    trim(contactname) as contact_name,
    trim(address) as address,
    trim(city) as city,
    trim(postalcode) as postal_code,
    trim(country) as country
from bronze.customers;

create or replace view silver.stg_employees as
select
    trim(employeeid)::int as employee_id,
    trim(lastname) as last_name,
    trim(firstname) as first_name,
    trim(birthdate)::timestamp as birth_date,
    trim(photo) as photo,
    trim(notes) as notes
from bronze.employees;

create or replace view silver.stg_orders as
select
    trim(orderid)::int as order_id,
    trim(customerid)::int as customer_id,
    trim(employeeid)::int as employee_id,
    trim(orderdate)::timestamp as order_date,
    trim(shipperid)::int as shipper_id
from bronze.orders;

create or replace view silver.stg_order_details as
select
    trim(orderdetailid)::int as orderdetail_id,
    trim(orderid)::int as order_id,
    trim(productid)::numeric(10, 2) as product_id,
    trim(quantity)::int as quantity
from bronze.orderdetails;

create or replace view silver.stg_products as
select
    trim(productid)::int as product_id,
    trim(productname) as product_name,
    trim(supplierid)::int as supplier_id,
    trim(categoryid)::int as category_id,
    trim(unit) as unit,
    trim(price)::numeric(10, 2) as price
from bronze.products;

create or replace view silver.stg_suppliers as
select
    trim(supplierid)::int as supplier_id,
    trim(suppliername) as supplier_name,
    trim(contactname) as contact_name,
    trim(address) as address,
    trim(city) as city,
    trim(postalcode) as postal_code,
    trim(country) as country,
    trim(phone) as phone
from bronze.suppliers;

create or replace view silver.stg_shippers as
select
    trim(shipperid)::int as shipper_id,
    trim(shippername) as shipper_name,
    trim(phone) as phone
from bronze.shippers;

create or replace view silver.stg_categories as
select
    trim(categoryid)::int as category_id,
    trim(categoryname) as category_name,
    trim(description) as description
from bronze.categories;