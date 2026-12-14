-- tcl(transaction control language) rollback savepoint commit

use mysqllearning10;
start transaction; -- tcl command will start
insert into studentfeedback(studentid,age) value (1,23);
savepoint insert1;
insert into studentfeedback(phoneno,clg) value(9999878777,"bhc");
savepoint insert2;
update studentfeedback set age=25 where phoneno=9999878777;
savepoint update1;
delete from studentfeedback where clg="bhc";
savepoint delete1;

rollback to insert2;

-- commit; (this will save permanently and this will run once the previous savepoint will not work)