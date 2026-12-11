
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: PL/SQL Development
-- File: 02_fn_validate_water_point.sql
-- Description: Checks whether a water point exists.
-- =========================================================

CREATE OR REPLACE FUNCTION FN_VALIDATE_WATER_POINT (
    p_water_point_id IN WATER_POINTS.WATER_POINT_ID%TYPE
)
RETURN NUMBER
AS
    v_count NUMBER;
BEGIN
    IF p_water_point_id IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20050,
            'Water point ID cannot be NULL.'
        );
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM WATER_POINTS
    WHERE WATER_POINT_ID = p_water_point_id;

    IF v_count > 0 THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20051,
            'Could not validate water point: ' || SQLERRM
        );
END FN_VALIDATE_WATER_POINT;
/
