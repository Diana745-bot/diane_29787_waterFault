
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Procedure Testing
-- Test: PR_RECORD_REPAIR_ACTIVITY
-- Description: Tests recording a repair activity.
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_assignment_id NUMBER := 1;
    v_description REPAIR_ACTIVITIES.ACTIVITY_DESCRIPTION%TYPE;
    v_status REPAIR_ACTIVITIES.ACTIVITY_STATUS%TYPE;
    v_activity_id REPAIR_ACTIVITIES.ACTIVITY_ID%TYPE;
    v_input_status REPAIR_ACTIVITIES.ACTIVITY_STATUS%TYPE := 'In Progress';
BEGIN
    PR_RECORD_REPAIR_ACTIVITY(
        p_assignment_id    => v_assignment_id,
        p_description      => 'Test repair activity for Phase V',
        p_activity_status  => v_input_status,
        p_remarks          => 'Testing activity recording procedure',
        p_activity_id      => v_activity_id
    );

    SELECT ACTIVITY_DESCRIPTION, ACTIVITY_STATUS
    INTO v_description, v_status
    FROM REPAIR_ACTIVITIES
    WHERE ACTIVITY_ID = v_activity_id;

    DBMS_OUTPUT.PUT_LINE('Test passed.');
    DBMS_OUTPUT.PUT_LINE('Activity ID: ' || v_activity_id);
    DBMS_OUTPUT.PUT_LINE('Description: ' || v_description);
    DBMS_OUTPUT.PUT_LINE('Activity status: ' || v_status);
    DBMS_OUTPUT.PUT_LINE('IN OUT status returned: ' || v_input_status);

    ROLLBACK;

    DBMS_OUTPUT.PUT_LINE('Test activity rolled back successfully.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
        RAISE;
END;
/
