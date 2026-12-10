# Data Dictionary – Public Water Fault Tracking System

## 1. Dataset Overview

- **Dataset name:** Water For People Rwanda 2021
- **Source:** Water Point Data Exchange (WPdx)
- **Original file:** `water_for_people_rwanda_2021.xlsx`
- **Cleaned file:** `water_for_people_rwanda_2021_cleaned.xlsx`
- **Main worksheet:** `Transformed Data`
- **Original data rows:** 2,062
- **Incomplete records excluded:** 1
- **Cleaned data rows:** 2,061
- **Total columns:** 39

The dataset contains information about water-point identification, geographical location, technology, functionality, water availability, service levels and water quality.

## 2. Column Descriptions

### A. Identification and Geographical Information

| Excel Column | Description |
|---|---|
| Instance Id | Original survey instance identifier |
| Date | Date associated with the survey record |
| Unique ID | Unique identifier assigned to the water point |
| Latitude | Geographic latitude of the water point |
| Longitude | Geographic longitude of the water point |
| Elevation | Elevation of the water point |
| Geo Level 1 | Country-level geographical information |
| Geo Level 2 | District-level geographical information |
| Geo Level 3 | Sector-level geographical information |
| Geo Level 4 | Cell-level geographical information |
| Geo Level 5 | Village-level geographical information |
| Geo Level 6 | Additional geographical information |
| Geo Level 7 | Additional geographical information |

### B. Service Level, Technology and Functionality

| Excel Column | Description |
|---|---|
| Level Of Service Score | Numerical service-level score |
| Level Of Service | Reported level of service |
| Has Improved Water Point (1) | Indicates whether the water point is classified as improved |
| Tech Type Improved | Recorded improved water technology |
| Tech Type UnImproved | Recorded unimproved water technology |
| Water point is Functional or not greater than 3 months without service | Reported functionality status |
| Water Point Source is Protected | Indicates whether the water source is protected |
| # of Users | Number of people using the water point |
| # of Users Meets Standards (1) | Indicates whether the number of users meets the applicable standard |

### C. Breakdowns and Water Availability

| Excel Column | Description |
|---|---|
| Water Point/System Out Of Service Or Broken? | Indicates whether the water point or system is broken or out of service |
| Water Point/System Number Of Times Broken Is Equal to Oncer Per Month or Less | Records whether breakdown frequency meets the stated condition |
| Water Point/System Number Of Days Broken Is One Day Or Less | Records whether the breakdown duration meets the stated condition |
| Water Point/ System Out Of Service For One Day Or Less Per Month In The Last Year | Records the reported duration of service interruptions |
| Water Is Available On The Day Of The Visit (1) | Indicates whether water was available during the visit |
| Seconds to fill 20 liters | Time required to fill 20 litres of water |
| Piped or handpump? | Identifies the water delivery type |
| FOR HANDPUMPS ONLY – Handpump flow rate in L/s | Recorded flow rate for handpumps |
| FOR PIPED ONLY – Liters per person per day | Recorded water quantity per person per day for piped systems |
| Quantity

# 3. Phase IV – Database Schema Data Dictionary

## 3.1 Database Design Overview

The Public Water Fault Tracking System uses 12 relational tables to manage geographical information, water points, fault reporting, inspections, maintenance teams, repair assignments, repair activities and maintenance costs.

The database is implemented in Oracle Database 21c. Tables are created in the `WATERFAULT_DATA` tablespace, while indexes are created in `WATERFAULT_IDX`.

The design uses:
- Primary keys to uniquely identify records.
- Foreign keys to maintain relationships between tables.
- Unique constraints to prevent duplicate values where required.
- Check constraints to validate permitted values and numerical ranges.
- Default values for selected status columns.
- Nullable foreign keys where the relationship is optional.

**Important:** The data types and sizes below are proposed Oracle implementation definitions. They must be used consistently in the SQL scripts.

## 3.2 Table Definitions

### 3.2.1 DISTRICTS

**Purpose:** Stores district-level geographical information.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| DISTRICT_ID | NUMBER(10) | NOT NULL | PK |
| DISTRICT_NAME | VARCHAR2(100) | NOT NULL | Part of UQ |
| COUNTRY_NAME | VARCHAR2(100) | NOT NULL | Part of UQ |

