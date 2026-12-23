use mysqllearning10;

 -- two query => result sub query => update,select,delete
 select max(staff_salary) from staff_table;
 select min(staff_salary) from staff_table;
 select * from staff_table 
 where staff_salary>
 (select min(staff_salary) from staff_table) order by staff_salary asc  ;
 
 -- second join person
 select  min(staff_doj) from staff_table;
 
 
 select * from staff_table 
 where staff_doj >(select min(staff_doj) from staff_table) order by  staff_doj;
 
 --  2 to n =>id  
  select * from staff_table 
 where id>(select min(id) from staff_table) order by  id;
 
 
 -- first 3 min salary
 select * from staff_table order by staff_salary limit 3;
 
  select * from staff_table where staff_salary>
 (select min(staff_salary) from staff_table) order by staff_salary;
 
-- Find employees earning more than average salary
select * from staff_table 
where staff_salary>(select avg(staff_salary) from staff_table) ;
select avg(staff_salary) from staff_table;
select * from staff_table where staff_salary<(select avg(staff_salary) from staff_table) order by staff_salary desc;

-- update delete select =>two query =>subquery
set sql_safe_updates=0;

update staff_table set staff_doj = "2026-12-22" where staff_doj = 
(select min(staff_doj) from
(select staff_doj from staff_table) as MIN_DOJ);

select * from staff_table where staff_name = "uma";
select * from staff_table order by staff_doj limit 1;

-- update min salary
update staff_table set staff_salary = staff_salary + 1000 where staff_salary =
(select min(staff_salary) from 
(select staff_salary from staff_table) as min_salary);

select * from staff_table where staff_name = "bala";
select * from staff_table order by staff_salary asc limit 1;

-- update last joiner salary into 10000 increment 
update staff_table set staff_salary = staff_salary + 10000 where staff_doj =
(select max(staff_doj) from 
(select staff_doj from staff_table) as MAX_DOJ);

select * from staff_table order by staff_doj desc limit 1;
select * from staff_table where staff_name = "uma";

-- delete last inserted staff_id

delete from staff_table where staff_id = 
(select staff_id from
(select staff_id from staff_table order by staff_id desc limit 1) as Delete_the_lastrow);

select * from staff_table order by staff_id desc;

select * from staff_table where staff_salary >
(select avg(staff_salary) from staff_table);


-- union 
select "maximum salary" as salary_type, max(staff_salary) as salary from staff_table
union all
select "minimum salary" , min(staff_salary) from staff_table;


select max(staff_salary) as MAX_SALARY,min(staff_salary) as MIN_SALARY,avg(staff_salary) as AVG_SALARY from staff_table;
