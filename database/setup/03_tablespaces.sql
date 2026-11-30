
/*
Student: UMUTONIWASE Diane
Student ID: 29787
Group: I
Project: Public Water Fault Tracking System
File: 03_tablespaces.sql
*/

-- Create the data tablespace (100 MB)
CREATE TABLESPACE waterfault_data
DATAFILE 'C:\APP\ORADATA\ORCL\I_29787_DIANE_WATERFAULT_DB\waterfault_data01.dbf'
SIZE 100M
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- Create the index tablespace (50 MB)
CREATE TABLESPACE waterfault_idx
DATAFILE 'C:\APP\ORADATA\ORCL\I_29787_DIANE_WATERFAULT_DB\waterfault_idx01.dbf'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Create the temporary tablespace (50 MB)
CREATE TEMPORARY TABLESPACE waterfault_temp
TEMPFILE 'C:\APP\ORADATA\ORCL\I_29787_DIANE_WATERFAULT_DB\waterfault_temp01.dbf'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Set default and temporary tablespaces for the administrator
ALTER USER diane_admin DEFAULT TABLESPACE waterfault_data;
ALTER USER diane_admin TEMPORARY TABLESPACE waterfault_temp;
