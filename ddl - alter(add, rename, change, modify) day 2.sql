-- TABLE

use mysqllearning10;
create table product (
`product id` INT,
productname VARCHAR(100),
product_code CHAR(5),
productquantity INT,
price DOUBLE
);

-- see the description of the data types and column name on the table
show create table product;
desc product;

-- alter

alter table product add column company_name varchar(150); -- add last column
alter table product add column ex_date date after productname; -- add as per our specific requirement
alter table product add column package_date date first; -- add first column
-- alter rename table and column
-- table rename
-- rename table product to products;
-- column rename
alter table product rename column price to product_price;
alter table product rename column productquantity to product_quantity;
alter table product rename column productname to product_name;

-- modify=> datatype    change => column name and datatype
alter table product modify column `product id` bigint;
-- change column name and datatype
alter table product change column product_code Code varchar(100);

-- truncate erase all record
truncate studentfeedback;
delete from studentfeedback;

create table user(
student varchar(100)
);

-- drop
drop table user;
alter table product drop column ex_date;