**Additional constraints:**
- `pk_districts`: Primary key on DISTRICT_ID.
- `uq_districts_name_country`: Unique combination of DISTRICT_NAME and COUNTRY_NAME.

**Normalization:** District information is stored separately so that country and district details do not have to be repeated for every sector or water point.

### 3.2.2 SECTORS

**Purpose:** Stores sectors belonging to districts.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| SECTOR_ID | NUMBER(10) | NOT NULL | PK |
| DISTRICT_ID | NUMBER(10) | NOT NULL | FK |
| SECTOR_NAME | VARCHAR2(100) | NOT NULL | Part of UQ |

**Additional constraints:**
- `pk_sectors`: Primary key on SECTOR_ID.
- `fk_sectors_districts`: References DISTRICTS(DISTRICT_ID).
- `uq_sectors_district_name`: Unique combination of DISTRICT_ID and SECTOR_NAME.

**Normalization:** Sector details are stored independently and connected to their district through a foreign key.

### 3.2.3 WATER_POINTS

**Purpose:** Stores water-point identification, geographical, service-level, technology, functionality, availability and water-quality information.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| WATER_POINT_ID | NUMBER(10) | NOT NULL | PK |
| SECTOR_ID | NUMBER(10) | NOT NULL | FK |
| INSTANCE_ID | VARCHAR2(100) | YES | None |
| CELL_NAME | VARCHAR2(100) | YES | None |
| VILLAGE_NAME | VARCHAR2(100) | YES | None |
| GEO_LEVEL_6 | VARCHAR2(100) | YES | None |
| GEO_LEVEL_7 | VARCHAR2(100) | YES | None |
| RECORD_DATE | DATE | YES | None |
| LATITUDE | NUMBER(9,6) | YES | CK |
| LONGITUDE | NUMBER(9,6) | YES | CK |
| ELEVATION | NUMBER(8,2) | YES | None |
| NUMBER_OF_USERS | NUMBER(10) | YES | CK |
| SERVICE_LEVEL | VARCHAR2(100) | YES | None |
| SERVICE_LEVEL_SCORE | NUMBER(5,2) | YES | None |
| SOURCE_PROTECTED | NUMBER(1) | YES | CK |
| IMPROVED_WATER_POINT | NUMBER(1) | YES | CK |
| TECHNOLOGY_IMPROVED | VARCHAR2(150) | YES | None |
| TECHNOLOGY_UNIMPROVED | VARCHAR2(150) | YES | None |
| IS_FUNCTIONAL | NUMBER(1) | YES | CK |
| USERS_MEET_STANDARDS | NUMBER(1) | YES | CK |
| IS_OUT_OF_SERVICE_OR_BROKEN | NUMBER(1) | YES | CK |
| BREAKAGE_FREQUENCY_MEETS_STANDARD | NUMBER(1) | YES | CK |
| BREAKAGE_DURATION_MEETS_STANDARD | NUMBER(1) | YES | CK |
| OUT_OF_SERVICE_WITHIN_STANDARD | NUMBER(1) | YES | CK |
| WATER_AVAILABLE_ON_VISIT | NUMBER(1) | YES | CK |
| SECONDS_TO_FILL_20L | NUMBER(10,2) | YES | CK |
| HANDPUMP_FLOW_RATE | NUMBER(8,3) | YES | CK |
| LITERS_PER_PERSON_PER_DAY | NUMBER(8,2) | YES | CK |
| QUANTITY_MEETS_STANDARD | NUMBER(1) | YES | CK |
| PIPED_OR_HANDPUMP | VARCHAR2(30) | YES | None |
| ECOLI_MEETS_STANDARD | NUMBER(1) | YES | CK |
| RESIDUAL_CHLORINE_MEETS_STANDARD | NUMBER(1) | YES | CK |
| BACTERIA_MEETS_STANDARD | NUMBER(1) | YES | CK |
| OTHER_CONTAMINANT | VARCHAR2(200) | YES | None |
| OTHER_CONTAMINANT_MEETS_STANDARD | NUMBER(1) | YES | CK |
| WATER_QUALITY_MEETS_STANDARD | NUMBER(1) | YES | CK |
| OVERALL_CONDITION | VARCHAR2(100) | YES | None |

