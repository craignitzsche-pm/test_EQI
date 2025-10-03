-- raw data/landing zone dtaabse setup
create database RAW_DATA;
create schema RAW_DATA.Netsuite2;
create schema RAW_DATA.EPICOR;
drop schema RAW_DATA.PUBLIC;


-- dev database setup
create database DW_DEV;
create schema DW_DEV.STG;
create schema DW_DEV.INT;
create schema DW_DEV.EDW;
create schema DW_DEV.QC;
drop schema DW_DEV.PUBLIC;


-- admin databse setup
create database DB_ADMIN;
create schema DB_ADMIN.ETL;
create schema DB_ADMIN.SECURITY;


-- prod database setup
create database DW_PROD;
create schema DW_PROD.STG;
create schema DW_PROD.INT;
create schema DW_PROD.EDW;
create schema DW_PROD.QC;
drop schema DW_PROD.PUBLIC;

grant usage on database DW_PROD to role DBT_ROLE;
grant all privileges on all schemas in database DW_PROD to ROLE DBT_ROLE;

grant usage on database DW_DEV to role DBT_ROLE;
grant all privileges on all schemas in database DW_DEV to ROLE DBT_ROLE;

grant usage on all schemas in database raw_data to ROLE DBT_ROLE;
grant select on all tables in schema raw_data.epicor to ROLE DBT_ROLE;
grant select on all tables in schema raw_data.netsuite2 to ROLE DBT_ROLE;
grant select on future tables in schema raw_data.epicor to ROLE DBT_ROLE;
grant select on future tables in schema raw_data.netsuite2 to ROLE DBT_ROLE;

show grants to role DBT_ROLE;

create or replace table DW_DEV.EDW.TEst_part as 
select *
from RAW_DATA.EPICOR.PART