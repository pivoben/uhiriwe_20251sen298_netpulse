-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
-- Archive logging is a CDB/root setting, not a PDB setting. A PDB has no
-- independent archive-log mode and shares the CDB redo destination.
-- Enabling ARCHIVELOG therefore requires SYSDBA and a CDB restart.
-- Do not run SHUTDOWN or ALTER DATABASE ARCHIVELOG on a shared lab server.

SELECT log_mode FROM v$database;

-- Local lab installation only:
-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;
