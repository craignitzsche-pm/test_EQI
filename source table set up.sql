--customers
create or replace table raw_data.epicor.customer
as
select *
from snowflake_sample_data.tpch_sf1.customer
;

create or replace table raw_data.netsuite2.customer
as
select *
from snowflake_sample_data.tpch_sf10.customer
;

--orders
create or replace table raw_data.epicor.orders
as
select *
from snowflake_sample_data.tpch_sf1.orders
;

create or replace table raw_data.netsuite2.orders
as
select *
from snowflake_sample_data.tpch_sf10.orders
;

--parts
create or replace table raw_data.epicor.part
as
select *
from snowflake_sample_data.tpch_sf1.part
;

create or replace table raw_data.netsuite2.part
as
select *
from snowflake_sample_data.tpch_sf10.part
;