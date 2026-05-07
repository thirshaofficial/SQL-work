select * from blinkit;
select * from zomato;# eternal
select * from blinkit;
select customer_id,customer_name from blinkit;
 #except
   select customer_id,customer_name from zomato;
#except
 select customer_id,customer_name from blinkit;
  #intersect
  select customer_id,customer_name from zomato;

select sum(order_value) from blinkit;
select sum(order_value) from zomato;
 select count(order_id),sum(order_value)
  from blinkit;
select count(order_id),sum(order_value) from zomato;
 create view eternal as 
select * from blinkit;
 #Union
select* from zomato;
  #data agrication
  select * from eternal;
  select sum(order_value) from eternal;
  select * from eternal;
  select customer_id,sum(order_value) from eternal
        group by customer_id;
select customer_id,customer_name from zomato
   where month(order_date)=1 except select customer_id,customer_name from zomato
   where month(order_date)=2;
   select * from blinkit;
show tables;
select * from zomato; #eternal
# SET THORY - COMPARE GROUP OF VALUE
SELECT CUSTOMER_ID,CUSTOMER_NAME FROM BLINKIT 
EXCEPT 
SELECT CUSTOMER_ID,CUSTOMER_NAME FROM ZOMATO; # EXCEPT WILL FIND NON MATCHING DATA

SELECT * FROM ZOMATO;

SELECT CUSTOMER_ID,CUSTOMER_NAME FROM ZOMATO
EXCEPT
SELECT CUSTOMER_ID,CUSTOMER_NAME FROM BLINKIT;

SELECT CUSTOMER_ID,CUSTOMER_NAME FROM BLINKIT
INTERSECT
SELECT CUSTOMER_ID, CUSTOMER_NAME FROM ZOMATO;# INTERSECT FINDS THE COMEN DATA

SELECT SUM(ORDER_VALUE) FROM BLINKIT;
SELECT SUM(ORDER_VALUE) FROM ZOMATO;
SELECT COUNT(ORDER_ID),SUM(ORDER_VALUE) FROM BLINKIT;
SELECT COUNT(ORDER_ID),SUM(ORDER_VALUE) FROM ZOMATO;

SELECT * FROM BLINKIT
UNION
SELECT * FROM ZOMATO;

CREATE VIEW ETERNAL AS

   
   