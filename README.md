# Public Water Fault Tracking System

## 1. Project Overview

The Public Water Fault Tracking System is a database project developed to improve how faults at public water points are reported, recorded, assigned and repaired.

The system helps manage water point information, fault reports, inspections, maintenance teams and repair activities.

It uses Oracle Database and PL/SQL for storing and managing information. Oracle APEX provides a web-based interface for users.

## 2. Project Objectives

The main objectives are to:

- Store information about public water points.
- Register and track reported water faults.
- Record inspections and repair activities.
- Manage maintenance teams and repair assignments.
- Track maintenance costs.
- Protect database information and record important activities.

## 3. Technologies Used

- **Oracle Database 21c:** Database management.
- **PL/SQL:** Procedures, functions, packages, triggers and business rules.
- **Oracle SQL Developer:** Database development and testing.
- **Oracle APEX 24.2:** Web application interface.
- **Oracle REST Data Services (ORDS):** Connects the APEX application to the database.
- **GitHub:** Project source code and documentation.
- **diagrams.net (draw.io):** Business process and database diagrams.

## 4. Project Phases

### Phase I – Business Process Modeling

The project business process describes how residents report water faults, how reports are recorded and reviewed, and how maintenance teams handle repairs.

**Supporting documents:**
- [Business Process Diagram (PDF)](docs/business_process/business_process_diagram.pdf)
- [Business Process Explanation (PDF)](docs/business_process/business_process_explanation.pdf)

### Phase II – Data Collection and Database Design

The project used the Water For People Rwanda 2021 dataset.

Data preparation included:
- 2,062 original records.
- One incomplete record removed.
- 2,061 cleaned records.
- 2,061 unique IDs.
- Latitude and longitude information checked.

The database design includes tables for water points, districts, sectors and other project information.

### Phase III – Database Setup

The project Oracle Pluggable Database (PDB) was created and configured.

Database name: `I_29787_DIANE_WATERFAULT_DB`

Main schema: `DIANE_ADMIN`

Tablespaces were created to organize database storage.

### Phase IV – Tables and Data Loading

The database tables and relationships were created. The prepared water point data was loaded into the database using staging and clean staging tables.

### Phase V – PL/SQL Development

The project includes:

- Procedures for database operations.
- Functions for calculations and validation.
- Packages for grouping related operations.
- Cursors for processing records.
- Analytical queries for examining data.
- Transaction management and exception handling.

### Phase VI – Security and Auditing

Security features were implemented and tested, including:

- Restrictions on selected operations during weekdays and configured holidays.
- Weekend operation testing.
- Audit logging.
- A read-only database role.
- SQL injection protection testing.
- SQL performance tracing and analysis.

The Phase VI report is available in `docs/phase6_report.pdf`.

### Phase VII – Innovation and Final Documentation

Oracle APEX was used to develop a web application connected to the project database.

The application includes:

1. Fault Reports – View registered fault reports.
2. Water Points – View public water points.
3. Repair Assignments – View maintenance team assignments.
4. Repair Progress – View recorded repair activities.
5. Register Fault – Submit new fault reports.

The Register Fault page calls the PL/SQL procedure `PR_REGISTER_FAULT_REPORT`. A submitted report was successfully saved and verified in the Oracle database.

More information is available in [Innovation Documentation](innovation/README.md).

## 5. Database Features

The database manages information about:

- Water points.
- Districts and sectors.
- Reporters.
- Fault types and fault reports.
- Inspections.
- Maintenance teams and team members.
- Repair assignments and activities.
- Maintenance costs.
- Audit records.

## 6. How to Run the Application

The application runs locally using Oracle Database, ORDS and Oracle APEX.

1. Start Oracle Database and make sure the project PDB is open.
2. Start ORDS using the configured installation.
3. Open a web browser.
4. Visit `http://localhost:8080/ords/`.
5. Open Oracle APEX.
6. Sign in to the `WATER_FAULT_TRACKING` workspace.
7. Open the Public Water Fault Tracking System application.

**Note:** ORDS must remain running while using the local application. Database and workspace login details should be kept private and should not be committed to GitHub.

## 7. Project Challenges

Some of the challenges encountered during development included:

- Configuring the Oracle database and project PDB.
- Setting up SQL Developer and Java.
- Loading and cleaning the source dataset.
- Developing and testing PL/SQL programs.
- Implementing database security and audit features.
- Installing and connecting Oracle APEX and ORDS.
- Connecting the APEX forms to existing PL/SQL procedures.

These challenges were addressed through testing, configuration and troubleshooting.

## 8. Future Improvements

Possible future improvements include:

- Adding user login roles for different staff members.
- Adding dashboards and charts for fault reports.
- Sending notifications when new faults are reported.
- Adding maps to show the locations of faulty water points.
- Providing more detailed repair and maintenance reports.

## 9. Project Information

**Project Title:** Public Water Fault Tracking System

**Student:** UMUTONIWASE Diane

**Student ID:** 29787

**Group:** I

**Institution:** Adventist University of Central Africa (AUCA)

**Program:** Software Engineering

**Database:** Oracle Database 21c

**Innovation:** Oracle APEX Web Application

## 10. Conclusion

The Public Water Fault Tracking System provides a structured way to record and manage public water point faults and repair activities.

The project combines Oracle Database, PL/SQL and Oracle APEX to store information, apply business rules, protect data and provide a simple interface for managing water faults.
