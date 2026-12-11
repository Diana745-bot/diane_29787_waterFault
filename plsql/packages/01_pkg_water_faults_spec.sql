
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: PL/SQL Package Specification
-- File: 01_pkg_water_faults_spec.sql
-- Description: Declares public package subprograms.
-- =========================================================

CREATE OR REPLACE PACKAGE PKG_WATER_FAULTS
AS
    -- Public procedure to register a fault report
    PROCEDURE REGISTER_FAULT (
        p_water_point_id IN FAULT_REPORTS.WATER_POINT_ID%TYPE,
        p_reporter_id IN FAULT_REPORTS.REPORTER_ID%TYPE,
        p_fault_type_id IN FAULT_REPORTS.FAULT_TYPE_ID%TYPE,
        p_description IN FAULT_REPORTS.FAULT_DESCRIPTION%TYPE,
        p_priority IN FAULT_REPORTS.PRIORITY_LEVEL%TYPE,
        p_report_id OUT FAULT_REPORTS.FAULT_REPORT_ID%TYPE
    );

    -- Public function to count open fault reports
    FUNCTION COUNT_OPEN_FAULTS
    RETURN NUMBER;

END PKG_WATER_FAULTS;
/
