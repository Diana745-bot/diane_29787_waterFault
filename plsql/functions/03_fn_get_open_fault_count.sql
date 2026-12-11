
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: PL/SQL Development
-- File: 03_fn_get_open_fault_count.sql
-- Description: Counts all open fault reports.
-- =========================================================

CREATE OR REPLACE FUNCTION FN_GET_OPEN_FAULT_COUNT
RETURN NUMBER
AS
    v_open_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_open_count
    FROM FAULT_REPORTS
    WHERE REPORT_STATUS = 'Open';

    RETURN v_open_count;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20060,
            'Could not count open fault reports: ' || SQLERRM
        );
END FN_GET_OPEN_FAULT_COUNT;
/
