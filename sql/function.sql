use mydb;
select * from emp ;
select ename,upper(ename) from emp; # this changes is call transeormation
  # upper aa function innu consider pannuom 
  # function name ,one function will do only one work
  # inputs-arguments,answer la nama return valavu function innu solluvom
  select * from emp;
  select ename ,upper(ename),lower(ename) from emp; # proper case or tittle case  
  select ename,length(ename)from emp;# finding the length of the name
  select * from emp where length(ename)<20;
  select * from emp where length(mobile)=10;
  select * from emp where length(mobile)>10 or length(mobile)<10;
  select  empid, ename,concat(empid,ename)from emp;# for merge 2 data we have to use (concat) function
  select empid,ename,concat(empid,',',ename)from emp;
  select concat(empid,',',ename,',',dept,',',desig)from emp;
  select concat_ws(',',empid,ename,dept,desig,dojoin,dobirth)from emp;# ws with seperster
  select ename,substring(ename,1,3) from emp;
  select ename,substring(ename,3)from emp;
  select ename,substring(ename,-5)from emp;
  select * from emp;
  select ename,substring(ename,1,7)from emp;
  select ename,instr(ename,' ')from emp;
  select ename,instr(ename,'a')from emp;
  select ename ,substring(ename,1,instr(ename,' ')) as first_name from emp;
  select ename ,substring(ename,instr(ename,' ')) as fathers_name from emp;
  select ename ,substring(ename,1,instr(ename,' '))  as first_name,
				substring(ename,instr(ename,' '))as fathers_name from emp;
  select ename ,substring(ename,1,instr( ename,' ')-1) as first_NAME,
                trim(substring(ename,instr(ename,' '))) as fathers_name from emp;
                
  select ename,dojoin,replace(dojoin,'-','/')from emp;   
  select * from emp;
     #2019-01-10-----> 10-01-2019
     # sales--->Sales
     