
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: PL/SQL Development
-- File: 03_pr_record_repair_activity.sql
-- Description: Records repair activities.
-- =========================================================

CREATE OR REPLACE PROCEDURE PR_RECORD_REPAIR_ACTIVITY (
    p_assignment_id IN REPAIR_ACTIVITIES.ASSIGNMENT_ID%TYPE,
    p_description IN REPAIR_ACTIVITIES.ACTIVITY_DESCRIPTION%TYPE,
    p_activity_status IN OUT REPAIR_ACTIVITIES.ACTIVITY_STATUS%TYPE,
    p_remarks IN REPAIR_ACTIVITIES.REMARKS%TYPE,
    p_activity_id OUT REPAIR_ACTIVITIES.ACTIVITY_ID%TYPE
)
AS
    v_count NUMBER;
    e_invalid_description EXCEPTION;
BEGIN
    IF p_description IS NULL OR TRIM(p_description) IS NULL THEN
        RAISE e_invalid_description;
    END IF;

    IF p_activity_status NOT IN ('Pending', 'In Progress', 'Completed') THEN
        RAISE_APPLICATION_ERROR(-20020, 'Invalid activity status.');
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM REPAIR_ASSIGNMENTS
    WHERE ASSIGNMENT_ID = p_assignment_id;

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20021, 'Repair assignment does not exist.');
    END IF;

    p_activity_status := TRIM(p_activity_status);

    p_activity_id := SEQ_REPAIR_ACTIVITIES.NEXTVAL;

    INSERT INTO REPAIR_ACTIVITIES (
        ACTIVITY_ID,
        ASSIGNMENT_ID,
        ACTIVITY_DATE,
        ACTIVITY_DESCRIPTION,
        ACTIVITY_STATUS,
        REMARKS
    )
    VALUES (
        p_activity_id,
        p_assignment_id,
        SYSDATE,
        TRIM(p_description),
        p_activity_status,
        p_remarks
    );

    DBMS_OUTPUT.PUT_LINE(
        'Repair activity recorded. Activity ID: ' || p_activity_id
    );

EXCEPTION
    WHEN e_invalid_description THEN
        RAISE_APPLICATION_ERROR(-20022, 'Activity description cannot be empty.');

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20023,
            'Could not record repair activity: ' || SQLERRM
        );
END PR_RECORD_REPAIR_ACTIVITY;
/
SET SERVEROUTPUT ON;

DECLARE
    v_activity_id NUMBER;
    v_status VARCHAR2(30) := 'In Progress';
BEGIN
    PR_RECORD_REPAIR_ACTIVITY(
        p_assignment_id => 1,
        p_description => 'Inspect damaged water pipe',
        p_activity_status => v_status,
        p_remarks => 'Initial repair inspection',
        p_activity_id => v_activity_id
    );

    DBMS_OUTPUT.PUT_LINE('Activity ID: ' || v_activity_id);
    DBMS_OUTPUT.PUT_LINE('Returned status: ' || v_status);

    COMMIT;
END;
/
SELECT *
FROM REPAIR_ACTIVITIES
WHERE ASSIGNMENT_ID = 1;
