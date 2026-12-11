
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Function Testing
-- Test: FN_CALCULATE_REPAIR_COST
-- Description: Tests calculation of repair costs.
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_function_cost NUMBER;
    v_query_cost NUMBER;
BEGIN
    -- Calculate cost using the function for assignment 1
    v_function_cost := FN_CALCULATE_REPAIR_COST(1);

    -- Independently calculate the cost using SQL
    SELECT NVL(SUM(AMOUNT), 0)
    INTO v_query_cost
    FROM MAINTENANCE_COSTS
    WHERE ASSIGNMENT_ID = 1;

    DBMS_OUTPUT.PUT_LINE(
        'Function repair cost: ' || v_function_cost
    );

    DBMS_OUTPUT.PUT_LINE(
        'Independent SQL repair cost: ' || v_query_cost
    );

    IF v_function_cost = v_query_cost THEN
        DBMS_OUTPUT.PUT_LINE('Test passed successfully.');
    ELSE
        RAISE_APPLICATION_ERROR(-20073, 'Repair cost test failed.');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
        RAISE;
END;
/