**Additional constraints:**
- `pk_water_points`: Primary key on WATER_POINT_ID.
- `fk_water_points_sectors`: References SECTORS(SECTOR_ID).
- `ck_water_points_latitude`: Latitude between -90 and 90.
- `ck_water_points_longitude`: Longitude between -180 and 180.
- `ck_water_points_users`: NUMBER_OF_USERS must be non-negative.
- Binary indicator columns stored as NUMBER(1) should accept only 0 or 1.
- Measurements such as filling time, flow rate and litres per person per day should be non-negative.

**Normalization:** Water-point details are stored in one table, while district and sector descriptions are maintained in their own tables. This avoids repeating geographical information for every water point.

### 3.2.4 REPORTERS

**Purpose:** Stores information about people who submit water fault reports.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| REPORTER_ID | NUMBER(10) | NOT NULL | PK |
| REPORTER_NAME | VARCHAR2(150) | NOT NULL | None |
| PHONE_NUMBER | VARCHAR2(20) | YES | None |

**Additional constraints:**
- `pk_reporters`: Primary key on REPORTER_ID.

**Normalization:** Reporter information is stored separately so that a reporter's details are not repeatedly stored in fault reports.

### 3.2.5 FAULT_TYPES

**Purpose:** Stores the categories of faults that can be reported.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| FAULT_TYPE_ID | NUMBER(10) | NOT NULL | PK |
| FAULT_TYPE_NAME | VARCHAR2(100) | NOT NULL | UQ |
| DESCRIPTION | VARCHAR2(500) | YES | None |

**Additional constraints:**
- `pk_fault_types`: Primary key on FAULT_TYPE_ID.
- `uq_fault_types_fault_type_name`: Unique FAULT_TYPE_NAME.

**Normalization:** Fault categories are maintained in a separate table to avoid repeating fault-type descriptions in every report.

### 3.2.6 FAULT_REPORTS

**Purpose:** Stores fault reports submitted about water points.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| FAULT_REPORT_ID | NUMBER(10) | NOT NULL | PK |
| WATER_POINT_ID | NUMBER(10) | NOT NULL | FK |
| REPORTER_ID | NUMBER(10) | YES | FK, nullable |
| FAULT_TYPE_ID | NUMBER(10) | NOT NULL | FK |
| REPORT_DATE | DATE | NOT NULL | None |
| FAULT_DESCRIPTION | VARCHAR2(1000) | NOT NULL | None |
| PRIORITY_LEVEL | VARCHAR2(20) | NOT NULL | CK |
| REPORT_STATUS | VARCHAR2(30) | DEFAULT 'Open' | NOT NULL, CK |

**Additional constraints:**
- `pk_fault_reports`: Primary key on FAULT_REPORT_ID.
- `fk_fault_reports_water_points`: References WATER_POINTS(WATER_POINT_ID).
- `fk_fault_reports_reporters`: References REPORTERS(REPORTER_ID), with ON DELETE SET NULL.
- `fk_fault_reports_fault_types`: References FAULT_TYPES(FAULT_TYPE_ID).
- `ck_fault_reports_priority_level`: Restricts priority to approved values.
- `ck_fault_reports_report_status`: Restricts report status to approved values.

**Normalization:** Reports reference water points, reporters and fault types through foreign keys. This avoids storing repeated descriptive information in the report table.

### 3.2.7 INSPECTIONS

**Purpose:** Stores inspection records and findings for water points.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| INSPECTION_ID | NUMBER(10) | NOT NULL | PK |
| WATER_POINT_ID | NUMBER(10) | NOT NULL | FK |
| FAULT_REPORT_ID | NUMBER(10) | YES | FK, nullable |
| INSPECTION_DATE | DATE | NOT NULL | None |
| INSPECTOR_NAME | VARCHAR2(150) | NOT NULL | None |
| FINDINGS | VARCHAR2(1000) | YES | None |
| RECOMMENDATIONS | VARCHAR2(1000) | YES | None |

**Additional constraints:**
- `pk_inspections`: Primary key on INSPECTION_ID.
- `fk_inspections_water_points`: References WATER_POINTS(WATER_POINT_ID).
- `fk_inspections_fault_reports`: References FAULT_REPORTS(FAULT_REPORT_ID), with ON DELETE SET NULL.

