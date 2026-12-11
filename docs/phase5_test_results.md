
# Phase V – PL/SQL Testing Results

**Student:** UMUTONIWASE Diane  
**Student ID:** 29787  
**Group:** I  
**Project:** Public Water Fault Tracking System

## 1. Procedures

| Procedure | Test performed | Expected result | Actual result |
|---|---|---|---|
| PR_REGISTER_FAULT_REPORT | Register a valid fault | Fault report inserted | Passed |
| PR_ASSIGN_REPAIR_TEAM | Assign a valid team | Assignment created | Passed |
| PR_RECORD_REPAIR_ACTIVITY | Record a repair activity | Activity recorded | Passed |
| PR_UPDATE_FAULT_STATUS | Update fault status | Status updated | Passed |
| PR_DISPLAY_FAULTS_BULK | Retrieve fault reports | Reports processed in batches | 2 reports processed |

## 2. Functions

| Function | Test performed | Expected result | Actual result |
|---|---|---|---|
| FN_GET_FAULT_AGE_DAYS | Calculate report age | Number of days returned | 0 days |
| FN_VALIDATE_WATER_POINT | Existing and missing IDs | 1 for existing, 0 for missing | Passed |
| FN_GET_OPEN_FAULT_COUNT | Count open reports | Match independent SQL count | 1 at test time |
| FN_CALCULATE_REPAIR_COST | Calculate assignment cost | Match independent SQL sum | 0 at test time |

## 3. Package

| Component | Test performed | Expected result | Actual result |
|---|---|---|---|
| REGISTER_FAULT | Register through package | New report created | Passed; ID 4 |
| COUNT_OPEN_FAULTS | Count open reports | Return open report count | 2 |

The package also includes a private priority-validation procedure.

## 4. Window Functions

| Function | Expected result | Actual result |
|---|---|---|
| ROW_NUMBER() | Sequential row numbers | Passed |
| RANK() | Priority ranking | Passed |
| COUNT() OVER | Count reports by status | Passed |
| LAG() | Previous report date | Passed |

## 5. Exception Handling

Six exception tests were executed.

| Test | Expected result | Actual result |
|---|---|---|
| Missing fault report | Error handled | Passed |
| Empty fault description | Rejected | Passed |
| Past completion date | Rejected | Passed |
| Empty activity description | Rejected | Passed |
| Invalid fault status | Rejected | Passed |
| Invalid package priority | Rejected | Passed |

**Overall result:** All six exception tests passed.

## 6. Transaction Management

| Transaction operation | Expected result | Actual result |
|---|---|---|
| SAVEPOINT | Mark transaction position | Passed |
| ROLLBACK TO SAVEPOINT | Restore original status | Passed |
| ROLLBACK after invalid update | No partial change | Passed |
| COMMIT | Permanently save test record | Passed |

The committed demonstration records were subsequently removed. Verification returned zero remaining demonstration records.

## 7. Compilation Verification

The following database objects were verified as VALID:

- 5 procedures
- 4 functions
- 1 package specification
- 1 package body

**Total: 11 valid PL/SQL objects.**

## 8. Conclusion

Phase V implemented and tested the stored procedures, functions, package, explicit cursor with BULK COLLECT, analytical window functions, exception handling, and transaction management for the Public Water Fault Tracking System.

All recorded tests passed successfully.
