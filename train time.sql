select * from trains;
select date(departure),time(departure)from trains;
select hour(departure),minute(departure),second(departure)from trains;
select * from trains;
select * from trains where hour(departure)<=12;
select * from trains where day(departure)<7;
select * from trains where day(departure) between 10 and 20;
select * from trains;
select trainid,trainsname,departure,datediff(arrival,departure)as journey_time from trains;
select trainid,trainsname,departure,timediff(arrival,departure)as journey_time from trains;
select * from trains;
select trainid,trainsname,departure,arrival, addtime(arrival,'2:0') as expected_time from trains;
select trainid,trainsname,departure,arrival,addtime(arrival,'00:30') as expected_time from trains;
select trainid,trainsname,departure,arrival,subtime( arrival,'1:00') as expected_time from trains;
select trainid,trainsname,departure,arrival,arrival+interval'2' hour as expected_time from trains;
select trainid,trainsname,departure,arrival,arrival-interval'3' hour as expected_time from trains;
select * from trains;
select trainid,trainsname,departure,arrival,arrival+interval '5:30'hour as arrival_ist from trains;#indian standard time
#study internaltion time  zone 