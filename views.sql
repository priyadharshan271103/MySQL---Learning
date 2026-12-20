use mysqllearning10;
-- dql => view=>select=>aggreation function,windows function ,fliter and operator
-- create new
create  view secondhighsalary as 
(select * from staff_table order by staff_salary desc limit 2,1);
-- edit
create or replace  view secondhighsalary as  
(select * from staff_table order by staff_salary desc limit 2,10);
-- select view
select * from secondhighsalary;
 
-- find 
create view finddeveloper as select * from staff_table 
where staff_role="developer";
create or replace view finddeveloper as 
(select * from staff_table where staff_role="developer" order by staff_doj asc limit 2);
select * from finddeveloper;
drop view secondhighsalary;

create view `view staffrole developer` as (select * from staff_table where staff_role="developer");

create or replace view `view staffrole developer` as (select * from staff_table where staff_salary > 50000);

select * from `view staffrole developer`;

drop view `view staffrole developer`;