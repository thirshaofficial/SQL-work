#summery inna total pannurathu
select * from emp;
 select sum(salary)from emp;
 select sum(salary) from emp where dept='sales';
 select sum(salary)from emp where dept='accounts';
 select sum(salary) from emp where dept='it';
 select count(dept) from emp where dept='sales';
 
  select dept,sum(salary) from emp group by dept;
  select dept, count(empid) from emp group by dept;
  select dept,sum(salary) from emp group by dept with rollup;
  select gender ,sum(salary) from emp group by gender;
  select ename,sum(salary) from emp;
  select ename,empid from emp;
  select dept,sum(salary)from emp group by dept;
  select year (dojoin) as year,count(empid) as empid  from emp  
                       group by year(dojoin);
  select dept, max(salary) from emp group by dept;
  select dept,count(empid) as empcount from emp group by dept;
  select dept,sum(salary) from emp group by dept;
  select dept,gender,sum(salary) from emp
            group by dept,gender order by dept;
  select dept,gender,sum(salary) from emp
           group by dept,gender  with rollup;
 select if(dept is null,'total',dept)as dept,
        if(gender is null,'total',gender)as gender ,sum(salary)
        from emp group by dept,gender with rollup; 
              
  select dept,sum(salary) from emp group by dept
          having dept in('it','sales');
 select empid,ename,salary,salary/30 as perday
                from emp having perday>500;
  select  dept,sum(salary) from emp
               where dept in ('it','sales') group by dept;
  
  select dept,sum(salary) as salexp from emp
      group by dept having salexp<100000;# HAVING CALCULATER VALAVU THA USE PANNANUM
 select * from emp;     
select  gender,if(dept='sales',salary,0)as sales,
			  if(dept='accounts',salary,0) as accounts,
              if(dept='it',salary,0) as it
              from emp;
select  gender,sum(if(dept='sales',salary,0))as sales,
			  sum(if(dept='accounts',salary,0)) as accounts,
              sum(if(dept='it',salary,0)) as it
              from emp group by gender;
select empid,ename,dept,salary,
         salary/30 as perday,
         salary*12 as annualpay,
         datediff(current_date(),dobirth)/365.25 as age,
         datediff(current_date(),dojoin)/365.25 as experience,
         if(type='r','regular','temporary') as job_type from emp; 
select empid,ename,dept,salary,
         round(salary/30,2)as perday,
         round(salary*12,0) as annualpay,
         datediff(current_date(),dobirth)/365.25 as age,
         datediff(current_date(),dojoin)/365.25 as experience,
         if(type='r','regular','temporary') as job_type from emp;#feature enginerring
         
         
 create view empfe   as      
 select empid,ename,dept,salary,
         round(salary/30,2)as perday,
         round(salary*12,0) as annualpay,
         datediff(current_date(),dobirth)/365.25 as age,
         datediff(current_date(),dojoin)/365.25 as experience,
         if(type='r','regular','temporary') as job_type from emp;#feature enginerring
   select * from empfe; # view  table aa ame aa treatpannum 
   
   select * from empfe where age <30;
    select * from empfe   where job_type='temporary';
    
     select job_type,count(empid) from empfe group by job_type;
     
	create view empsales as
select * from emp where dept='sales';
select * from empsales;


	alter view empsales as
select empid,ename,dept,gender,location,type,mobile
          from emp where   dept='sales';
          
   select * from empsales; 
   
    drop view empsales;# delect the view
    
	use mydb;
    select * from plt;
    select *from plt where resolution like '%1_0%';
describe plt;
select * from plt where brand regexp'^.{4}$';





select extract(month from order_date),count(order_id) from blinkit
       group by extract(month from order_date);
       
       
       


    