
/*
Student: UMUTONIWASE Diane
Student ID: 29787
Group: I
Project: Public Water Fault Tracking System

ARCHIVELOG EXPLANATION:
ARCHIVELOG mode is configured at the CDB level, not separately
for one PDB, because all PDBs share the CDB redo log infrastructure.
Enabling it therefore affects the entire CDB and its PDBs.
*/

-- Check archive log mode
ARCHIVE LOG LIST;

-- Verify archive destination
SHOW PARAMETER log_archive_dest_1;
