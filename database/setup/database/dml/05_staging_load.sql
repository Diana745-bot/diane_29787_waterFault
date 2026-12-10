```sql
/*
    File: 05_staging_load.sql
    Project: Public Water Fault Tracking System
    Student: UMUTONIWASE Diane
    Student ID: 29787
    Group: I
    Phase: IV - Staging Data Loading

    Purpose:
    Create a staging table for importing the cleaned
    Water For People Rwanda 2021 dataset.

    Important:
    All staging columns use VARCHAR2 so that raw values
    can be imported before cleaning and conversion.
*/

-- =============================================
-- 1. CREATE STAGING TABLE
-- =============================================

CREATE TABLE STG_WATER_POINTS (
    INSTANCE_ID                         VARCHAR2(4000),
    SOURCE_DATE                         VARCHAR2(4000),
    UNIQUE_ID                           VARCHAR2(4000),
    LATITUDE                            VARCHAR2(4000),
    LONGITUDE                           VARCHAR2(4000),
    ELEVATION                           VARCHAR2(4000),
    GEO_LEVEL_1                         VARCHAR2(4000),
    GEO_LEVEL_2                         VARCHAR2(4000),
    GEO_LEVEL_3                         VARCHAR2(4000),
    GEO_LEVEL_4                         VARCHAR2(4000),
    GEO_LEVEL_5                         VARCHAR2(4000),
    GEO_LEVEL_6                         VARCHAR2(4000),
    GEO_LEVEL_7                         VARCHAR2(4000),
    SERVICE_LEVEL_SCORE                 VARCHAR2(4000),
    SERVICE_LEVEL                       VARCHAR2(4000),
    IMPROVED_WATER_POINT                 VARCHAR2(4000),
    TECHNOLOGY_IMPROVED                 VARCHAR2(4000),
    TECHNOLOGY_UNIMPROVED               VARCHAR2(4000),
    IS_FUNCTIONAL                       VARCHAR2(4000),
    SOURCE_PROTECTED                    VARCHAR2(4000),
    NUMBER_OF_USERS                     VARCHAR2(4000),
    USERS_MEET_STANDARDS                VARCHAR2(4000),
    IS_OUT_OF_SERVICE_OR_BROKEN         VARCHAR2(4000),
    BREAKAGE_FREQUENCY_MEETS_STANDARD   VARCHAR2(4000),
    BREAKAGE_DURATION_MEETS_STANDARD    VARCHAR2(4000),
    OUT_OF_SERVICE_WITHIN_STANDARD      VARCHAR2(4000),
    WATER_AVAILABLE_ON_VISIT            VARCHAR2(4000),
    SECONDS_TO_FILL_20L                 VARCHAR2(4000),
    PIPED_OR_HANDPUMP                   VARCHAR2(4000),
    HANDPUMP_FLOW_RATE                  VARCHAR2(4000),
    LITERS_PER_PERSON_PER_DAY           VARCHAR2(4000),
    QUANTITY_MEETS_STANDARD             VARCHAR2(4000),
    ECOLI_MEETS_STANDARD                VARCHAR2(4000),
    RESIDUAL_CHLORINE_MEETS_STANDARD    VARCHAR2(4000),
    BACTERIA_MEETS_STANDARD             VARCHAR2(4000),
    OTHER_CONTAMINANT                   VARCHAR2(4000),
    OTHER_CONTAMINANT_MEETS_STANDARD    VARCHAR2(4000),
    WATER_QUALITY_MEETS_STANDARD        VARCHAR2(4000),
    OVERALL_CONDITION                   VARCHAR2(4000)
)
TABLESPACE WATERFAULT_DATA;


-- =============================================
-- 2. VERIFY STAGING TABLE
-- =============================================

SELECT
    TABLE_NAME,
    TABLESPACE_NAME
FROM USER_TABLES
WHERE TABLE_NAME = 'STG_WATER_POINTS';


-- =============================================
-- 3. VERIFY STAGING COLUMNS
-- =============================================

SELECT
    COLUMN_ID,
    COLUMN_NAME,
    DATA_TYPE,
    DATA_LENGTH
FROM USER_TAB_COLUMNS
WHERE TABLE_NAME = 'STG_WATER_POINTS'
ORDER BY COLUMN_ID;


-- =============================================
-- 4. CHECK IMPORTED ROW COUNT
-- Run after importing the Excel data.
-- =============================================

SELECT COUNT(*) AS STAGING_ROW_COUNT
FROM STG_WATER_POINTS;
```
