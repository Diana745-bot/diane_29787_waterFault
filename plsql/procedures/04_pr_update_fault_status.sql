
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: PL/SQL Development
-- File: 04_pr_update_fault_status.sql
-- Description: Updates the status of a fault report.
-- =========================================================

CREATE OR REPLACE PROCEDURE PR_UPDATE_FAULT_STATUS (
    p_fault_report_id IN FAULT_REPORTS.FAULT_REPORT_ID%TYPE,
    p_new_status IN FAULT_REPORTS.REPORT_STATUS%TYPE,
    p_old_status OUT FAULT_REPORTS.REPORT_STATUS%TYPE
)
AS
    v_current_status FAULT_REPORTS.REPORT_STATUS%TYPE;
BEGIN
    IF p_new_status NOT IN ('Open', 'In Progress', 'Resolved', 'Closed') THEN
        RAISE_APPLICATION_ERROR(-20030, 'Invalid fault report status.');
    END IF;

    SELECT REPORT_STATUS
    INTO v_current_status
    FROM FAULT_REPORTS
    WHERE FAULT_REPORT_ID = p_fault_report_id;

    p_old_status := v_current_status;

    UPDATE FAULT_REPORTS
    SET REPORT_STATUS = p_new_status
    WHERE FAULT_REPORT_ID = p_fault_report_id;

    DBMS_OUTPUT.PUT_LINE(
        'Fault report status changed from ' ||
        p_old_status || ' to ' || p_new_status
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20031, 'Fault report does not exist.');

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20032,
            'Could not update fault status: ' || SQLERRM
        );
END PR_UPDATE_FAULT_STATUS;
/
SELECT OBJECT_NAME, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'PR_UPDATE_FAULT_STATUS';

