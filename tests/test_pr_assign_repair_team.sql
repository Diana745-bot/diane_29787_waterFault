
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Procedure Testing
-- Test: PR_ASSIGN_REPAIR_TEAM
-- Description: Tests assigning a maintenance team.
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_assignment_id REPAIR_ASSIGNMENTS.ASSIGNMENT_ID%TYPE;
    v_status REPAIR_ASSIGNMENTS.ASSIGNMENT_STATUS%TYPE;
BEGIN
    PR_ASSIGN_REPAIR_TEAM(
        p_fault_report_id => 1,
        p_team_id         => 1,
        p_expected_date   => SYSDATE + 5,
        p_assignment_id   => v_assignment_id
    );

    SELECT ASSIGNMENT_STATUS
    INTO v_status
    FROM REPAIR_ASSIGNMENTS
    WHERE ASSIGNMENT_ID = v_assignment_id;

    DBMS_OUTPUT.PUT_LINE('Test passed.');
    DBMS_OUTPUT.PUT_LINE('Assignment ID: ' || v_assignment_id);
    DBMS_OUTPUT.PUT_LINE('Assignment status: ' || v_status);

    ROLLBACK;

    DBMS_OUTPUT.PUT_LINE('Test assignment rolled back successfully.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
        RAISE;
END;
/
