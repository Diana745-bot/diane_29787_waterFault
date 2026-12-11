
SET SERVEROUTPUT ON;

BEGIN
    PKG_PHASE6_TEST_CLOCK.SET_TEST_DATE(
        DATE '2027-01-09'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Simulated date: ' ||
        TO_CHAR(
            PKG_PHASE6_TEST_CLOCK.GET_EFFECTIVE_DATE(),
            'DD-MON-YYYY'
        )
    );

    IF FN_IS_RESTRICTED_DAY(
        PKG_PHASE6_TEST_CLOCK.GET_EFFECTIVE_DATE()
    ) = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'PASS: Saturday is an allowed day.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'FAIL: Saturday was incorrectly restricted.'
        );
    END IF;
END;
/
DECLARE
    v_previous_audit_id NUMBER;
    v_audit_count NUMBER;
    v_rows_updated NUMBER;
BEGIN
    SELECT NVL(MAX(AUDIT_ID), 0)
    INTO v_previous_audit_id
    FROM AUDIT_LOG;

    UPDATE FAULT_REPORTS
    SET REPORT_STATUS = REPORT_STATUS
    WHERE FAULT_REPORT_ID = 1;

    v_rows_updated := SQL%ROWCOUNT;

    IF v_rows_updated <> 1 THEN
        RAISE_APPLICATION_ERROR(
            -20240,
            'Expected exactly one fault report to be updated.'
        );
    END IF;

    COMMIT;

    SELECT COUNT(*)
    INTO v_audit_count
    FROM AUDIT_LOG
    WHERE AUDIT_ID > v_previous_audit_id
      AND TABLE_NAME = 'FAULT_REPORTS'
      AND OPERATION_TYPE = 'UPDATE'
      AND OPERATION_RESULT = 'ALLOWED';

    IF v_audit_count > 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'PASS: Fault report update was allowed.'
        );
        DBMS_OUTPUT.PUT_LINE(
            'PASS: ALLOWED operation was recorded in AUDIT_LOG.'
        );
    ELSE
        RAISE_APPLICATION_ERROR(
            -20241,
            'ALLOWED audit record was not found.'
        );
    END IF;

    PKG_PHASE6_TEST_CLOCK.CLEAR_TEST_DATE;

    DBMS_OUTPUT.PUT_LINE(
        'Test date cleared. Normal system date restored.'
    );

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        PKG_PHASE6_TEST_CLOCK.CLEAR_TEST_DATE;
        RAISE;
END;
/
