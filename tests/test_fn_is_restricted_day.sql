
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase VI: Restricted Day Function Test
-- File: test_fn_is_restricted_day.sql
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_actual NUMBER;

    PROCEDURE check_date(
        p_date     IN DATE,
        p_expected IN NUMBER,
        p_label    IN VARCHAR2
    )
    IS
    BEGIN
        v_actual := FN_IS_RESTRICTED_DAY(p_date);

        DBMS_OUTPUT.PUT_LINE(
            p_label || ' | Expected: ' || p_expected ||
            ' | Actual: ' || v_actual
        );

        IF v_actual <> p_expected THEN
            RAISE_APPLICATION_ERROR(
                -20210,
                'Test failed: ' || p_label
            );
        END IF;
    END check_date;

BEGIN
    -- Registered public holiday on Friday
    check_date(DATE '2027-01-01', 1, '01-Jan: Friday holiday');

    -- Registered public holiday on Saturday
    check_date(DATE '2027-01-02', 1, '02-Jan: Saturday holiday');

    -- Ordinary Sunday
    check_date(DATE '2027-01-03', 0, '03-Jan: Sunday');

    -- Registered public holiday on Monday
    check_date(DATE '2027-01-04', 1, '04-Jan: Monday holiday');

    -- Ordinary Tuesday
    check_date(DATE '2027-01-05', 1, '05-Jan: Tuesday');

    -- Ordinary Saturday
    check_date(DATE '2027-01-09', 0, '09-Jan: Saturday');

    DBMS_OUTPUT.PUT_LINE(
        'ALL RESTRICTED DAY TESTS PASSED.'
    );
END;
/
