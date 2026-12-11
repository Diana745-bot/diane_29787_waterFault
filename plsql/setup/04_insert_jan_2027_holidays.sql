
-- =========================================================
-- Phase VI: Rwanda January 2027 Public Holidays
-- File: 04_insert_jan_2027_holidays.sql
-- =========================================================

INSERT INTO HOLIDAYS (HOLIDAY_DATE, HOLIDAY_NAME)
VALUES (
    DATE '2027-01-01',
    'New Year''s Day'
);

INSERT INTO HOLIDAYS (HOLIDAY_DATE, HOLIDAY_NAME)
VALUES (
    DATE '2027-01-02',
    'Day After New Year''s Day'
);

INSERT INTO HOLIDAYS (HOLIDAY_DATE, HOLIDAY_NAME)
VALUES (
    DATE '2027-01-04',
    'Day After New Year''s Day - Observed'
);

COMMIT;
