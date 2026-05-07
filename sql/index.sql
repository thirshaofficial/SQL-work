use mydb;
select * from emp;#index table - to improve query performance
create index emp_empid on emp (empid);
create index emp_dept on emp(dept);
create index emp_empname_dept_loc on emp(ename,dept,location);#component index
show indexes from emp;
#(caedinality  inna uniqu valves)
#sql highest values tha  1st use pannum in cardinality
#primary key,fourien key make  as index
drop index emp_dept on emp;