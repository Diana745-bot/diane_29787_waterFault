
-- =========================================================
-- Phase VI: Read-Only Role Security Test
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- =========================================================

-- Run these queries while connected as WATER_VIEWER_TEST.

-- 1. Verify current user
SELECT USER FROM DUAL;

-- 2. Verify active role
SELECT ROLE FROM SESSION_ROLES;

-- 3. Verify SELECT access to fault reports
SELECT COUNT(*) AS VISIBLE_FAULT_REPORTS
FROM DIANE_ADMIN.FAULT_REPORTS;

-- 4. Verify SELECT access to water points
SELECT COUNT(*) AS VISIBLE_WATER_POINTS
FROM DIANE_ADMIN.WATER_POINTS;

-- 5. UPDATE test (expected ORA-01031)
-- Run separately to demonstrate denied modification.
-- UPDATE DIANE_ADMIN.FAULT_REPORTS
-- SET REPORT_STATUS = REPORT_STATUS
-- WHERE FAULT_REPORT_ID = 1;