**Normalization:** Inspection records are stored separately from water-point and fault-report records. The optional fault-report foreign key allows inspections that are not linked to a particular fault report.

### 3.2.8 MAINTENANCE_TEAMS

**Purpose:** Stores information about teams responsible for maintaining and repairing water points.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| TEAM_ID | NUMBER(10) | NOT NULL | PK |
| TEAM_NAME | VARCHAR2(150) | NOT NULL | UQ |
| CONTACT_NUMBER | VARCHAR2(20) | YES | None |
| TEAM_DESCRIPTION | VARCHAR2(500) | YES | None |

**Additional constraints:**
- `pk_maintenance_teams`: Primary key on TEAM_ID.
- `uq_maintenance_teams_team_name`: Unique TEAM_NAME.

**Normalization:** Team information is stored once and referenced by team members and repair assignments.

### 3.2.9 TEAM_MEMBERS

**Purpose:** Stores individual members belonging to maintenance teams.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| TEAM_MEMBER_ID | NUMBER(10) | NOT NULL | PK |
| TEAM_ID | NUMBER(10) | NOT NULL | FK |
| MEMBER_NAME | VARCHAR2(150) | NOT NULL | None |
| PHONE_NUMBER | VARCHAR2(20) | YES | None |
| ROLE | VARCHAR2(100) | YES | None |

**Additional constraints:**
- `pk_team_members`: Primary key on TEAM_MEMBER_ID.
- `fk_team_members_maintenance_teams`: References MAINTENANCE_TEAMS(TEAM_ID), with ON DELETE CASCADE.

**Normalization:** Each team member is stored separately and connected to a maintenance team through TEAM_ID.

### 3.2.10 REPAIR_ASSIGNMENTS

**Purpose:** Stores assignments of reported faults to maintenance teams.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| ASSIGNMENT_ID | NUMBER(10) | NOT NULL | PK |
| FAULT_REPORT_ID | NUMBER(10) | NOT NULL | FK |
| TEAM_ID | NUMBER(10) | NOT NULL | FK |
| ASSIGNMENT_DATE | DATE | NOT NULL | None |
| EXPECTED_COMPLETION_DATE | DATE | YES | None |
| ASSIGNMENT_STATUS | VARCHAR2(30) | DEFAULT 'Pending' | NOT NULL, CK |

**Additional constraints:**
- `pk_repair_assignments`: Primary key on ASSIGNMENT_ID.
- `fk_repair_assignments_fault_reports`: References FAULT_REPORTS(FAULT_REPORT_ID).
- `fk_repair_assignments_maintenance_teams`: References MAINTENANCE_TEAMS(TEAM_ID).
- `ck_repair_assignments_status`: Restricts assignment status to approved values.

**Normalization:** Assignments are stored independently to allow a fault report to have multiple repair assignments and to maintain a separate record of the responsible team.

### 3.2.11 REPAIR_ACTIVITIES

**Purpose:** Stores activities performed during repair assignments.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| ACTIVITY_ID | NUMBER(10) | NOT NULL | PK |
| ASSIGNMENT_ID | NUMBER(10) | NOT NULL | FK |
| ACTIVITY_DATE | DATE | NOT NULL | None |
| ACTIVITY_DESCRIPTION | VARCHAR2(1000) | NOT NULL | None |
| ACTIVITY_STATUS | VARCHAR2(30) | DEFAULT 'Pending' | NOT NULL, CK |
| REMARKS | VARCHAR2(1000) | YES | None |

**Additional constraints:**
- `pk_repair_activities`: Primary key on ACTIVITY_ID.
- `fk_repair_activities_repair_assignments`: References REPAIR_ASSIGNMENTS(ASSIGNMENT_ID).
- `ck_repair_activities_status`: Restricts activity status to approved values.

**Normalization:** Repair activities are recorded separately so that one assignment can contain multiple activities without repeating assignment information.

### 3.2.12 MAINTENANCE_COSTS

**Purpose:** Stores expenses associated with repair assignments.

