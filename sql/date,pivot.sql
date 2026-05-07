use mydb;
select empid,ename,dept,salary,salary+1000 
                          as allowance from emp;
select empid,ename,dept,gender,salary,
                         if ( gender='f',salary+1000,salary+1500) 
                         as allowance from emp;
select empid,ename,dept,salary,
                       if (gender='f','femal','male') as gender from emp;
 select * from emp;
 select empid,ename, if(type='r','regular',
                           if(type='c','contract',
                             if(type='i','intern','temporary')))  as jobtype from emp;
 select empid,ename,dept,if (type='r','permanent','temporary') 
                             as resource_type from emp; 
                             
                             #(or)
                             
select empid,ename,dept,type,
          case                             
               when type='r'then 'regular'
               when type='c'then 'contract'
               when type='i'then 'intern'
               when type='t'then 'temporary'
               end as jobtype from emp;
select empid,ename,dept,gender,
  case
               when gender='f' then 'female'
                 else 'male' end as gtype from emp; # case method is portable it will work innu every platform
                 
#custom ordering or custom sorting
                 select * from emp order by dept;
select * from emp order by 
    case
         when dept='it' then 1
         when dept='accounts' then 2
         when dept='sales' then 3
         end;
          # label ordring label is in 1
          
select * from emp order by length(ename);   
select* from emp order by substr(ename,1,3);
select * from emp;
select* from emp order by  substring(ename,instr(ename,''));              
  # data shapping  (pivot,unpivot and transverse)           
select empid,
             if( dept='sales',ename,'')as sales,
             if(dept='accounts',ename,'') as accounts,
             if(dept='if',ename,'')as it 
             from emp;
 select * from emp;
 
 select empid,gender ,
                 if (gender='m',ename,'') as male,
                 if (gender='f',ename,'')as female
                 from emp;
select empid, dojoin,year(dojoin)as hiring_year,
             if(month(dojoin)in(4,5,6),ename,'')as first_quarter,
             if(month(dojoin)in(7,8,9),ename,'')as second_quarter,
             if(month(dojoin)in(10,11,12),ename,'')as third_quarter,
             if(month(dojoin)in(1,2,3),ename,'')as forth_quarter
             from emp;
 select empid,dobirth,
		if(year(current_date())-year(dobirth) >=20 and 
            year(current_date())-year(dobirth)<=25,ename,'') as associates,
	    if(year(current_date())-year(dobirth)>=26 and 
            year(current_date())-year(dobirth)<=45,ename,'')as middle_level,
        if(year(current_date())-year(dobirth)>45,ename,'')as senior from emp;
 
# one_hot encoding
select empid,gender,
         if(gender='m',1,0)as male,
         if(gender='f',1,0)as female
         from emp;
 select * from emp;
 select empid,ename,dept,
           if(dept='sales',1,0) as sales ,
           if(dept='accounts',1,0)as accounts,
           if(dept='it',1,0) as it from emp;
           
 # data merging using concat          
   select * from emp;
   select concat(ename,',',dept) from emp;
  select dept,location, concat(dept,'',location) from emp;
  select concat(dept,',',location) as dept,location from emp;
  select dept,location,
              concat(dept,',',if(location is null , 'NA',location)) from emp;
  select null+1,null-1,null*1 from emp;
  SELECT location,if(location is null,'NA',location) from emp;
  select location,coalesce(location,'NA') from emp;