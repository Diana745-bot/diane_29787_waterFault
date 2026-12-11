
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Project: Public Water Fault Tracking System
-- Phase V: Window Function Queries
-- File: 01_fault_report_window_functions.sql
-- =========================================================

-- 1. ROW_NUMBER: Number fault reports by report date
SELECT
    FAULT_REPORT_ID,
    REPORT_DATE,
    PRIORITY_LEVEL,
    REPORT_STATUS,
    ROW_NUMBER() OVER (
        ORDER BY REPORT_DATE, FAULT_REPORT_ID
    ) AS REPORT_ROW_NUMBER
FROM FAULT_REPORTS;

-- 2. RANK: Rank fault reports by priority
SELECT
    FAULT_REPORT_ID,
    PRIORITY_LEVEL,
    REPORT_STATUS,
    RANK() OVER (
        ORDER BY
            CASE PRIORITY_LEVEL
                WHEN 'Critical' THEN 1
                WHEN 'High' THEN 2
                WHEN 'Medium' THEN 3
                WHEN 'Low' THEN 4
                ELSE 5
            END
    ) AS PRIORITY_RANK
FROM FAULT_REPORTS;

-- 3. COUNT OVER: Count reports for each status
SELECT
    FAULT_REPORT_ID,
    REPORT_STATUS,
    COUNT(*) OVER (
        PARTITION BY REPORT_STATUS
    ) AS REPORTS_WITH_SAME_STATUS
FROM FAULT_REPORTS;

-- 4. LAG: Compare each report date with the previous report date
SELECT
    FAULT_REPORT_ID,
    REPORT_DATE,
    LAG(REPORT_DATE) OVER (
        ORDER BY REPORT_DATE, FAULT_REPORT_ID
    ) AS PREVIOUS_REPORT_DATE
FROM FAULT_REPORTS;
