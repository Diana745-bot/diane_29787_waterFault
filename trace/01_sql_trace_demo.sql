
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Project: Public Water Fault Tracking System
-- Phase VI: SQL Trace Demonstration
-- =========================================================

-- Enable SQL Trace with wait and bind information
BEGIN
    DBMS_SESSION.SESSION_TRACE_ENABLE(
        waits => TRUE,
        binds => TRUE
    );
END;
/

-- Query 1: Count fault reports
SELECT COUNT(*) AS TOTAL_FAULT_REPORTS
FROM FAULT_REPORTS;

-- Query 2: Count water points
SELECT COUNT(*) AS TOTAL_WATER_POINTS
FROM WATER_POINTS;

-- Disable SQL Trace
BEGIN
    DBMS_SESSION.SESSION_TRACE_DISABLE;
END;
/

SELECT 'SQL TRACE DISABLED SUCCESSFULLY' AS TRACE_STATUS
FROM DUAL;
