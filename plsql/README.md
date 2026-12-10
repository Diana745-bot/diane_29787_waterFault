# Phase V — PL/SQL Development

**Student Name:** UMUTONIWASE Diane  
**Student ID:** 29787  
**Group:** I  
**Project:** Public Water Fault Tracking System  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Instructor:** Eric Maniraguha  
**Academic Year:** 2026–2027

---

## 1. Project Overview

The Public Water Fault Tracking System manages water points, fault reports, inspections, maintenance teams, repair assignments, repair activities and maintenance costs.

Phase V implements the database business logic using PL/SQL procedures, functions, packages, explicit cursors, bulk processing, analytical window functions, exception handling and transaction control.

The implementation will use the Phase IV tables in the PDB `I_29787_DIANE_WATERFAULT_DB`.

## 2. Design Questions

### Question 1: Which business problem does each procedure and function solve, and why should that logic live in the database rather than in the application?

The procedures will perform the following business operations:

| Procedure | Business problem solved |
|---|---|
| `PR_REGISTER_FAULT_REPORT` | Registers a resident's fault report for an existing water point. |
| `PR_ASSIGN_REPAIR_TEAM` | Assigns a maintenance team to a fault report and updates its status. |
| `PR_RECORD_REPAIR_ACTIVITY` | Records work performed by a maintenance team. |
| `PR_UPDATE_FAULT_STATUS` | Changes a fault report's status as it progresses toward resolution. |

The functions will provide reusable calculations and lookups:

| Function | Purpose |
|---|---|
| `FN_GET_FAULT_AGE_DAYS` | Calculates how many days have passed since a fault was reported. |
| `FN_VALIDATE_WATER_POINT` | Checks whether a water point exists and is eligible for fault reporting. |
| `FN_GET_OPEN_FAULT_COUNT` | Counts unresolved fault reports for a water point. |
| `FN_CALCULATE_REPAIR_COST` | Calculates the total recorded maintenance cost for a repair assignment. |

This logic belongs in the database because it protects data integrity, centralizes business rules and ensures that different applications or users follow the same rules.

### Question 2: How will the code keep working if a column's data type or size changes later?

I will use `%TYPE` to declare variables and parameters based on existing table columns. I will use `%ROWTYPE` when a complete table row is required.

For example:

```sql
v_report_status FAULT_REPORTS.REPORT_STATUS%TYPE;
```

This allows the variable to adapt when the referenced column's data type or size changes.

### Question 3: Which values might change in the future, and how will hardcoding be avoided?

Values that may change include fault priorities, report statuses, assignment statuses and activity statuses.

I will centralize reusable values as package constants and validate them against the rules established in the database. Where values are maintained in lookup tables, the code will retrieve them from those tables rather than duplicate them.

The design will also avoid hardcoding generated identifiers, since Oracle sequences will generate primary keys.

### Question 4: Which Oracle errors can each subprogram raise, and how will users receive understandable messages?

The implementation will handle errors such as:

- `NO_DATA_FOUND` when a requested record does not exist.
- `DUP_VAL_ON_INDEX` when a duplicate value violates a unique constraint.
- `INVALID_NUMBER` when an invalid numeric conversion occurs.
- `VALUE_ERROR` when a value is incompatible with a variable.
- `TOO_MANY_ROWS` when a query expected to return one row returns several.
- `OTHERS` for unexpected errors.

User-defined exceptions will handle business-rule violations such as assigning a team to a nonexistent fault report or registering a fault for an invalid water point.

The code will use meaningful messages and preserve the original Oracle error information where appropriate.

### Question 5: Where should each COMMIT happen?

The calling program or test script will control the final `COMMIT` or `ROLLBACK`.

Individual procedures will not commit successful operations automatically. This allows several related operations to be treated as one transaction.

Where an operation contains several dependent changes, I will use `SAVEPOINT` and `ROLLBACK TO SAVEPOINT` to undo partial changes if the operation fails.

### Question 6: What does each window-function result tell you about the business?

Four analytical queries will answer important business questions:

| Analytical query | Business question and decision |
|---|---|
| `01_water_points_by_users.sql` | Which water points serve the largest populations within each district? This helps prioritize monitoring and resources. |
| `02_fault_report_trends.sql` | How does the number of reported faults in each month compare with the previous month? This helps identify increasing or decreasing fault trends. |
| `03_running_maintenance_costs.sql` | How do maintenance costs accumulate over time for each repair assignment? This supports cost monitoring. |
| `04_latest_water_point_inspections.sql` | What is the most recent inspection for each water point? This helps identify water points needing follow-up. |

