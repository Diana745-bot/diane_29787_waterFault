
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
