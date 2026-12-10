
/*
PROJECT: Public Water Fault Tracking System
SCRIPT: 02_constraints.sql
STUDENT: UMUTONIWASE Diane
STUDENT ID: 29787
GROUP: I
PHASE: IV - Constraints and Referential Integrity
DATABASE: Oracle Database 21c
*/

-- Ensure connection is to I_29787_DIANE_WATERFAULT_DB


-- ==========================================
-- 1. FOREIGN KEY CONSTRAINTS
-- ==========================================

-- DISTRICTS -> SECTORS
ALTER TABLE SECTORS
ADD CONSTRAINT fk_sectors_districts
FOREIGN KEY (DISTRICT_ID)
REFERENCES DISTRICTS(DISTRICT_ID);


-- SECTORS -> WATER_POINTS
ALTER TABLE WATER_POINTS
ADD CONSTRAINT fk_water_points_sectors
FOREIGN KEY (SECTOR_ID)
REFERENCES SECTORS(SECTOR_ID);


-- WATER_POINTS -> FAULT_REPORTS
ALTER TABLE FAULT_REPORTS
ADD CONSTRAINT fk_fault_reports_water_points
FOREIGN KEY (WATER_POINT_ID)
REFERENCES WATER_POINTS(WATER_POINT_ID);


-- REPORTERS -> FAULT_REPORTS
-- ON DELETE SET NULL preserves the report.
ALTER TABLE FAULT_REPORTS
ADD CONSTRAINT fk_fault_reports_reporters
FOREIGN KEY (REPORTER_ID)
REFERENCES REPORTERS(REPORTER_ID)
ON DELETE SET NULL;


-- FAULT_TYPES -> FAULT_REPORTS
ALTER TABLE FAULT_REPORTS
ADD CONSTRAINT fk_fault_reports_fault_types
FOREIGN KEY (FAULT_TYPE_ID)
REFERENCES FAULT_TYPES(FAULT_TYPE_ID);


-- WATER_POINTS -> INSPECTIONS
ALTER TABLE INSPECTIONS
ADD CONSTRAINT fk_inspections_water_points
FOREIGN KEY (WATER_POINT_ID)
REFERENCES WATER_POINTS(WATER_POINT_ID);


-- FAULT_REPORTS -> INSPECTIONS
-- ON DELETE SET NULL preserves the inspection.
ALTER TABLE INSPECTIONS
ADD CONSTRAINT fk_inspections_fault_reports
FOREIGN KEY (FAULT_REPORT_ID)
REFERENCES FAULT_REPORTS(FAULT_REPORT_ID)
ON DELETE SET NULL;


-- MAINTENANCE_TEAMS -> TEAM_MEMBERS
-- ON DELETE CASCADE removes dependent team members.
ALTER TABLE TEAM_MEMBERS
ADD CONSTRAINT fk_team_members_maintenance_teams
FOREIGN KEY (TEAM_ID)
REFERENCES MAINTENANCE_TEAMS(TEAM_ID)
ON DELETE CASCADE;


-- FAULT_REPORTS -> REPAIR_ASSIGNMENTS
ALTER TABLE REPAIR_ASSIGNMENTS
ADD CONSTRAINT fk_repair_assignments_fault_reports
FOREIGN KEY (FAULT_REPORT_ID)
REFERENCES FAULT_REPORTS(FAULT_REPORT_ID);


-- MAINTENANCE_TEAMS -> REPAIR_ASSIGNMENTS
ALTER TABLE REPAIR_ASSIGNMENTS
ADD CONSTRAINT fk_repair_assignments_maintenance_teams
FOREIGN KEY (TEAM_ID)
REFERENCES MAINTENANCE_TEAMS(TEAM_ID);


-- REPAIR_ASSIGNMENTS -> REPAIR_ACTIVITIES
ALTER TABLE REPAIR_ACTIVITIES
ADD CONSTRAINT fk_repair_activities_repair_assignments
FOREIGN KEY (ASSIGNMENT_ID)
REFERENCES REPAIR_ASSIGNMENTS(ASSIGNMENT_ID);


-- REPAIR_ASSIGNMENTS -> MAINTENANCE_COSTS
ALTER TABLE MAINTENANCE_COSTS
ADD CONSTRAINT fk_maintenance_costs_repair_assignments
FOREIGN KEY (ASSIGNMENT_ID)
REFERENCES REPAIR_ASSIGNMENTS(ASSIGNMENT_ID);


-- ==========================================
-- 2. CHECK CONSTRAINTS
-- ==========================================

