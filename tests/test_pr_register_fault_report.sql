
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Procedure Testing
-- Test: PR_REGISTER_FAULT_REPORT
-- Description: Tests registering a new fault report.
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_report_id FAULT_REPORTS.FAULT_REPORT_ID%TYPE;
    v_description FAULT_REPORTS.FAULT_DESCRIPTION%TYPE;
    v_priority FAULT_REPORTS.PRIORITY_LEVEL%TYPE;
    v_status FAULT_REPORTS.REPORT_STATUS%TYPE;
BEGIN
    PR_REGISTER_FAULT_REPORT(
        p_water_point_id => 1150,
        p_reporter_id    => 1,
        p_fault_type_id  => 1,
        p_description    => 'Test water leakage for Phase V',
        p_priority       => 'High',
        p_report_id      => v_report_id
    );

    SELECT FAULT_DESCRIPTION, PRIORITY_LEVEL, REPORT_STATUS
    INTO v_description, v_priority, v_status
    FROM FAULT_REPORTS
    WHERE FAULT_REPORT_ID = v_report_id;

    DBMS_OUTPUT.PUT_LINE('Test passed.');
    DBMS_OUTPUT.PUT_LINE('Generated report ID: ' || v_report_id);
    DBMS_OUTPUT.PUT_LINE('Description: ' || v_description);
    DBMS_OUTPUT.PUT_LINE('Priority: ' || v_priority);
    DBMS_OUTPUT.PUT_LINE('Status: ' || v_status);

    ROLLBACK;

    DBMS_OUTPUT.PUT_LINE('Test record rolled back successfully.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
        RAISE;
END;
/
