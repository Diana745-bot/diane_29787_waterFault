
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: PL/SQL Package Body
-- File: 02_pkg_water_faults_body.sql
-- Description: Implements public package subprograms
--              and a private priority validation procedure.
-- =========================================================

CREATE OR REPLACE PACKAGE BODY PKG_WATER_FAULTS
AS
    -- Private procedure: not declared in the package specification
    PROCEDURE VALIDATE_PRIORITY (
        p_priority IN FAULT_REPORTS.PRIORITY_LEVEL%TYPE
    )
    IS
    BEGIN
        IF p_priority IS NULL
           OR p_priority NOT IN ('Low', 'Medium', 'High', 'Critical') THEN
            RAISE_APPLICATION_ERROR(
                -20080,
                'Invalid priority. Use Low, Medium, High, or Critical.'
            );
        END IF;
    END VALIDATE_PRIORITY;


    -- Public procedure: register a fault report
    PROCEDURE REGISTER_FAULT (
        p_water_point_id IN FAULT_REPORTS.WATER_POINT_ID%TYPE,
        p_reporter_id IN FAULT_REPORTS.REPORTER_ID%TYPE,
        p_fault_type_id IN FAULT_REPORTS.FAULT_TYPE_ID%TYPE,
        p_description IN FAULT_REPORTS.FAULT_DESCRIPTION%TYPE,
        p_priority IN FAULT_REPORTS.PRIORITY_LEVEL%TYPE,
        p_report_id OUT FAULT_REPORTS.FAULT_REPORT_ID%TYPE
    )
    IS
    BEGIN
        VALIDATE_PRIORITY(p_priority);

        PR_REGISTER_FAULT_REPORT(
            p_water_point_id,
            p_reporter_id,
            p_fault_type_id,
            p_description,
            p_priority,
            p_report_id
        );

        DBMS_OUTPUT.PUT_LINE(
            'Package registration completed. Report ID: ' || p_report_id
        );

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20081,
                'Package fault registration failed: ' || SQLERRM
            );
    END REGISTER_FAULT;


    -- Public function: count open fault reports
    FUNCTION COUNT_OPEN_FAULTS
    RETURN NUMBER
    IS
    BEGIN
        RETURN FN_GET_OPEN_FAULT_COUNT();

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20082,
                'Package open fault count failed: ' || SQLERRM
            );
    END COUNT_OPEN_FAULTS;

END PKG_WATER_FAULTS;
/
