use mysqllearning10;

-- windows function => over() min, max, avg, count, sum, row_number, rank, dense_rank, ntile

SELECT *, min(staff_salary) over() as min_salary FROM staff_table;
SELECT staff_name, staff_role, min(staff_salary) over() as MIN_SALARY FROM staff_table;
SELECT *, min(staff_salary) over(partition by staff_role) as MIN_SALARY FROM staff_table;
SELECT *, sum(staff_salary) over(partition by staff_role) as SUM_OF_SALARY FROM staff_table;
SELECT *, count(*) over(partition by staff_role) as TOTAL_COUNT_OF_STAFFROll FROM staff_table;
SELECT *,count(*) over() as TOTAL_COUNT FROM staff_table;
SELECT *, avg(staff_salary) over(partition by staff_role) as AVERAGE_SALARY FROM staff_table;
SELECT *,count(*) over() from staff_table where staff_role="Developer"; -- this only see the count for seperate department windows function
SELECT *,min(staff_salary) over() as minimum_salary from staff_table where staff_role="Developer";
SELECT min(staff_salary) over() as minimum_salary, 
id, staff_id,staff_doj,staff_name,staff_salary,staff_role from staff_table where staff_role="Developer";


-- rank and dense_rank
SELECT *,rank() over (order by staff_salary) as staff_rank_salary from staff_table;
SELECT *,rank() over (order by staff_salary desc) as staff_rank_salary from staff_table;
SELECT *,rank() over(order by staff_doj) from staff_table;
SELECT *,rank() over (order by staff_name) from staff_table;

-- dense_rank
SELECT *,dense_rank() over(order by staff_salary) as staff_salary_rank from staff_table;

-- row_number
SELECT *,row_number() over(partition by staff_salary) as serial_number from staff_table;
SELECT row_number() over(order by staff_salary) as serial_number,
id,staff_id,staff_doj,staff_name,staff_salary,staff_role from staff_table;

-- ntile
SELECT *,ntile(3) over() from staff_table; -- it will split into mention in the example ntile()
SELECT *,ntile(3) over(partition by staff_role) as split_team from staff_table;
SELECT ntile(4) over (partition by staff_role) as split_team,
id,staff_id,staff_doj,staff_name,staff_salary,staff_role from staff_table;

-- lead and lag
select *,lead(staff_salary) over(order by staff_id) as lead_salary from staff_table; -- take the details from the below row
select *,lag(staff_salary) over(partition by staff_role order by staff_id) as lead_salary from staff_table; -- take the details from above row



# IN aggregation function
SELECT count(*),staff_role from staff_table where staff_role="Developer"; -- this is only see the count for seperate department in aggregation function
