
CREATE OR REPLACE TRIGGER TRG_MAINT_COSTS_BEFORE
BEFORE INSERT OR UPDATE OR DELETE ON MAINTENANCE_COSTS
BEGIN
    IF FN_IS_RESTRICTED_DAY(
        TRUNC(PKG_PHASE6_TEST_CLOCK.GET_EFFECTIVE_DATE())
    ) = 1 THEN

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
