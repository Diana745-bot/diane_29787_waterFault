
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Explicit Cursor and Bulk Processing
-- File: 05_pr_display_faults_bulk.sql
-- Description: Displays fault reports using BULK COLLECT.
-- =========================================================

CREATE OR REPLACE PROCEDURE PR_DISPLAY_FAULTS_BULK
AS
    -- Explicit cursor
    CURSOR c_faults IS
        SELECT FAULT_REPORT_ID,
               PRIORITY_LEVEL,
               REPORT_STATUS
        FROM FAULT_REPORTS
        ORDER BY FAULT_REPORT_ID;

    -- Collection for bulk processing
    TYPE t_faults IS TABLE OF c_faults%ROWTYPE;
    v_faults t_faults;

    v_total NUMBER := 0;

BEGIN
    OPEN c_faults;

    LOOP
        -- Fetch records in batches of 100
        FETCH c_faults
        BULK COLLECT INTO v_faults
        LIMIT 100;

        EXIT WHEN v_faults.COUNT = 0;

        -- Process each record in the batch
        FOR i IN 1 .. v_faults.COUNT LOOP
            DBMS_OUTPUT.PUT_LINE(
                'Report ID: ' || v_faults(i).FAULT_REPORT_ID ||
                ' | Priority: ' || v_faults(i).PRIORITY_LEVEL ||
                ' | Status: ' || v_faults(i).REPORT_STATUS
            );

            v_total := v_total + 1;
        END LOOP;
    END LOOP;

    CLOSE c_faults;

    DBMS_OUTPUT.PUT_LINE('Total fault reports processed: ' || v_total);

EXCEPTION
    WHEN OTHERS THEN
        IF c_faults%ISOPEN THEN
            CLOSE c_faults;
        END IF;

        RAISE_APPLICATION_ERROR(
            -20091,
            'Bulk fault report processing failed: ' || SQLERRM
        );
END PR_DISPLAY_FAULTS_BULK;
/
