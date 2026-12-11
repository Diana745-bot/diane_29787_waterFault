
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase VI: Audit Logging
-- File: 06_pr_log_audit.sql
-- Description: Records allowed and denied database actions.
-- =========================================================

CREATE OR REPLACE PROCEDURE PR_LOG_AUDIT (
    p_table_name       IN VARCHAR2,
    p_operation_type   IN VARCHAR2,
    p_operation_result IN VARCHAR2,
    p_result_message  IN VARCHAR2 DEFAULT NULL
)
AS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO AUDIT_LOG (
        DATABASE_USER,
        ATTEMPT_DATE,
        TABLE_NAME,
        OPERATION_TYPE,
        OPERATION_RESULT,
        RESULT_MESSAGE
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        UPPER(p_table_name),
        UPPER(p_operation_type),
        UPPER(p_operation_result),
        p_result_message
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END PR_LOG_AUDIT;
/
