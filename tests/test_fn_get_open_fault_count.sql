
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Function Testing
-- Test: FN_GET_OPEN_FAULT_COUNT
-- Description: Tests counting open fault reports.
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_function_count NUMBER;
    v_query_count NUMBER;
BEGIN
    -- Call the function
    v_function_count := FN_GET_OPEN_FAULT_COUNT();

    -- Independently count open reports for comparison
    SELECT COUNT(*)
    INTO v_query_count
    FROM FAULT_REPORTS
    WHERE REPORT_STATUS = 'Open';

    DBMS_OUTPUT.PUT_LINE(
        'Function open fault count: ' || v_function_count
    );

    DBMS_OUTPUT.PUT_LINE(
        'Independent SQL count: ' || v_query_count
    );

    IF v_function_count = v_query_count THEN
        DBMS_OUTPUT.PUT_LINE('Test passed successfully.');
    ELSE
        RAISE_APPLICATION_ERROR(-20061, 'Open fault count test failed.');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
        RAISE;
END;
/
