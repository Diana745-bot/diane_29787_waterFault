/*
Student: UMUTONIWASE Diane
Student ID: 29787
Group: I
Project: Public Water Fault Tracking System
File: 01_create_pdb.sql
*/

-- Create the project Pluggable Database
CREATE PLUGGABLE DATABASE i_29787_diane_waterfault_db
ADMIN USER diane_admin IDENTIFIED BY Diane
FILE_NAME_CONVERT = (
    'C:\APP\ORADATA\ORCL\PDBSEED\',
    'C:\APP\ORADATA\ORCL\I_29787_DIANE_WATERFAULT_DB\'
);

-- Open the PDB
ALTER PLUGGABLE DATABASE i_29787_diane_waterfault_db OPEN;

-- Save the PDB open state
ALTER PLUGGABLE DATABASE i_29787_diane_waterfault_db SAVE STATE;
