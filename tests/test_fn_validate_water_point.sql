
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Function Testing
-- Test: FN_VALIDATE_WATER_POINT
-- Description: Tests valid and invalid water point IDs.
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_valid_result NUMBER;
    v_invalid_result NUMBER;
BEGIN
    -- Test an existing water point
    v_valid_result := FN_VALIDATE_WATER_POINT(1150);

    DBMS_OUTPUT.PUT_LINE(
        'Existing water point result: ' || v_valid_result
    );

    -- Test a non-existing water point
    v_invalid_result := FN_VALIDATE_WATER_POINT(-999999);

    DBMS_OUTPUT.PUT_LINE(
        'Non-existing water point result: ' || v_invalid_result
    );

    IF v_valid_result = 1 AND v_invalid_result = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Both tests passed successfully.');
    ELSE
        RAISE_APPLICATION_ERROR(-20052, 'Water point validation test failed.');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
        RAISE;
END;
/
