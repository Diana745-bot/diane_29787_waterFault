
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Function Testing
-- Test: FN_GET_FAULT_AGE_DAYS
-- Description: Tests calculation of fault report age.
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_fault_age NUMBER;
BEGIN
    v_fault_age := FN_GET_FAULT_AGE_DAYS(1);

    DBMS_OUTPUT.PUT_LINE(
        'Fault report ID: 1'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Fault age in days: ' || v_fault_age
    );

    DBMS_OUTPUT.PUT_LINE('Test passed successfully.');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
        RAISE;
END;
/
