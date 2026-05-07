#sub query inna qurry kulla innuoru query kudukurathu
use mydb;
select * from emp;
select max(salary) from emp;
select * from emp where salary=60000;

# sub query(qustion la data illana sub query tha use pannum )
#dynamic expresiom
 select * from emp 
          where salary=(select max(salary) from emp);
         
select * from emp;
select min(salary) from emp;
    select * from emp
        where salary=(select min(salary) from emp);
        
 select * from emp
      where salary>(select min(salary) from emp)
      and
      salary<(select max(salary) from emp);
      
select * from emp ;
select * from emp
 where dept=(select dept from emp where empid=105);

select * from emp
       where dept=(select * from emp where empid = 105);
   
 select dept from emp where empid=105;
 
  select sum(salary) from emp;# saclar query or single query
  
  select dept from emp;# more than value is call as vector query
  
  select dept,sum(salary) from emp group by dept; #tensor querey ytyhat mean more column andd more roes
  
  select * from emp
    where salary=(select max(salary) from emp);
 
  select * from einfo;
  select * from econ;
    select * from econ where type  regexp 'landline';
  select * from einfo where empid=105 or empid=109;
  select * from einfo where empid in (105,106);
  select * from einfo
        where empid in (select empid from econ # multiple value query pannum inna(in) use pnnum
                   where type regexp 'landline');
select * from emp 
     where salary=(select  max(salary)
	from emp where dept='sales');
 select * from emp
       where salary=(select max(salary)
        from emp where dept='it');
 
# correlated subquery (ithu use panna kudathu)
 select * from emp as a
  where salary=(select max(salary)
   from emp where dept=a.dept);
   
   
select dept,max(salary)  from emp group by dept;

select * from emp;
select dept,salary from emp;

select * from emp where dept='sales' and salary=15000;   
   select * from emp 
       where (dept,salary)=('salary',60000);
       
#tensor subqueries/multi column sub query       
select * from emp where (dept,salary) in (
     select dept,max(salary) from emp group by dept);  
   
   
 select * from blinkit; 
 select * from blinkit where order_value= (select  max(order_value) from blinkit);
 
 select * from blinkit where order_value>(select avg(order_value) from blinkit);
 
 
 