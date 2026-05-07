create table yearsales (repid int,quarter int,qtrsales numeric(10,2));
insert into yearsales values(101,1,200000),(102,1,30000),(103,1,25000);
insert into yearsales values(101,2,250000),(102,2,70000),(103,2,15000);
insert into yearsales values(101,3,245000),(102,3,29000),(103,3,40000);
insert into yearsales values(101,4,265000),(102,4,56000),(103,4,32000);

select * from yearsales order by repid;  

select repid,quarter,qtrsales,
         lag(qtrsales) over( partition by  repid order by repid) 
         from yearsales;# order kandipa pannum
         
 select repid,quarter,qtrsales,prevqtsqtesales-preqts as progress
       from cte;
 with cte as (   
 select repid,quarter,qtrsales,
         lag(qtrsales) over( partition by  repid order by repid)  as prevqtr
         from yearsales)
         
 select repid,quarter,qtrsales,prevqtr,qtrsales-prevqtr as progress
       from cte;
       
select empid,ename,dept,salary,
    row_number() over(order by salary) from emp;       
         
         