-- SQL to check activity in a database
select 
pid,
datname as db,
substr(usename,1,16) as usename,
client_addr,
wait_event_type,
wait_event,
state,
state_change,
age(clock_timestamp(),state_change) as state_age,
query_start,
xact_start,
age(clock_timestamp(), xact_start) as xage,
-- substr(query,1,70)
query
from pg_stat_activity
where
state <> 'idle'
-- substr(usename,1,16)='v-approle-pins-l'
-- usename not in ('replicator','debezium')
-- AND usename = 'enova_etl'
-- and wait_event_type not in ('IO','IPC')
-- and datname='application'
-- xact_start is not null
-- and usename not in ('debezium','streamer','cnuapp','logical')
-- order by xact_start
-- order by state_age
-- order by xage desc
order by state
-- \g Lock.txt
;

select count(*), 
        usename, 
        datname, 
          state,  
    client_addr
  from pg_stat_activity where state <>'idle' 
  group by usename, 
           datname, 
          state,  
       client_addr
;
