-- DCL (Data Control Language)
 
 use mysqllearning10;
 
 GRANT SELECT ON studentfeedback to "sqlclient";
 
 GRANT UPDATE, DELETE ON studentfeedback to "sqlclient";
 
 REVOKE UPDATE  ON studentfeedback from "sqlclient";