
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: PL/SQL Development
-- File: 04_fn_calculate_repair_cost.sql
-- Description: Calculates the total cost of a repair.
-- =========================================================

CREATE OR REPLACE FUNCTION FN_CALCULATE_REPAIR_COST (
    p_assignment_id IN MAINTENANCE_COSTS.ASSIGNMENT_ID%TYPE
)
RETURN NUMBER
AS
    v_total_cost NUMBER;
    v_assignment_count NUMBER;
BEGIN
    IF p_assignment_id IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20070,
            'Assignment ID cannot be NULL.'
        );
    END IF;

    SELECT COUNT(*)
    INTO v_assignment_count
    FROM REPAIR_ASSIGNMENTS
    WHERE ASSIGNMENT_ID = p_assignment_id;

    IF v_assignment_count = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20071,
            'Repair assignment does not exist.'
        );
    END IF;

    SELECT NVL(SUM(AMOUNT), 0)
    INTO v_total_cost
    FROM MAINTENANCE_COSTS
    WHERE ASSIGNMENT_ID = p_assignment_id;

    RETURN v_total_cost;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20072,
            'Could not calculate repair cost: ' || SQLERRM
        );
END FN_CALCULATE_REPAIR_COST;
/
