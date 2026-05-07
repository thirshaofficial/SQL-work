use mydb;
select * from einfo;
# inner join/equal join
select a.empid,a.ename,a.salary,
       b.city
       from einfo a 
       join ecity b on a.cityid=b.cityid;
# outer joins       
select a.empid,a.ename,a.salary,c.city
        from einfo a  
       left join ecity c on a.cityid=c.cityid;
       

    select a.empid,a.ename,a.salary,
        c.city
        from einfo a
        right join ecity c on a.cityid=c.cityid;
# full join not supported in mysql
#use left join union union right join        
select a.empid,a.ename,a.salary,c.city
	  from einfo a
      left join  ecity c on a.cityid=c.cityid
  union
select a.empid,a.ename,a.salary,c.city
	   from einfo a
       right join  ecity c on a.cityid=c.cityid;

select * from einfo;
#self joins( same data oru table la irutha self join pannum)       
select a.empid,a.ename,a.desig,
        b.ename as manager,b.empid
        from einfo a
        join einfo b on a.managerid=b.empid;