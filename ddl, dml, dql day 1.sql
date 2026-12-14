-- create

-- ddl->data definition language (create, drop, trancate, alter)

-- create database
create database mysqllearning10;
use mysqllearning10;
-- create table
create table studentfeedback(
studentid int,
age tinyint,
phoneno bigint,
clg varchar(50),
gender char(1),
dates date
);

-- dql command(Data Query Language)
SELECT * FROM studentfeedback;

-- dml (Data manupulation language)
insert into studentfeedback value(1,23,7339427623,"Bhc clg","M","2026-12-10");
insert into studentfeedback(studentid,age) value(2,25);
insert into studentfeedback values(3,30,9842820955,"CKCET","F","2026-11-27"),
								  (4,10,9849248788,"RGCET","M","2026-10-21");
insert into studentfeedback(studentid,age,clg,gender) 
                     values(5,12,"st","M"),
                           (6,13,"KK","F");
                           
-- delete
DELETE FROM studentfeedback where studentid=6;
                           
-- dml update
set sql_safe_updates=0; -- without primary key and unique key
update studentfeedback set phoneno=7904102041 where studentid=2;
update studentfeedback set clg="CKCET" where phoneno=7904102041;
-- update all

-- alter (ddl command)
alter table studentfeedback add primary key(studentid);

alter table studentfeedback drop primary key;

-- DQL command
SELECT *FROM studentfeedback where age=30;
SELECT * FROM studentfeedback