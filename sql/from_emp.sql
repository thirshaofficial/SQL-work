#s2
use mydb;
show tables;
select * from emp;
select empid,ename,dept,salary from emp;
select ename,dept,empid,salary  from emp;
select ename as employe_name,
        dept as department,salary
		from emp;# column alias
 select empid as employee_id,ename as employee_name ,salary
              from emp order by ename;
 select* from emp;
 select empid, ename, salary,2+2 from emp;# numeric expression
                                          # numeric operators :+-*/
 select empid, ename,salary,salary/30 from emp;# same expressiom it will applt for every column
 select empid ,ename,salary ,salary+1000 from emp;
 select  empid,ename,salary,salary/30+salary from emp;
 select empid,ename,salary,salary/30 as perday ,salary/30+salary  as withonedayasalary from emp;
 select empid,ename,salary,salary/30*2 as twoday,
                               salary/30*2+salary as withovertime
                               from emp;#salary+(salary/30)*2 
 select empid,ename,salary,salary*12  as anua_salary from emp;
 select* from emp;
 # relational operator : >< >= <= = <>
 select empid ,ename,dept,salary,10>3 from emp;#relational expression
 select empid,ename,dept,salary,salary=10000 from emp;
 select *from emp where salary=10000;# selection
 select *from emp where salary>15000 ;
 select * from emp where salary<15000;
 select ename,dept,salary from emp where salary <50000 order by dept; 
 select * from emp;   
 select *  from emp 
           where salary>10000 and  salary<50000;# and means no compermice,or means comparimise
select * from emp  where  salary>10000 or salary<50000;           
select * from emp;
 select * from emp where salary =10000 or salary =12000;
 select * from emp where dept='sales' and salary=12000;
 select * from emp where location ='chennai';
 select * from emp where type='r';
 select * from emp where location='chennai'and gender='m';
 select * from emp where dept='sales'or  dept='accounts';	# dept in ('sales','it')
 select * from emp where dept in ('sales','it');
 select * from emp;
 select * from emp where salary in ( 10000,12000,38000);
 select * from emp where dojoin ='2019-01-10';
 select * from emp where dojoin >='2023-01-01';
 select * from emp where dojoin >='2023-01-01' and  dojoin<='2023-12-31';
 select * from emp  where location  is null;# inclusion operator
 select * from emp where location is not null;# exculusion operator
 select * from emp where location not in (" bangalore",' chennai');
 			