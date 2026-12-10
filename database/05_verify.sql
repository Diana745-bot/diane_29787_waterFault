
/*
Student: UMUTONIWASE Diane
Student ID: 29787
Group: I
Project: Public Water Fault Tracking System
File: 05_verify.sql
Purpose: Verify database setup and configuration.
*/

-- 1. Verify current container
SHOW CON_NAME;

-- 2. Verify PDB status
SELECT NAME, OPEN_MODE
FROM V$PDBS
ORDER BY NAME;

-- 3. Verify administrator account
SELECT USERNAME, DEFAULT_TABLESPACE, TEMPORARY_TABLESPACE
FROM DBA_USERS
WHERE USERNAME = 'DIANE_ADMIN';

-- 4. Verify tablespaces
SELECT TABLESPACE_NAME, STATUS
FROM DBA_TABLESPACES
WHERE TABLESPACE_NAME IN (
    'WATERFAULT_DATA',
    'WATERFAULT_IDX',
    'WATERFAULT_TEMP'
)
ORDER BY TABLESPACE_NAME;

-- 5. Verify data and index tablespace quotas
SELECT TABLESPACE_NAME, MAX_BYTES
FROM DBA_TS_QUOTAS
WHERE USERNAME = 'DIANE_ADMIN'
ORDER BY TABLESPACE_NAME;

-- 6. Verify archive logging
ARCHIVE LOG LIST;

-- 7. Verify archive destination
SHOW PARAMETER log_archive_dest_1;
