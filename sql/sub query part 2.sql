select avg(salary) from emp;


select empid,ename,dept,salary,
      salary - 23250 as deviation
      from emp;
 select empid,ename,dept,salary,
        salary - (select avg(salary) from emp) as deviation
        from emp;
 
 # empid,ename,dept,salary as percentage of total salary
 select sum(salary) from emp;
 select * from emp;
 select empid,ename,dept,salary,
           salary/(select sum(salary) from emp)* 100 as per_total
           from emp;# value/sum*100
           
# view ku pathula ipadi use pannala(inline views)
select * from(
select empid,ename,dept,salary,
         salary/30 as perday from emp) as tt
         where perday>400;
         
# common table expressions:cte         
with tt as (
   select empid,ename,dept,salary,salary/30 as perday
          from emp)
          select * from tt where  perday>400;
  
  
  with cte as (
   select empid,ename,dept,salary,salary/30 as perday
          from emp)
          select * from cte where  perday>400;

#empid,ename,dept,salary salary as % of total salary,employyees salary% greater than 20
with cte as(
select empid,ename,dept,salary,salary/
         (select sum(salary) from emp)*100 as per_sal
         from emp)
       select * from cte where per_sal>20;  


with cte as(
select empid,ename,dept,salary,salary/
         (select sum(salary) from emp)*100 as per_sal
         from emp)
       select * from cte where per_sal>10;
	
with cte as(
select empid,ename,dept,salary,salary-
         (select avg(salary) from emp) as deviation
         from emp)     
         select * from cte where deviation;
       
       
with cte as(
select empid,ename,dept,salary,salary/30 as perday
from emp)
      select empid,ename,dept,salary,perday,
      salary+perday*2 as with_overtime from cte;
      
with cte as(
select empid,ename,dept,salary,salary*12 as anual_salary
from emp)
      select * from cte where anual_salary>400000;
      
      
select * from emp;
 select empid,ename,dept,salary,
         salary-(select avg(salary) from emp) from emp;
         
select empid,ename,dept,salary,
         salary- avg(salary) over() as deviation from emp;
  
  #window function
select empid,ename,dept,salary,
         avg(salary) over() as average,
         salary- avg(salary) over() as deviation from emp;
         
select empid,ename,dept,salary,      
          sum(salary) over() from emp;
          
  # running totals        
 select empid,ename,dept,salary, 
           sum(salary) over(order by empid) from emp;
           
   select empid,ename,dept,salary, 
           sum(salary) over(order by dept) as total_salary from emp;  
           
select empid,ename,dept,salary, 
           sum(salary) over(partition by dept) from emp;  
           
select dept,sum(salary) from emp group by dept;           

select empid,ename,dept,salary, 
           max(salary) over(partition by dept) as deptmax_salary from emp;  
 
 with cte as(
select empid,ename,dept,salary, 
           max(salary) over(partition by dept) as deptmax_salary from emp)
           select * from cte  where salary=deptmax_salary;           
           
      select empid,ename,dept,salary, 
           min(salary) over(partition by dept) as deptmin_salary from emp;  
      
with cte as(
select empid,ename,dept,salary, 
           min(salary) over(partition by dept) as deptmin_salary from emp)
           select * from cte  where salary=deptmin_salary;   
           
           
select empid,ename,dept,salary,
         count(empid)  over (partition by dept) as empcount from emp;
 with cte as(             
select empid,ename,dept,salary,
         count(empid)  over (partition by dept) as empcount from emp)
         select * from cte where empcount=(select  max(empcount) from cte);
    
	