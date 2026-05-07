#exporting data 
use mydb;
select empid, DEPT,salary from emp;
#SQL
# ONLINE TRANSACTION PROCESSING -OLTP
# ON LINE ANALAYTICAL PROCESSING-OLAP
show tables;
select* from plt;
select * from plt where brand  ='dell';# ithu selection process la varauthu 
									#if we want to select we have to use "where"
select * from plt where product_description='fhd'; 
select * from plt where product_description like '%fhd%';# 'like" use to search,patten search like
select * from plt where product_description like "%new%";
select * from plt where product_description like "new%";# only starts with new
select * from plt where product_description like "%new"; # ends with new
select * from plt where product_description like"%12gb%";
                                   
