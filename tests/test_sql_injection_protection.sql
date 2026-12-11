
SET SERVEROUTPUT ON;

DECLARE
    v_user_input VARCHAR2(100);
    v_count      NUMBER;
BEGIN
    -- Test 1: Normal input
    v_user_input := 'Open';

    SELECT COUNT(*)
    INTO v_count
    FROM FAULT_REPORTS
    WHERE REPORT_STATUS = v_user_input;

    DBMS_OUTPUT.PUT_LINE(
        'Normal input Open: ' || v_count || ' matching records.'
    );

    -- Test 2: Malicious SQL injection input
    v_user_input := 'Open'' OR ''1''=''1';

    SELECT COUNT(*)
    INTO v_count
    FROM FAULT_REPORTS
    WHERE REPORT_STATUS = v_user_input;

    DBMS_OUTPUT.PUT_LINE(
        'Malicious input matching records: ' || v_count
    );

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'PASS: SQL injection input was treated as ordinary text.'
        );
    ELSE
        RAISE_APPLICATION_ERROR(
            -20230,
            'SQL injection protection test failed.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'ALL SQL INJECTION PROTECTION TESTS PASSED.'
    );
END;
/
