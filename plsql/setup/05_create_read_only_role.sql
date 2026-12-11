
-- =========================================================
-- Student: UMUTONIWASE Diane
-- Student ID: 29787
-- Project: Public Water Fault Tracking System
-- Phase VI: Role-Based Access Control
-- =========================================================

-- Create a read-only application role
CREATE ROLE WATER_FAULT_VIEWER;

-- Allow the role to view fault reports
GRANT SELECT ON FAULT_REPORTS
TO WATER_FAULT_VIEWER;

-- Allow the role to view water points
GRANT SELECT ON WATER_POINTS
TO WATER_FAULT_VIEWER;
