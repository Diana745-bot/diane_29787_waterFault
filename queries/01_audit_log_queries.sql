
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Project: Public Water Fault Tracking System
-- Phase VI: Audit Log Review Queries
-- =========================================================

-- 1. Display all audit records
SELECT
    AUDIT_ID,
    DATABASE_USER,
    ATTEMPT_DATE,
    TABLE_NAME,
    OPERATION_TYPE,
    OPERATION_RESULT,
    RESULT_MESSAGE
FROM AUDIT_LOG
ORDER BY AUDIT_ID;

-- 2. Count allowed and denied operations
SELECT
    OPERATION_RESULT,
    COUNT(*) AS TOTAL_ATTEMPTS
FROM AUDIT_LOG
GROUP BY OPERATION_RESULT
ORDER BY OPERATION_RESULT;

-- 3. Count operations by table and operation type
SELECT
    TABLE_NAME,
    OPERATION_TYPE,
    COUNT(*) AS TOTAL_ATTEMPTS
FROM AUDIT_LOG
GROUP BY TABLE_NAME, OPERATION_TYPE
ORDER BY TABLE_NAME, OPERATION_TYPE;

-- 4. Display only denied operations
SELECT
    AUDIT_ID,
    DATABASE_USER,
    ATTEMPT_DATE,
    TABLE_NAME,
    OPERATION_TYPE,
    RESULT_MESSAGE
FROM AUDIT_LOG
WHERE OPERATION_RESULT = 'DENIED'
ORDER BY ATTEMPT_DATE DESC;
