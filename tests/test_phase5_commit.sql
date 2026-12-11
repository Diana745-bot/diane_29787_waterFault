
-- =========================================================
-- Phase V: COMMIT transaction demonstration
-- File: test_phase5_commit.sql
-- =========================================================

SET SERVEROUTPUT ON;

DECLARE
    v_cost_id NUMBER;
    v_saved_count NUMBER;
BEGIN
    v_cost_id := SEQ_MAINTENANCE_COSTS.NEXTVAL;

    INSERT INTO MAINTENANCE_COSTS (
        COST_ID,
        ASSIGNMENT_ID,
        COST_DATE,
        COST_DESCRIPTION,
        AMOUNT,
        RECORDED_BY
    )
    VALUES (
        v_cost_id,
        1,
        SYSDATE,
        'Phase V COMMIT demonstration',
        100,
        'DIANE_ADMIN'
    );

    COMMIT;

    SELECT COUNT(*)
    INTO v_saved_count
    FROM MAINTENANCE_COSTS
    WHERE COST_ID = v_cost_id;

    DBMS_OUTPUT.PUT_LINE('Generated cost ID: ' || v_cost_id);
    DBMS_OUTPUT.PUT_LINE('Saved records found: ' || v_saved_count);

    IF v_saved_count = 1 THEN
        DBMS_OUTPUT.PUT_LINE('COMMIT TEST PASSED SUCCESSFULLY.');
    ELSE
        RAISE_APPLICATION_ERROR(-20110, 'Commit verification failed.');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('COMMIT TEST FAILED: ' || SQLERRM);
        RAISE;
END;
/
