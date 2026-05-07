use mydb;
show tables;
select * from emp;
select empid,ename,dept,salary,dojoin from emp;
select empid,ename,dept from emp;
select empid,ename,dept,upper(dept),lower(dept) from emp;
select empid,ename,dept,salary,dojoin,concat(substring(dojoin,9),
            substring(dojoin,5,4),substring(dojoin,1,4))as indian_date from emp;
select empid,ename,dept,salary,mobile from emp;
select empid,ename,dept,salary,concat(substring(mobile,1,2),'******',substring(mobile,9,2))
                     as mobile from emp;
select empid,ename,desig,replace(desig,'Executive','associative')from emp;
SELECT * from emp;
select empid,ename,desig,salary,salary*12,
          if(salary*12<=400000,'no incom tax',concat('10% tax:',( salary*12)*10/100))   as tax from emp;
 
        select empid,year(dojoin)as hiring_year,
             if(month(dojoin)in(4,5,6),ename,'')as first_quarter,
             if(month(dojoin)in(7,8,9),ename,'')as second_quarter,
             if(month(dojoin)in(10,11,12),ename,'')as third_quarter,
             if(month(dojoin)in(1,2,3),ename,'')as forth_quarter
             from emp;
 select empid,
		if(year(current_date())-year(dobirth) >=20 and 
            year(current_date())-year(dobirth)<=25,ename,'') as associates,
	    if(year(current_date())-year(dobirth)>=26 and 
            year(current_date())-year(dobirth)<=45,ename,'')as middle_level,
        if(year(current_date())-year(dobirth)>45,ename,'')as senior from emp;    
use world;
       select * from country;
       select  code,name,continent,region,indepyear  from country where
          indepyear is null ;
select code,name,continent,population          
         from country
         where continent='asia'order by  population desc;
select  code,name,continent,region,governmentform from country
              where continent='asia' and governmentform like'%republic%';			
       
 select  surfacearea from country where name='india';  
 select* from country;
 select *  from countrylanguage;
 select  country.code,country.name,country.continent,
                     countrylanguage.language,countrylanguage.isofficial,
                     countrylanguage.percentage
                     from country
                     join  countrylanguage on country.code=countrylanguage.countrycode
                     where  continent='asia';
                     
                     
                     
 
 

         
                