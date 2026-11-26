-- Active: 1790175047279@@127.0.0.1@5432@northwind_elt
\set ON_ERROR_STOP on

create schema if not exists bronze;

begin;

create table if not exists bronze.categories(
    categoryid text,
    categoryname text,
    description text
);

create table if not exists bronze.suppliers(
    supplierid text,
    suppliername text,
    contactname text,
    address text,
    city text,
    postalcode text,
    country text,
    phone text
);

create table if not exists bronze.shippers(
    shipperid text,
    shippername text,
    phone text
);

create table if not exists bronze.customers(
    customerid text,
    customername text,
    contactname text, 
    address text,
    city text,
    postalcode text,
    country text
);

create table if not exists bronze.employees(
    employeeid text,
    lastname text,
    firstname text,
    birthdate text,
    photo text,
    notes text
);

create table if not exists bronze.orders(
    orderid text, 
    customerid text,
    employeeid text,
    orderdate text,
    shipperid text
);

create table if not exists bronze.orderdetails(
    orderdetailid text,
    orderid text,
    productid text,
    quantity text
);

create table if not exists bronze.products(
    productid text,
    productname text,
    supplierid text,
    categoryid text,
    unit text,
    price text
);

truncate bronze.categories,
bronze.suppliers,
bronze.shippers,
bronze.customers,
bronze.employees,
bronze.orders,
bronze.orderdetails,
bronze.products;

\copy bronze.categories from 'data/Northwind/categories.csv' with (format csv, header true, delimiter ';');
\copy bronze.suppliers from 'data/Northwind/suppliers.csv' with (format csv, header true, delimiter ';');
\copy bronze.shippers from 'data/Northwind/shippers.csv' with (format csv, header true, delimiter ';');
\copy bronze.customers from 'data/Northwind/customers.csv' with (format csv, header true, delimiter ';');
\copy bronze.employees from 'data/Northwind/employees.csv' with (format csv, header true, delimiter ';');
\copy bronze.orders from 'data/Northwind/orders.csv' with (format csv, header true, delimiter ';');
\copy bronze.orderdetails from 'data/Northwind/orderdetails.csv' with (format csv, header true, delimiter ';');
\copy bronze.products from 'data/Northwind/products.csv' with (format csv, header true, delimiter ';');

commit;