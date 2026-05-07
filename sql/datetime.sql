use mydb;
select * from emp; 
select year(dojoin) as year ,month(dojoin) as month,day(dojoin) as day from emp;
select * from emp where year(DOJOIN)=2023;
select * from emp where month(dojoin)in (4,5,6);
select * from emp where day (dojoin)<=15;
select * from emp;
select empid,ename,dept,dojoin,adddate(dojoin,90)as trainingend from emp;
select empid,ename,dept,dojoin,adddate(dojoin,1)from emp;
select empid,ename,dept,dojoin,subdate(dojoin,2)as orientationdate from emp;
select upper('hello') from dual;
select current_date(),current_time(),now() from dual;
select * from emp;
select empid,ename,dept,desig,year(current_date())- year(dobirth)as age from emp;
select empid,ename,dojoin,
      year(current_date())-year(dobirth) as age,
      year(current_date())-year(dojoin) as exprience from emp having age <>18;
   select empid,ename,dojoin ,
   year(current_date())-year(dobirth) as age,
        year(current_date(),dojoin) as experience from emp;
      

# for oracle
select extract(year from dojoin),
	   extract(month from dojoin),
       extract( day from dojoin) from emp;
select empid,ename,dept,dojoin+interval'1' day from emp;
select empid,ename,dept,dojoin-interval'2' day as orintation from emp;       
# GMT- gteen means time zonn
# UTC- universal time coordinates


       