
SET SERVEROUTPUT ON;

BEGIN
    PR_LOG_AUDIT(
        p_table_name       => 'FAULT_REPORTS',
        p_operation_type   => 'INSERT',
        p_operation_result => 'ALLOWED',
        p_result_message   => 'Phase VI audit procedure test'
    );

    DBMS_OUTPUT.PUT_LINE('Audit record inserted successfully.');
END;
/

SELECT
    AUDIT_ID,
    DATABASE_USER,
    TABLE_NAME,
    OPERATION_TYPE,
    OPERATION_RESULT,
    RESULT_MESSAGE
FROM AUDIT_LOG
WHERE RESULT_MESSAGE = 'Phase VI audit procedure test'
ORDER BY AUDIT_ID DESC;
