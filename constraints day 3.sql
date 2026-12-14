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
desc employee;
show create table employee;