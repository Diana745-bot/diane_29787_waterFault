
/*
Student: UMUTONIWASE Diane
Student ID: 29787
Group: I
Project: Public Water Fault Tracking System
File: 02_create_user.sql

Purpose: Configure the administrator created
during PDB creation.
*/

-- Grant DBA privileges
GRANT DBA TO diane_admin;

-- Configure default and temporary tablespaces
ALTER USER diane_admin DEFAULT TABLESPACE waterfault_data;
ALTER USER diane_admin TEMPORARY TABLESPACE waterfault_temp;

-- Grant unlimited quota on project tablespaces
ALTER USER diane_admin QUOTA UNLIMITED ON waterfault_data;
ALTER USER diane_admin QUOTA UNLIMITED ON waterfault_idx;
