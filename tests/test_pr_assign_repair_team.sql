
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: PL/SQL Development
-- File: 01_pr_register_fault_report.sql
-- Description: Registers a new water fault report.
-- =========================================================

CREATE OR REPLACE PROCEDURE PR_REGISTER_FAULT_REPORT (
    p_water_point_id IN FAULT_REPORTS.WATER_POINT_ID%TYPE,
    p_reporter_id IN FAULT_REPORTS.REPORTER_ID%TYPE,
    p_fault_type_id IN FAULT_REPORTS.FAULT_TYPE_ID%TYPE,
    p_description IN FAULT_REPORTS.FAULT_DESCRIPTION%TYPE,
    p_priority IN FAULT_REPORTS.PRIORITY_LEVEL%TYPE,
    p_report_id OUT FAULT_REPORTS.FAULT_REPORT_ID%TYPE
)
AS
    e_invalid_description EXCEPTION;
BEGIN
    IF p_description IS NULL OR TRIM(p_description) IS NULL THEN
        RAISE e_invalid_description;
    END IF;

    IF p_priority NOT IN ('Low', 'Medium', 'High', 'Critical') THEN
        RAISE_APPLICATION_ERROR(-20001, 'Invalid priority level.');
    END IF;

    p_report_id := SEQ_FAULT_REPORTS.NEXTVAL;

    INSERT INTO FAULT_REPORTS (
        FAULT_REPORT_ID,
        WATER_POINT_ID,
        REPORTER_ID,
        FAULT_TYPE_ID,
        REPORT_DATE,
        FAULT_DESCRIPTION,
        PRIORITY_LEVEL,
        REPORT_STATUS
    )
    VALUES (
        p_report_id,
        p_water_point_id,
        p_reporter_id,
        p_fault_type_id,
        SYSDATE,
        TRIM(p_description),
        p_priority,
        'Open'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Fault report registered successfully. ID: ' || p_report_id
    );

EXCEPTION
    WHEN e_invalid_description THEN
        RAISE_APPLICATION_ERROR(-20002, 'Fault description cannot be empty.');

    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20003, 'Duplicate fault report ID.');

    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20004, 'A referenced record was not found.');

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'Could not register fault report: ' || SQLERRM
        );
END PR_REGISTER_FAULT_REPORT;
/
