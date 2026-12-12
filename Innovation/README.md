# Innovation – Oracle APEX Interface

## 1. Introduction

The innovation for the Public Water Fault Tracking System is a web-based interface developed using Oracle Application Express (APEX) and connected to the Oracle database.

The application provides authorized users with a user-friendly way to access and manage water fault information while relying on PL/SQL for database operations and business rules.

## 2. Main Features

The Oracle APEX application provides the following pages and functions:

- **Fault Reports:** View registered water fault reports.
- **Water Points:** View public water points stored in the database.
- **Repair Assignments:** View maintenance team assignments.
- **Repair Progress:** Monitor recorded repair activities.
- **Register Fault:** Submit new fault reports through an online form.

## 3. Database Integration

The application is connected to the `I_29787_DIANE_WATERFAULT_DB` Oracle Pluggable Database and uses the `DIANE_ADMIN` schema.

Oracle APEX retrieves and displays information from the database tables. The Register Fault page calls the existing PL/SQL procedure `PR_REGISTER_FAULT_REPORT` to validate and register new reports.

This approach keeps the database operations and business rules in PL/SQL while Oracle APEX provides the user interface.

## 4. Implementation and Testing

The Oracle APEX application was successfully created and connected to the project database.

The Register Fault form was tested by submitting a fault report through the application. The application displayed a success message with the generated report ID.

The submitted record was then verified directly in the Oracle database, confirming that the application successfully stores real data.

## 5. How to Run the Application

1. Ensure that the Oracle Database and the project PDB are running.
2. Start Oracle REST Data Services (ORDS) using the configured ORDS installation.
3. Open a web browser.
4. Visit `http://localhost:8080/ords/`.
5. Open Oracle APEX and sign in to the `WATER_FAULT_TRACKING` workspace.
6. Run the **Public Water Fault Tracking System** application.

**Note:** ORDS must remain running while accessing the application locally.

## 6. Screenshots

Screenshots demonstrating the application pages and successful fault registration are stored in the `innovation/screenshots/` folder.

## 7. Implementation Status

**Implemented and tested.** The Oracle APEX interface is connected to the project Oracle database, and fault registration has been successfully tested with database verification.
