
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase VI: Simple Triggers
-- File: 02_trg_maintenance_costs_restriction.sql
-- Description: Restricts maintenance cost operations on
-- weekdays and public holidays and audits all attempts.
-- =========================================================

CREATE OR REPLACE TRIGGER TRG_MAINT_COSTS_BEFORE
BEFORE INSERT OR UPDATE OR DELETE ON MAINTENANCE_COSTS
BEGIN
    IF FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE)) = 1 THEN

        PR_LOG_AUDIT(
            'MAINTENANCE_COSTS',
            CASE
                WHEN INSERTING THEN 'INSERT'
                WHEN UPDATING THEN 'UPDATE'
                WHEN DELETING THEN 'DELETE'
            END,
            'DENIED',
            'Operation blocked because today is a weekday or public holiday.'
        );

        RAISE_APPLICATION_ERROR(
            -20221,
            'Operation denied: maintenance costs cannot be changed on weekdays or public holidays.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_MAINT_COSTS_AFTER
AFTER INSERT OR UPDATE OR DELETE ON MAINTENANCE_COSTS
BEGIN
    PR_LOG_AUDIT(
        'MAINTENANCE_COSTS',
        CASE
            WHEN INSERTING THEN 'INSERT'
            WHEN UPDATING THEN 'UPDATE'
            WHEN DELETING THEN 'DELETE'
        END,
        'ALLOWED',
        'Maintenance cost operation completed successfully.'
    );
END;
/