| Column | Oracle Data Type | Null? | Constraint |
|---|---|---|---|
| COST_ID | NUMBER(10) | NOT NULL | PK |
| ASSIGNMENT_ID | NUMBER(10) | NOT NULL | FK |
| COST_DATE | DATE | NOT NULL | None |
| COST_DESCRIPTION | VARCHAR2(500) | NOT NULL | None |
| AMOUNT | NUMBER(12,2) | NOT NULL | CK |
| RECORDED_BY | VARCHAR2(150) | NOT NULL | None |

**Additional constraints:**
- `pk_maintenance_costs`: Primary key on COST_ID.
- `fk_maintenance_costs_repair_assignments`: References REPAIR_ASSIGNMENTS(ASSIGNMENT_ID).
- `ck_maintenance_costs_amount`: AMOUNT must be non-negative.

**Normalization:** Each cost is recorded separately and linked to its repair assignment. This allows multiple cost records for one assignment without duplicating assignment details.

## 3.3 Referential Integrity and Delete Rules

The following referential actions are proposed for the database:

| Parent Table | Child Table | Delete Rule |
|---|---|---|
| DISTRICTS | SECTORS | NO ACTION |
| SECTORS | WATER_POINTS | NO ACTION |
| WATER_POINTS | FAULT_REPORTS | NO ACTION |
| REPORTERS | FAULT_REPORTS | ON DELETE SET NULL |
| FAULT_TYPES | FAULT_REPORTS | NO ACTION |
| WATER_POINTS | INSPECTIONS | NO ACTION |
| FAULT_REPORTS | INSPECTIONS | ON DELETE SET NULL |
| MAINTENANCE_TEAMS | TEAM_MEMBERS | ON DELETE CASCADE |
| FAULT_REPORTS | REPAIR_ASSIGNMENTS | NO ACTION |
| MAINTENANCE_TEAMS | REPAIR_ASSIGNMENTS | NO ACTION |
| REPAIR_ASSIGNMENTS | REPAIR_ACTIVITIES | NO ACTION |
| REPAIR_ASSIGNMENTS | MAINTENANCE_COSTS | NO ACTION |

**Explanation:** NO ACTION prevents deleting a parent record while dependent child records exist. ON DELETE SET NULL preserves the child record but removes its optional reference to the deleted parent. ON DELETE CASCADE deletes dependent team-member records when their maintenance team is deleted.

Oracle Database does not support ON UPDATE CASCADE. Primary-key updates will therefore be avoided by treating generated primary keys as stable identifiers. If a key correction is necessary, dependent foreign-key values must be updated in a controlled transaction while maintaining referential integrity.

## 3.4 Normalization and Third Normal Form (3NF)

The database is designed to follow Third Normal Form.

**First Normal Form (1NF):**
- Each table has a primary key.
- Each column stores a single value.
- Repeating groups are separated into individual records.

**Second Normal Form (2NF):**
- Each non-key attribute depends on the whole primary key.
- The design uses single-column surrogate primary keys for the main entities.
- Composite unique constraints identify additional business rules without replacing primary keys.

**Third Normal Form (3NF):**
- Non-key attributes depend on the key, the whole key, and nothing but the key.
- District details are stored in DISTRICTS, sector details in SECTORS, and water-point details in WATER_POINTS.
- Reporter and fault-type information are separated from FAULT_REPORTS.
- Maintenance-team details are separated from TEAM_MEMBERS and REPAIR_ASSIGNMENTS.
- Repair activities and maintenance costs are stored separately from REPAIR_ASSIGNMENTS.

This structure reduces unnecessary duplication and helps maintain data consistency.

## 3.5 Constraint Naming Convention

All database constraints will use the following naming convention:

| Constraint Type | Naming Convention | Example |
|---|---|---|
| Primary Key | pk_table | pk_districts |
| Foreign Key | fk_child_parent | fk_sectors_districts |
| Unique | uq_table_column | uq_fault_types_fault_type_name |
| Check | ck_table_column | ck_water_points_latitude |

Indexes will use the prefix `idx_`, and views will use the prefix `vw_`.

All constraints must be ENABLED and VALIDATED in Oracle Database.

**Implementation note:** The exact permitted values for priority levels and status fields must be agreed upon and applied consistently in the dictionary, CHECK constraints, and test scripts. Any proposed default values must also be verified against the final application requirements.
