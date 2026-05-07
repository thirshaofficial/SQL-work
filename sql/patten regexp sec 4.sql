use mydb;
select * from plt;
select *from plt where processor  like '%12th%';
select * from plt where processor like '%1_th%';#1 _ after tha 1 everything will come 
select * from plt where PROCESSOR like "%7_th%";
select * from emp;
select * from emp where dojoin like '2023%';
select * from emp where desig like '%executive';
select * from emp where ename like 'a%';
select * from emp where ename like 'a%' or ename like 'n%' ;
select * from emp where (ename like 'a%' or ename  like 'n%') and location ='bangalore';
     # 1st prority  will be inside tha () and and will work,or, and will not work in same sentemce
select * from emp where mobile like '9%';     
select * from plt;
#regularexpresion
select * from plt where PRODUCT_DESCRIPTION regexp 'fhd';
select * from plt where product_description regexp '^new';# start with new # ^ purity
select * from plt where PRODUCT_DESCRIPTION regexp 'new$';# end with new
select * from plt;
select * from plt where processor  regexp '1.th';# single position any text 
select * from emp where  dojoin regexp '^2023';
select * from emp where ename regexp '^a';
select * from emp where ename regexp'^a|^n';# | this works as or 
select * from emp where ename regexp '^[ans]';
select * from emp where dojoin regexp '-06-|-07-';
use world;
show tables;
select * from country;
select * from emp;
select * from emp where dojoin 