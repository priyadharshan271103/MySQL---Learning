-- operator and filter and or xor
use mysqllearning10;

-- AND
select * from staff_table
where staff_name = "Arun" and staff_id = 1002;

-- OR
select * from staff_table
where staff_name="Arun" or staff_role="teacher";

-- XOR
select * from staff_table
where staff_id=1001 xor staff_role="Manager";

select * from staff_table where id=3 xor staff_name="Anand";

select * from staff_table where id=1 xor staff_name="Anand";

select * from staff_table where staff_name="Anand" xor staff_role="Developer";

select *  from staff_table where id=1 xor staff_role="Developer";

select * from staff_table where staff_name="Divya" xor staff_role="Developer";

select * from staff_table where staff_salary=42000 xor staff_name="Anand";

select * from staff_table where staff_name="Anand" and staff_role="Developer" or staff_id=1007 xor staff_salary=42000;

-- betweeen, in , not in =>multi data select

select * from staff_table where id in (1,2,3);
select * from staff_table where id=1 or id=2 or id=3;
select * from staff_table order by id limit 10;
select * from staff_table where id not in(1,2,3);
select * from staff_table where id!=1 and id!=2 and id!=3;

select * from staff_table where staff_salary between 50000 and 90000;

set sql_safe_updates=1;-- now in active mode we cant change anything if we want to change anything set as 1 to 0.
update staff_table set staff_salary = staff_salary + 5000 where staff_salary between 35000 and 45000;
select * from staff_table where staff_salary between 40000 and 50000;