-- Binary indicators in WATER_POINTS must be 0 or 1.
ALTER TABLE WATER_POINTS ADD (
    CONSTRAINT ck_water_points_source_protected
        CHECK (SOURCE_PROTECTED IN (0,1)),
    CONSTRAINT ck_water_points_improved
        CHECK (IMPROVED_WATER_POINT IN (0,1)),
    CONSTRAINT ck_water_points_functional
        CHECK (IS_FUNCTIONAL IN (0,1)),
    CONSTRAINT ck_water_points_users_standard
        CHECK (USERS_MEET_STANDARDS IN (0,1)),
    CONSTRAINT ck_water_points_broken
        CHECK (IS_OUT_OF_SERVICE_OR_BROKEN IN (0,1)),
    CONSTRAINT ck_water_points_break_frequency
        CHECK (BREAKAGE_FREQUENCY_MEETS_STANDARD IN (0,1)),
    CONSTRAINT ck_water_points_break_duration
        CHECK (BREAKAGE_DURATION_MEETS_STANDARD IN (0,1)),
    CONSTRAINT ck_water_points_service_standard
        CHECK (OUT_OF_SERVICE_WITHIN_STANDARD IN (0,1)),
    CONSTRAINT ck_water_points_water_available
        CHECK (WATER_AVAILABLE_ON_VISIT IN (0,1)),
    CONSTRAINT ck_water_points_quantity_standard
        CHECK (QUANTITY_MEETS_STANDARD IN (0,1)),
    CONSTRAINT ck_water_points_ecoli
        CHECK (ECOLI_MEETS_STANDARD IN (0,1)),
    CONSTRAINT ck_water_points_chlorine
        CHECK (RESIDUAL_CHLORINE_MEETS_STANDARD IN (0,1)),
    CONSTRAINT ck_water_points_bacteria
        CHECK (BACTERIA_MEETS_STANDARD IN (0,1)),
    CONSTRAINT ck_water_points_other_contaminant
        CHECK (OTHER_CONTAMINANT_MEETS_STANDARD IN (0,1)),
    CONSTRAINT ck_water_points_quality
        CHECK (WATER_QUALITY_MEETS_STANDARD IN (0,1))
);


-- Other numerical checks.
ALTER TABLE WATER_POINTS ADD (
    CONSTRAINT ck_water_points_fill_time
        CHECK (SECONDS_TO_FILL_20L >= 0),
    CONSTRAINT ck_water_points_flow_rate
        CHECK (HANDPUMP_FLOW_RATE >= 0),
    CONSTRAINT ck_water_points_daily_quantity
        CHECK (LITERS_PER_PERSON_PER_DAY >= 0)
);


-- Fault priority values.
ALTER TABLE FAULT_REPORTS
ADD CONSTRAINT ck_fault_reports_priority_level
CHECK (PRIORITY_LEVEL IN ('Low', 'Medium', 'High', 'Critical'));


-- Fault report statuses.
ALTER TABLE FAULT_REPORTS
ADD CONSTRAINT ck_fault_reports_report_status
CHECK (REPORT_STATUS IN ('Open', 'In Progress', 'Resolved', 'Closed'));


-- Repair assignment statuses.
ALTER TABLE REPAIR_ASSIGNMENTS
ADD CONSTRAINT ck_repair_assignments_status
CHECK (ASSIGNMENT_STATUS IN ('Pending', 'In Progress', 'Completed', 'Cancelled'));


-- Repair activity statuses.
ALTER TABLE REPAIR_ACTIVITIES
ADD CONSTRAINT ck_repair_activities_status
CHECK (ACTIVITY_STATUS IN ('Pending', 'In Progress', 'Completed'));


-- ==========================================
-- 3. VERIFY CONSTRAINTS
-- ==========================================

SELECT
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE,
    TABLE_NAME,
    STATUS,
    VALIDATED
FROM USER_CONSTRAINTS
WHERE TABLE_NAME IN (
    'DISTRICTS',
    'SECTORS',
    'WATER_POINTS',
    'REPORTERS',
    'FAULT_TYPES',
    'FAULT_REPORTS',
    'INSPECTIONS',
    'MAINTENANCE_TEAMS',
    'TEAM_MEMBERS',
    'REPAIR_ASSIGNMENTS',
    'REPAIR_ACTIVITIES',
    'MAINTENANCE_COSTS'
)
ORDER BY TABLE_NAME, CONSTRAINT_TYPE, CONSTRAINT_NAME;


-- END OF CONSTRAINT SCRIPT
