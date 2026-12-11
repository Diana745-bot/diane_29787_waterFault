-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Package Testing
-- File: test_pkg_water_faults.sql
-- Description: Tests the public package procedure and function.
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_report_id NUMBER;
    v_open_count NUMBER;
    v_inserted_count NUMBER;
BEGIN
    -- Test the public procedure
    PKG_WATER_FAULTS.REGISTER_FAULT(
        p_water_point_id => 1150,
        p_reporter_id    => 1,
        p_fault_type_id  => 1,
        p_description   => 'Package test fault report',
        p_priority      => 'Medium',
        p_report_id     => v_report_id
    );

    DBMS_OUTPUT.PUT_LINE('Generated fault report ID: ' || v_report_id);

    -- Confirm the new report was inserted
    SELECT COUNT(*)
    INTO v_inserted_count
    FROM FAULT_REPORTS
    WHERE FAULT_REPORT_ID = v_report_id;

    DBMS_OUTPUT.PUT_LINE('Inserted report count: ' || v_inserted_count);

    -- Test the public function
    v_open_count := PKG_WATER_FAULTS.COUNT_OPEN_FAULTS();

    DBMS_OUTPUT.PUT_LINE('Open fault reports: ' || v_open_count);

    IF v_inserted_count = 1 THEN
        DBMS_OUTPUT.PUT_LINE('PACKAGE TEST PASSED SUCCESSFULLY.');
    ELSE
        RAISE_APPLICATION_ERROR(-20090, 'Package test failed.');
    END IF;

    -- Undo the test insertion
    ROLLBACK;
    DBMS_OUTPUT.PUT_LINE('Test insertion rolled back successfully.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('PACKAGE TEST FAILED: ' || SQLERRM);
        RAISE;
END;
/
