-- constraints => PRIMARY KEY, FOREIGN KEY, DEFAULT, null or not null, unique key, check, auto_increment

use mysqllearning10;

create table employee(
emp_id int PRIMARY KEY auto_increment,
working_time varchar(50) default "not assign time",
phoneno bigint unique key,
emp_name varchar(50) not null,
age int check(18<=age)
);
-- constaints phone_unique unique key(working_time)

insert into employee(phoneno,emp_name,age) value(7339427623, "Dharshan", 19);
insert into employee (phoneno,emp_name,age,working_time) value(7904102041, "sriram", 25, "12:30 P.M");

-- desc and show
desc employee;
show create table employee;

-- alter and drop
-- modify = not null or null
alter table employee modify column emp_name varchar(100) null;

-- default
-- we use drop for the default
alter table employee alter column working_time drop default;
-- add modify
alter table employee modify column working_time varchar(50) default "not assigned";

-- alter check constrains
alter table employee drop constraint employee_chk_1;
-- alter add check
alter table employee add constraint check(18<=age);
alter table employee drop constraint employee_chk_1;
-- alter add check with constraint name
alter table employee add constraint age_new check(18<=age);
alter table employee drop constraint age_new;

-- unique key 
alter table employee drop index phonono;
alter table employee add constraint phonono unique key(phoneno);
alter table employee add constraint emp_unique unique key(emp_name);

-- auto increment remove and add
alter table employee modify column emp_id int null; -- 1st drop without null finally the show table show the not null then we use null
alter table employee modify column emp_id int auto_increment;

-- primary key drop and add
alter table employee drop primary key; -- remove
alter table employee add primary key(emp_id);  -- add

SELECT * FROM employee;