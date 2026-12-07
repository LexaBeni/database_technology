-- Active: 1790175047279@@127.0.0.1@5432@amazon_books
create schema if not exists bronze;

\set ON_ERROR_STOP on

begin;

create table if not exists bronze.users(
    user_id text,
    fname text,
    lname text,
    age text,
    gender text,
    occupation_id text,
    education_id text
);

create table if not exists bronze.occupations(
    occupation_id text,
    name text
);

create table if not exists bronze.education_levels(
    education_id text,
    name text
);

create table if not exists bronze.books(
    ISBN text,
    title text,
    author text,
    release_year text,
    publisher text
);

create table if not exists bronze.ratings(
    user_id text,
    ISBN text,
    rating text,
    timestamp text
);

truncate table 
bronze.users,
bronze.occupations,
bronze.education_levels,
bronze.books,
bronze.ratings;

\copy bronze.users from 'amazonbooks/users.csv' with (format csv, header true);
\copy bronze.occupations from 'amazonbooks/occupations.csv' with (format csv, header true);
\copy bronze.education_levels from 'amazonbooks/education_levels.csv' with (format csv, header true);
\copy bronze.books from 'amazonbooks/books.csv' with (format csv, header true);
\copy bronze.ratings (isbn, user_id, rating, timestamp) from 'amazonbooks/ratings.csv' with (format csv, header true);

commit;

