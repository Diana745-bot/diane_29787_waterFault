```sql
/*
    File: 03_indexes.sql
    Project: Public Water Fault Tracking System
    Student: UMUTONIWASE Diane
    Student ID: 29787
    Group: I
    Phase: IV - Index Creation

    Purpose:
    Create indexes for foreign keys and frequently searched columns.
    All indexes are stored in WATERFAULT_IDX.
*/

-- =============================================
-- 1. FOREIGN KEY INDEXES
-- =============================================

CREATE INDEX idx_sectors_district_id
ON SECTORS (DISTRICT_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_water_points_sector_id
ON WATER_POINTS (SECTOR_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_fault_reports_water_point_id
ON FAULT_REPORTS (WATER_POINT_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_fault_reports_reporter_id
ON FAULT_REPORTS (REPORTER_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_fault_reports_fault_type_id
ON FAULT_REPORTS (FAULT_TYPE_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_inspections_water_point_id
ON INSPECTIONS (WATER_POINT_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_inspections_fault_report_id
ON INSPECTIONS (FAULT_REPORT_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_team_members_team_id
ON TEAM_MEMBERS (TEAM_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_repair_assignments_fault_report_id
ON REPAIR_ASSIGNMENTS (FAULT_REPORT_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_repair_assignments_team_id
ON REPAIR_ASSIGNMENTS (TEAM_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_repair_activities_assignment_id
ON REPAIR_ACTIVITIES (ASSIGNMENT_ID)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_maintenance_costs_assignment_id
ON MAINTENANCE_COSTS (ASSIGNMENT_ID)
TABLESPACE WATERFAULT_IDX;


-- =============================================
-- 2. FREQUENTLY SEARCHED COLUMNS
-- =============================================

CREATE INDEX idx_fault_reports_report_date
ON FAULT_REPORTS (REPORT_DATE)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_fault_reports_report_status
ON FAULT_REPORTS (REPORT_STATUS)
TABLESPACE WATERFAULT_IDX;

CREATE INDEX idx_water_points_overall_condition
ON WATER_POINTS (OVERALL_CONDITION)
TABLESPACE WATERFAULT_IDX;


-- =============================================
-- 3. COMPOSITE INDEX
-- Supports searches by status and report date.
-- =============================================

CREATE INDEX idx_fault_reports_status_date
ON FAULT_REPORTS (REPORT_STATUS, REPORT_DATE)
TABLESPACE WATERFAULT_IDX;


-- =============================================
-- 4. FUNCTION-BASED INDEX
-- Supports case-insensitive reporter-name searches.
-- =============================================

CREATE INDEX idx_reporters_upper_name
ON REPORTERS (UPPER(REPORTER_NAME))
TABLESPACE WATERFAULT_IDX;


-- =============================================
-- 5. VERIFY CREATED INDEXES
-- =============================================

SELECT
    INDEX_NAME,
    TABLE_NAME,
    TABLESPACE_NAME,
    STATUS,
    UNIQUENESS
FROM USER_INDEXES
WHERE TABLESPACE_NAME = 'WATERFAULT_IDX'
ORDER BY TABLE_NAME, INDEX_NAME;
```
