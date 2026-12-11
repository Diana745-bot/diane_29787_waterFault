-- Phase V: COMMIT transaction demonstration

SET SERVEROUTPUT ON;

BEGIN
    INSERT INTO MAINTENANCE_COSTS (
        COST_ID,
        ASSIGNMENT_ID,
        COST_DATE,
        DESCRIPTION,
        AMOUNT
    )
    VALUES (
        SEQ_MAINTENANCE_COSTS.NEXTVAL,
        1,
        SYSDATE,
        'Phase V COMMIT demonstration',
        100
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        'COMMIT successful. Test cost record permanently saved.'
    );

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('COMMIT test failed: ' || SQLERRM);
        RAISE;
END;
/
