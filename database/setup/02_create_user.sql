
/*
Student: UMUTONIWASE Diane
Student ID: 29787
Group: I
Project: Public Water Fault Tracking System
File: 02_create_user.sql
*/

-- Create the project administrator
CREATE USER diane_admin
IDENTIFIED BY Diane
DEFAULT TABLESPACE waterfault_data
TEMPORARY TABLESPACE waterfault_temp;

-- Grant DBA privileges
GRANT DBA TO diane_admin;

-- Grant unlimited quota on project tablespaces
ALTER USER diane_admin QUOTA UNLIMITED ON waterfault_data;
ALTER USER diane_admin QUOTA UNLIMITED ON waterfault_idx;
