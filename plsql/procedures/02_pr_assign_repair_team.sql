
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: PL/SQL Development
-- File: 02_pr_assign_repair_team.sql
-- Description: Assigns a maintenance team to a fault report.
-- =========================================================

CREATE OR REPLACE PROCEDURE PR_ASSIGN_REPAIR_TEAM (
    p_fault_report_id IN REPAIR_ASSIGNMENTS.FAULT_REPORT_ID%TYPE,
    p_team_id IN REPAIR_ASSIGNMENTS.TEAM_ID%TYPE,
    p_expected_date IN REPAIR_ASSIGNMENTS.EXPECTED_COMPLETION_DATE%TYPE,
    p_assignment_id OUT REPAIR_ASSIGNMENTS.ASSIGNMENT_ID%TYPE
)
AS
    v_count NUMBER;
    e_invalid_date EXCEPTION;
BEGIN
    IF p_expected_date IS NOT NULL
       AND TRUNC(p_expected_date) < TRUNC(SYSDATE) THEN
        RAISE e_invalid_date;
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM FAULT_REPORTS
    WHERE FAULT_REPORT_ID = p_fault_report_id;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'Fault report does not exist.');
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM MAINTENANCE_TEAMS
    WHERE TEAM_ID = p_team_id;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'Maintenance team does not exist.');
    END IF;

    p_assignment_id := SEQ_REPAIR_ASSIGNMENTS.NEXTVAL;

    INSERT INTO REPAIR_ASSIGNMENTS (
        ASSIGNMENT_ID,
        FAULT_REPORT_ID,
        TEAM_ID,
        ASSIGNMENT_DATE,
        EXPECTED_COMPLETION_DATE,
        ASSIGNMENT_STATUS
    )
    VALUES (
        p_assignment_id,
        p_fault_report_id,
        p_team_id,
        SYSDATE,
        p_expected_date,
        'Pending'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Repair team assigned successfully. Assignment ID: ' ||
        p_assignment_id
    );

EXCEPTION
    WHEN e_invalid_date THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Expected completion date cannot be in the past.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'Could not assign repair team: ' || SQLERRM
        );
END PR_ASSIGN_REPAIR_TEAM;
/
SET SERVEROUTPUT ON;

DECLARE
    v_assignment_id NUMBER;
BEGIN
    PR_ASSIGN_REPAIR_TEAM(
        p_fault_report_id => 1,
        p_team_id => 1,
        p_expected_date => SYSDATE + 5,
        p_assignment_id => v_assignment_id
    );

    DBMS_OUTPUT.PUT_LINE(
        'Generated Assignment ID: ' || v_assignment_id
    );

    COMMIT;
END;
/
SELECT *
FROM REPAIR_ASSIGNMENTS
WHERE FAULT_REPORT_ID = 1;
