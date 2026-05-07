select * from emp;
# statistical functions
          #1) aggregate function,2) analytical function
 select sum(salary)  from emp;        
 select count(empid) from emp;
 select  max(salary) from emp;
 select * from emp where salary=60000;
 select min(salary)  from  emp;
 select * from emp where salary=10000;
 select avg(salary) from emp;
 select empid,ename,dept,salary,salary-23250  as deviation from emp;
 select count(location) from emp;
 select count(*) from emp;# total rows aa count pannuthu
 select count(distinct dept) from emp;# oru sample mattunm eduthukum 
 select dept from emp;
 select distinct dept from emp;
 
select distinct DOBIRTH from emp; 
 
 