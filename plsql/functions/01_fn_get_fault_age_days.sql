
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: PL/SQL Development
-- File: 01_fn_get_fault_age_days.sql
-- Description: Calculates the age of a reported water fault.
-- =========================================================

CREATE OR REPLACE FUNCTION FN_GET_FAULT_AGE_DAYS (
    p_fault_report_id IN FAULT_REPORTS.FAULT_REPORT_ID%TYPE
)
RETURN NUMBER
AS
    v_report_date FAULT_REPORTS.REPORT_DATE%TYPE;
    v_fault_age NUMBER;

    e_invalid_fault_id EXCEPTION;
BEGIN
    IF p_fault_report_id IS NULL THEN
        RAISE e_invalid_fault_id;
    END IF;

    SELECT REPORT_DATE
    INTO v_report_date
    FROM FAULT_REPORTS
    WHERE FAULT_REPORT_ID = p_fault_report_id;

    v_fault_age := TRUNC(SYSDATE) - TRUNC(v_report_date);

    RETURN v_fault_age;

EXCEPTION
    WHEN e_invalid_fault_id THEN
        RAISE_APPLICATION_ERROR(
            -20040,
            'Fault report ID cannot be NULL.'
        );

    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Fault report does not exist.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20042,
            'Could not calculate fault age: ' || SQLERRM
        );
END FN_GET_FAULT_AGE_DAYS;
/
