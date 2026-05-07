select * from einfo;
select * from edept;
select * from ecity;
select * from econ;

#empid,ename,salary,deptment
#cartesan product
select einfo.empid,einfo.ename,einfo.salary,edept.deptname,
            einfo.deptid,edept.deptid
                from einfo join edept on einfo.deptid = edept.deptid;
                
 #empid,ename,salary,deptname
 select einfo.empid,einfo.ename,einfo.salary,edept.deptname
                from einfo
                join edept on einfo.deptid =  edept.deptid;
select * from einfo;
# empid,ename, desig,cityname                
select einfo.empid,einfo.ename,einfo.desig,ecity.city
            from einfo
            join ecity on einfo.cityid= ecity.cityid;
 select * from einfo  
        join ecity on einfo.cityid=ecity.cityid;
use sakila;
show tables;
select * from customer;
select* from address;
#empid,ename,salary,deptname,cityname
select einfo.empid,einfo.ename,einfo.salary,
      edept.deptname,ecity.city
      from einfo
      join edept on einfo.deptid=edept.deptid
      join ecity on einfo.cityid=ecity.cityid;
select a.empid,a.ename,a.salary,
      b.deptname,c.city
      from einfo as a
      join edept as b on a.deptid=b.deptid
      join ecity as c on a.cityid=c.cityid;# as illanalum work aagum 
      
      
 select a.empid,a.ename,a.salary,
      b.deptname,c.city
      from einfo as a
      join edept as b on a.deptid=b.deptid
      join ecity as c on a.cityid=c.cityid
      where a.salary >10000
      order by a.empid ;
 
 select * from einfo;
 select deptid,sum(salary) from einfo group by deptid;
 
 select edept.deptname,sum(einfo.salary)
         from einfo
         join edept on einfo.deptid=edept.deptid
         group by edept.deptname;
         
create view empall as    
select a.empid,a.ename,a.salary,b.deptname,c.city
      from einfo as a
      join edept as b on a.deptid=b.deptid
      join ecity as c on a.cityid=c.cityid
      where a.salary >10000
      order by a.empid ;
select * from empall;

use sakila;
select * from customer;
select * from address;
#customer_id,first_name,district,postal_code,phone
select customer.customer_id,customer.first_name,address.district,address.postal_code,address.phone
                    from customer
                    join address on customer.address_id=address.address_id;  



select * from film;
select * from  language;
# title,descripition,release_year,language
select film.title,film.description,film.release_year,language.name
        from film
        join language on film.language_id=language.language_id;
       
select * from film;
 select * from film where special_features like '%deleted scenes%' ;     
 select * from payment;  
 # customer_id,total amount
 select customer_id,sum(amount) from payment group by customer_id;
 select * from customer;
 select first_name,last_name,concat(first_name,last_name) as name from customer;
 select customer.customer_id,concat(first_name,last_name) as name,sum(amount) from customer 
                 join payment on customer.customer_id=payment.customer_id 
                 group by customer.customer_id ;
                 
           
 