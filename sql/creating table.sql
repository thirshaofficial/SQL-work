create table customer
      (custid numeric(3),cname varchar(30));
show tables;
select * from customer;
describe customer;
insert into customer values(101,'raja');
select * from customer;
insert into customer values(102,'ram');#position
select * from customer;
insert into customer values('raja',101);# ithu insert aagathu 
select * from customer;
alter table customer add column odate date;
 describe customer;
 insert into customer values (103,'kumar','2026-03-20');
 select * from customer;
 update customer set  odate='2025-10-10';#table level update
 update customer set odate='2026-03-02'
         where custid=101;#selective update
update emp set salary =200000 where  dept ='sales';#group update
alter table customer add column(pan char (10),oamount numeric(6,2));  
describe customer;
insert into customer(custid,cname ) value (104,'david');       
  select * from customer;
  describe customer;
  
  alter  table customer modify column cname varchar(20);
   describe customer;
   alter  table customer modify column cname varchar(2);
   select * from customer;
   alter table customer drop column pan;
   describe customer;
    alter table customer drop column cname;
select * from customer;
drop table customer;
delete from customer where custid=104;
delete from customer;
  drop table customer;
   select * from customer;
   
   
   CREATE TABLE CUSTOMER
(CUSTID NUMERIC(3),CNAME VARCHAR(30));
SHOW TABLES;
SELECT * FROM CUSTOMER;
DESCRIBE CUSTOMER;
INSERT INTO CUSTOMER VALUES(101,'RAJA');
   