
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Procedure Testing
-- Test: PR_UPDATE_FAULT_STATUS
-- Description: Tests updating a fault report status.
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_old_status FAULT_REPORTS.REPORT_STATUS%TYPE;
    v_current_status FAULT_REPORTS.REPORT_STATUS%TYPE;
BEGIN
    PR_UPDATE_FAULT_STATUS(
        p_fault_report_id => 1,
        p_new_status      => 'Resolved',
        p_old_status      => v_old_status
    );

    SELECT REPORT_STATUS
    INTO v_current_status
    FROM FAULT_REPORTS
    WHERE FAULT_REPORT_ID = 1;

    DBMS_OUTPUT.PUT_LINE('Test passed.');
    DBMS_OUTPUT.PUT_LINE('Previous status: ' || v_old_status);
    DBMS_OUTPUT.PUT_LINE('New status: ' || v_current_status);

    ROLLBACK;

    DBMS_OUTPUT.PUT_LINE('Status change rolled back successfully.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
        RAISE;
END;
/
