
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Transaction Control Testing
-- File: test_phase5_transactions.sql
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_original_status FAULT_REPORTS.REPORT_STATUS%TYPE;
    v_test_status FAULT_REPORTS.REPORT_STATUS%TYPE;
BEGIN
    -- Save the original status
    SELECT REPORT_STATUS
    INTO v_original_status
    FROM FAULT_REPORTS
    WHERE FAULT_REPORT_ID = 1;

    DBMS_OUTPUT.PUT_LINE(
        'Original status: ' || v_original_status
    );

    -- Create a savepoint
    SAVEPOINT before_status_change;

    -- Make a temporary change
    UPDATE FAULT_REPORTS
    SET REPORT_STATUS = 'Resolved'
    WHERE FAULT_REPORT_ID = 1;

    SELECT REPORT_STATUS
    INTO v_test_status
    FROM FAULT_REPORTS
    WHERE FAULT_REPORT_ID = 1;

    DBMS_OUTPUT.PUT_LINE(
        'Status after update: ' || v_test_status
    );

    -- Undo the temporary change
    ROLLBACK TO before_status_change;

    SELECT REPORT_STATUS
    INTO v_test_status
    FROM FAULT_REPORTS
    WHERE FAULT_REPORT_ID = 1;

    DBMS_OUTPUT.PUT_LINE(
        'Status after rollback: ' || v_test_status
    );

    IF v_test_status = v_original_status THEN
        DBMS_OUTPUT.PUT_LINE(
            'SAVEPOINT AND ROLLBACK TEST PASSED.'
        );
    ELSE
        RAISE_APPLICATION_ERROR(
            -20100,
            'Rollback did not restore the original status.'
        );
    END IF;

    -- Demonstrate a failed transaction with no partial changes.
    -- This deliberately attempts an invalid status.
    BEGIN
        SAVEPOINT before_invalid_update;

        UPDATE FAULT_REPORTS
        SET REPORT_STATUS = 'Invalid Status'
        WHERE FAULT_REPORT_ID = 1;

        DBMS_OUTPUT.PUT_LINE(
            'Unexpected: invalid update was accepted.'
        );

        ROLLBACK TO before_invalid_update;

    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK TO before_invalid_update;

            DBMS_OUTPUT.PUT_LINE(
                'Invalid update rejected: ' || SQLERRM
            );

            DBMS_OUTPUT.PUT_LINE(
                'Failed transaction rolled back; no partial change.'
            );
    END;

    -- Finish without changing the original record
    ROLLBACK;

    DBMS_OUTPUT.PUT_LINE(
        'Transaction test completed. Original data preserved.'
    );

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('TEST FAILED: ' || SQLERRM);
        RAISE;
END;
/
