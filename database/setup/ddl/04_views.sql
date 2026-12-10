```sql
/*
    File: 04_views.sql
    Project: Public Water Fault Tracking System
    Student: UMUTONIWASE Diane
    Student ID: 29787
    Group: I
    Phase: IV - View Creation

    Purpose:
    Create reporting, summary, and protected database views.
*/

-- =============================================
-- 1. REPORTING VIEW
-- Joins fault reports with water points,
-- sectors, districts, reporters, and fault types.
-- =============================================

CREATE OR REPLACE VIEW vw_fault_report_details AS
SELECT
    fr.FAULT_REPORT_ID,
    fr.REPORT_DATE,
    fr.FAULT_DESCRIPTION,
    fr.PRIORITY_LEVEL,
    fr.REPORT_STATUS,
    wp.WATER_POINT_ID,
    wp.VILLAGE_NAME,
    s.SECTOR_NAME,
    d.DISTRICT_NAME,
    r.REPORTER_NAME,
    ft.FAULT_TYPE_NAME
FROM FAULT_REPORTS fr
JOIN WATER_POINTS wp
    ON fr.WATER_POINT_ID = wp.WATER_POINT_ID
JOIN SECTORS s
    ON wp.SECTOR_ID = s.SECTOR_ID
JOIN DISTRICTS d
    ON s.DISTRICT_ID = d.DISTRICT_ID
LEFT JOIN REPORTERS r
    ON fr.REPORTER_ID = r.REPORTER_ID
JOIN FAULT_TYPES ft
    ON fr.FAULT_TYPE_ID = ft.FAULT_TYPE_ID;


-- =============================================
-- 2. SUMMARY VIEW
-- Counts fault reports by status and priority.
-- =============================================

CREATE OR REPLACE VIEW vw_fault_summary AS
SELECT
    REPORT_STATUS,
    PRIORITY_LEVEL,
    COUNT(*) AS TOTAL_REPORTS
FROM FAULT_REPORTS
GROUP BY
    REPORT_STATUS,
    PRIORITY_LEVEL;


-- =============================================
-- 3. PROTECTED VIEW
-- Allows viewing water points but prevents
-- INSERT, UPDATE, and DELETE through this view.
-- =============================================

CREATE OR REPLACE VIEW vw_water_points_readonly AS
SELECT
    WATER_POINT_ID,
    VILLAGE_NAME,
    CELL_NAME,
    LATITUDE,
    LONGITUDE,
    IS_FUNCTIONAL,
    OVERALL_CONDITION
FROM WATER_POINTS
WITH READ ONLY;


-- =============================================
-- 4. VERIFY CREATED VIEWS
-- =============================================

SELECT
    VIEW_NAME,
    TEXT_LENGTH
FROM USER_VIEWS
WHERE VIEW_NAME IN (
    'VW_FAULT_REPORT_DETAILS',
    'VW_FAULT_SUMMARY',
    'VW_WATER_POINTS_READONLY'
)
ORDER BY VIEW_NAME;


-- =============================================
-- 5. TEST THE VIEWS
-- =============================================

SELECT *
FROM VW_FAULT_REPORT_DETAILS;

SELECT *
FROM VW_FAULT_SUMMARY;

SELECT *
FROM VW_WATER_POINTS_READONLY;
```
