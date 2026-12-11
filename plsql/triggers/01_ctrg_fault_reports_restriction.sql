
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase VI: Compound Trigger
-- File: 01_ctrg_fault_reports_restriction.sql
-- Description: Restricts fault report DML on weekdays
-- and public holidays, while auditing every attempt.
-- =========================================================

CREATE OR REPLACE TRIGGER CTRG_FAULT_REPORTS_RESTRICTION
FOR INSERT OR UPDATE OR DELETE ON FAULT_REPORTS
COMPOUND TRIGGER

    v_operation VARCHAR2(10);

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            v_operation := 'INSERT';
        ELSIF UPDATING THEN
            v_operation := 'UPDATE';
        ELSIF DELETING THEN
            v_operation := 'DELETE';
        END IF;

        IF FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE)) = 1 THEN

            PR_LOG_AUDIT(
                'FAULT_REPORTS',
                v_operation,
                'DENIED',
                'Operation blocked because today is a weekday or public holiday.'
            );

            RAISE_APPLICATION_ERROR(
                -20220,
                'Operation denied: fault reports cannot be changed on weekdays or public holidays.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        PR_LOG_AUDIT(
            'FAULT_REPORTS',
            v_operation,
            'ALLOWED',
            'Operation completed successfully.'
        );
    END AFTER STATEMENT;

END CTRG_FAULT_REPORTS_RESTRICTION;
/
