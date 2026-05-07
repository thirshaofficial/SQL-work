#analytical function(data order la irutha tha oluga vela saium)
use mydb;
select  * from emp;
select  empid,ename,dept,salary,
      rank() over(order by empid) from emp;
      
select  empid,ename,dept,salary,
      rank() over(order by salary) from emp;
      
select  empid,ename,dept,salary,
      dense_rank() over(order by salary) from emp;
      
select  empid,ename,dept,salary,
      dense_rank() over(order by salary desc) as salrank from emp; 
      
      #nth solution(nth qustion keta rank pannum)
with cte as(  
      select  empid,ename,dept,salary,
      dense_rank() over(order by salary desc) as salrank from emp)
      select * from cte where salrank=1; 
      
with cte as(  
      select  empid,ename,dept,salary,
      dense_rank() over(order by salary desc) as salrank from emp)
      select * from cte where salrank=2;
      
with cte as(  
      select  empid,ename,dept,salary,
      dense_rank() over(order by salary desc) as salrank from emp)
      select * from cte where salrank in (1,2,3);  
          #or
          #top n
with cte as(  
      select  empid,ename,dept,salary,
      dense_rank() over(order by salary desc) as salrank from emp)
      select * from cte where salrank <=3; 
     
     with cte as(  
      select  empid,ename,dept,salary,
      dense_rank() over(order by salary ) as salrank from emp)
      select * from cte where salrank <=3; 

with cte as(  
      select  empid,ename,dept,salary,
      dense_rank() over(order by salary desc) as salrank from emp)
      select * from cte where salrank>=(select max(salrank)-2 from cte);
      
      

