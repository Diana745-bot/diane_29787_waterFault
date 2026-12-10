
-- ============================================================
-- Script: 08_constraint_tests.sql
-- Project: Public Water Fault Tracking System
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Group: I
-- Purpose: Test database constraints
-- ============================================================

SET SERVEROUTPUT ON;

-- TEST 1: Verify primary key constraints
SELECT TABLE_NAME, CONSTRAINT_NAME, STATUS, VALIDATED
FROM USER_CONSTRAINTS
WHERE CONSTRAINT_TYPE = 'P'
ORDER BY TABLE_NAME;


-- TEST 2: Verify NOT NULL constraints
SELECT TABLE_NAME, COLUMN_NAME, NULLABLE
FROM USER_TAB_COLUMNS
WHERE TABLE_NAME IN (
    'DISTRICTS',
    'SECTORS',
    'WATER_POINTS'
)
AND NULLABLE = 'N'
ORDER BY TABLE_NAME, COLUMN_ID;


-- TEST 3: Verify foreign key constraints
SELECT TABLE_NAME, CONSTRAINT_NAME, STATUS, VALIDATED
FROM USER_CONSTRAINTS
WHERE CONSTRAINT_TYPE = 'R'
ORDER BY TABLE_NAME;


-- TEST 4: Verify CHECK constraints
SELECT TABLE_NAME, CONSTRAINT_NAME, SEARCH_CONDITION, STATUS
FROM USER_CONSTRAINTS
WHERE CONSTRAINT_TYPE = 'C'
AND TABLE_NAME IN (
    'DISTRICTS',
    'SECTORS',
    'WATER_POINTS'
)
ORDER BY TABLE_NAME, CONSTRAINT_NAME;


-- TEST 5: Verify UNIQUE constraints
SELECT TABLE_NAME, CONSTRAINT_NAME, STATUS
FROM USER_CONSTRAINTS
WHERE CONSTRAINT_TYPE = 'U'
ORDER BY TABLE_NAME;


-- TEST 6: Verify all constraints are enabled and validated
SELECT STATUS, VALIDATED, COUNT(*) AS TOTAL_CONSTRAINTS
FROM USER_CONSTRAINTS
GROUP BY STATUS, VALIDATED
ORDER BY STATUS, VALIDATED;


-- TEST 7: Check for invalid water-point indicators
SELECT COUNT(*) AS INVALID_FUNCTIONAL_VALUES
FROM WATER_POINTS
WHERE IS_FUNCTIONAL NOT IN (0,1);

-- TEST 8: Check for invalid coordinates
SELECT COUNT(*) AS INVALID_COORDINATES
FROM WATER_POINTS
WHERE LATITUDE NOT BETWEEN -90 AND 90
   OR LONGITUDE NOT BETWEEN -180 AND 180;


-- TEST 9: Check for orphan water points
SELECT COUNT(*) AS ORPHAN_WATER_POINTS
FROM WATER_POINTS W
LEFT JOIN SECTORS S
    ON W.SECTOR_ID = S.SECTOR_ID
WHERE S.SECTOR_ID IS NULL;


-- TEST 10: Verify primary key duplicates
SELECT COUNT(*) AS DUPLICATE_WATER_POINT_IDS
FROM (
    SELECT WATER_POINT_ID
    FROM WATER_POINTS
    GROUP BY WATER_POINT_ID
    HAVING COUNT(*) > 1
);

-- TEST 11: Reject invalid district ID (NULL primary key)
BEGIN
    INSERT INTO DISTRICTS (
        DISTRICT_ID,
        DISTRICT_NAME,
        COUNTRY_NAME
    )
    VALUES (
        NULL,
        'Test District',
        'Rwanda'
    );

    DBMS_OUTPUT.PUT_LINE('ERROR: NULL primary key was accepted.');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -1400 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: NULL primary key rejected.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
            RAISE;
        END IF;
END;
/

-- TEST 12: Reject invalid sector district reference
BEGIN
    INSERT INTO SECTORS (
        SECTOR_ID,
        DISTRICT_ID,
        SECTOR_NAME
    )
    VALUES (
        999999,
        999999,
        'Invalid Test Sector'
    );

    DBMS_OUTPUT.PUT_LINE('ERROR: Invalid foreign key was accepted.');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2291 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: Invalid foreign key rejected.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
            RAISE;
        END IF;
END;
/

-- TEST 13: Reject invalid functional indicator
DECLARE
    V_SECTOR_ID NUMBER;
BEGIN
    SELECT MIN(SECTOR_ID)
    INTO V_SECTOR_ID
    FROM SECTORS;

    INSERT INTO WATER_POINTS (
        WATER_POINT_ID,
        SECTOR_ID,
        IS_FUNCTIONAL
    )
    VALUES (
        999999,
        V_SECTOR_ID,
        5
    );

    DBMS_OUTPUT.PUT_LINE('ERROR: Invalid indicator was accepted.');
    ROLLBACK;
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2290 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: Invalid indicator rejected.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
            RAISE;
        END IF;
END;
/

