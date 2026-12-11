
CREATE OR REPLACE PACKAGE PKG_PHASE6_TEST_CLOCK AS

    PROCEDURE SET_TEST_DATE(
        p_test_date IN DATE
    );

    PROCEDURE CLEAR_TEST_DATE;

    FUNCTION GET_EFFECTIVE_DATE
    RETURN DATE;

END PKG_PHASE6_TEST_CLOCK;
/

CREATE OR REPLACE PACKAGE BODY PKG_PHASE6_TEST_CLOCK AS

    g_test_date DATE := NULL;

    PROCEDURE SET_TEST_DATE(
        p_test_date IN DATE
    )
    IS
    BEGIN
        IF p_test_date IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20230,
                'Test date cannot be NULL.'
            );
        END IF;

        g_test_date := TRUNC(p_test_date);
    END SET_TEST_DATE;

    PROCEDURE CLEAR_TEST_DATE
    IS
    BEGIN
        g_test_date := NULL;
    END CLEAR_TEST_DATE;

    FUNCTION GET_EFFECTIVE_DATE
    RETURN DATE
    IS
    BEGIN
        RETURN NVL(g_test_date, SYSDATE);
    END GET_EFFECTIVE_DATE;

END PKG_PHASE6_TEST_CLOCK;
/