The queries will use appropriate window functions such as `RANK`, `LAG`, `SUM OVER` and `ROW_NUMBER`.

### Question 7: How will I prove that every object compiles without errors?

I will compile the procedures, functions, package specifications and package bodies in the required execution order.

I will verify compilation using Oracle's `USER_OBJECTS` and `USER_ERRORS` dictionary views.

A final compilation test will demonstrate that all required PL/SQL objects have a `VALID` status and no compilation errors.

### Question 8: What naming convention will I use, and why?

I will use consistent prefixes to make database objects easy to identify and maintain.

| Object | Naming convention | Example |
|---|---|---|
| Procedure | `PR_` | `PR_REGISTER_FAULT_REPORT` |
| Function | `FN_` | `FN_GET_FAULT_AGE_DAYS` |
| Package | `PKG_` | `PKG_WATER_FAULTS` |
| Cursor | `CUR_` | `CUR_OVERDUE_ASSIGNMENTS` |
| Exception | `EX_` | `EX_INVALID_WATER_POINT` |
| Parameter | `P_` | `P_FAULT_REPORT_ID` |
| Local variable | `V_` | `V_REPORT_STATUS` |
| Constant | `C_` | `C_STATUS_OPEN` |

A consistent naming convention improves readability, reduces confusion and makes the code easier to maintain.

## 3. Package Design

The package will be named `PKG_WATER_FAULTS`.

Its public interface will group the main fault-reporting and repair operations, including the four procedures and reusable functions.

A private helper procedure or function will remain inside the package body. It will perform internal validation and will not be accessible directly to other database users.

The package will provide one organized interface for the system's business logic.

## 4. Explicit Cursor and Bulk Processing

An explicit cursor named `CUR_OVERDUE_ASSIGNMENTS` will identify repair assignments that require follow-up.

The implementation will use `BULK COLLECT` to retrieve multiple eligible assignment records and `FORALL` to process updates in batches.

This approach reduces repeated communication between the PL/SQL engine and SQL engine when many records must be processed.

## 5. Exception Handling

Every procedure and function will include appropriate exception handling.

The implementation will distinguish between:

- Predefined Oracle exceptions.
- User-defined business exceptions.
- Unexpected errors.

Error messages will explain what went wrong without exposing unnecessary technical details to the user.

## 6. Transaction Management

Related database operations must succeed or fail together.

For example, assigning a maintenance team may require inserting a repair assignment and updating the related fault report status.

The implementation will use:

- `SAVEPOINT` to mark a safe point before dependent changes.
- `ROLLBACK TO SAVEPOINT` to undo partial changes after failure.
- `COMMIT` in the calling program after successful completion.
- `ROLLBACK` when the overall transaction must be cancelled.

A test will deliberately cause a failure part-way through an operation and verify that no partial changes remain.

## 7. Testing Strategy

Every procedure and function will be tested using:

1. Normal inputs that should succeed.
2. Boundary and edge-case inputs.
3. Invalid inputs that should be rejected.
4. Expected results compared with actual results.
5. Transaction rollback tests to verify that failed operations do not leave partial data.

Test scripts and results will be stored in the `tests/` directory, with screenshots showing the active PDB.

## 8. Planned Deliverable Structure

```text
plsql/
├── README.md
├── procedures/
│   ├── 01_register_fault_report.sql
│   ├── 02_assign_repair_team.sql
│   ├── 03_record_repair_activity.sql
│   └── 04_update_fault_status.sql
├── functions/
│   ├── 05_fn_get_fault_age_days.sql
│   ├── 06_fn_validate_water_point.sql
│   ├── 07_fn_get_open_fault_count.sql
│   └── 08_fn_calculate_repair_cost.sql
├── packages/
│   ├── 09_pkg_water_faults_spec.sql
│   └── 10_pkg_water_faults_body.sql
└── analytics/
    ├── 01_water_points_by_users.sql
    ├── 02_fault_report_trends.sql
    ├── 03_running_maintenance_costs.sql
    └── 04_latest_water_point_inspections.sql
```

The test scripts and recorded results will be maintained in the project's `tests/` directory, while screenshots will be stored in `screenshots/`.

---

**Conclusion**

Phase V will transform the Phase IV database structure into a functional Public Water Fault Tracking System by implementing reusable business logic, reliable transaction management, meaningful analytical queries and comprehensive testing.
