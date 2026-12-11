
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Exception Handling Tests
-- File: test_phase5_exception_handling.sql
-- Description: Tests predefined and user-defined exceptions.
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_actual_code NUMBER;
    v_report_id NUMBER;
    v_activity_id NUMBER;
    v_assignment_id NUMBER;
    v_activity_status VARCHAR2(30) := 'Pending';

BEGIN
    DBMS_OUTPUT.PUT_LINE('STARTING EXCEPTION HANDLING TESTS');
    DBMS_OUTPUT.PUT_LINE('-----------------------------------');

    -- TEST 1: Predefined NO_DATA_FOUND exception
    v_actual_code := 0;
    BEGIN
        DECLARE
            v_age NUMBER;
        BEGIN
            v_age := FN_GET_FAULT_AGE_DAYS(999999);
        END;
    EXCEPTION
        WHEN OTHERS THEN
            v_actual_code := SQLCODE;
    END;

    IF v_actual_code = -20041 THEN
        DBMS_OUTPUT.PUT_LINE('TEST 1 PASSED: Missing fault report handled.');
    ELSE
        RAISE_APPLICATION_ERROR(-20101, 'TEST 1 FAILED.');
    END IF;

    -- TEST 2: User-defined invalid description exception
    v_actual_code := 0;
    BEGIN
        PR_REGISTER_FAULT_REPORT(
            1150, 1, 1, NULL, 'High', v_report_id
        );
    EXCEPTION
        WHEN OTHERS THEN
            v_actual_code := SQLCODE;
    END;

    IF v_actual_code = -20002 THEN
        DBMS_OUTPUT.PUT_LINE('TEST 2 PASSED: Empty fault description rejected.');
    ELSE
        RAISE_APPLICATION_ERROR(-20102, 'TEST 2 FAILED.');
    END IF;

    -- TEST 3: User-defined invalid completion date exception
    v_actual_code := 0;
    BEGIN
        PR_ASSIGN_REPAIR_TEAM(
            1, 1, SYSDATE - 1, v_assignment_id
        );
    EXCEPTION
        WHEN OTHERS THEN
            v_actual_code := SQLCODE;
    END;

    IF v_actual_code = -20012 THEN
        DBMS_OUTPUT.PUT_LINE('TEST 3 PASSED: Past completion date rejected.');
    ELSE
        RAISE_APPLICATION_ERROR(-20103, 'TEST 3 FAILED.');
    END IF;

    -- TEST 4: User-defined invalid activity description exception
    v_actual_code := 0;
    BEGIN
        PR_RECORD_REPAIR_ACTIVITY(
            1, NULL, v_activity_status, NULL, v_activity_id
        );
    EXCEPTION
        WHEN OTHERS THEN
            v_actual_code := SQLCODE;
    END;

    IF v_actual_code = -20022 THEN
        DBMS_OUTPUT.PUT_LINE('TEST 4 PASSED: Empty activity description rejected.');
    ELSE
        RAISE_APPLICATION_ERROR(-20104, 'TEST 4 FAILED.');
    END IF;

    -- TEST 5: Invalid fault report status
    v_actual_code := 0;
    BEGIN
        PR_UPDATE_FAULT_STATUS(
            1, 'Invalid Status', v_activity_status
        );
    EXCEPTION
        WHEN OTHERS THEN
            v_actual_code := SQLCODE;
    END;

    IF v_actual_code = -20032 THEN
        DBMS_OUTPUT.PUT_LINE('TEST 5 PASSED: Invalid fault status rejected.');
    ELSE
        RAISE_APPLICATION_ERROR(-20105, 'TEST 5 FAILED.');
    END IF;

    -- TEST 6: Private package priority validation
    v_actual_code := 0;
    BEGIN
        PKG_WATER_FAULTS.REGISTER_FAULT(
            1150, 1, 1, 'Package exception test',
            'Urgent', v_report_id
        );
    EXCEPTION
        WHEN OTHERS THEN
            v_actual_code := SQLCODE;
    END;

    IF v_actual_code = -20081 THEN
        DBMS_OUTPUT.PUT_LINE('TEST 6 PASSED: Invalid package priority rejected.');
    ELSE
        RAISE_APPLICATION_ERROR(-20106, 'TEST 6 FAILED.');
    END IF;

    DBMS_OUTPUT.PUT_LINE('-----------------------------------');
    DBMS_OUTPUT.PUT_LINE('ALL SIX EXCEPTION TESTS PASSED.');

END;
/
