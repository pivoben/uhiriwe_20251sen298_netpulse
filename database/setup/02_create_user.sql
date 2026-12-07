-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
-- Run inside i_298uhiriwe_netpulse_db.
ALTER SESSION SET CONTAINER = i_298uhiriwe_netpulse_db;

CREATE USER netpulse_admin IDENTIFIED BY Uhiriwe;
GRANT DBA TO netpulse_admin;
ALTER USER netpulse_admin DEFAULT TABLESPACE netpulse_data TEMPORARY TABLESPACE netpulse_temp;
