-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
-- Run inside i_298uhiriwe_netpulse_db.
ALTER SESSION SET CONTAINER = i_298uhiriwe_netpulse_db;

CREATE TABLESPACE netpulse_data
  DATAFILE 'netpulse_data01.dbf' SIZE 100M
  AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

CREATE TABLESPACE netpulse_idx
  DATAFILE 'netpulse_idx01.dbf' SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

CREATE TEMPORARY TABLESPACE netpulse_temp
  TEMPFILE 'netpulse_temp01.dbf' SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

ALTER USER netpulse_admin DEFAULT TABLESPACE netpulse_data;
ALTER USER netpulse_admin TEMPORARY TABLESPACE netpulse_temp;
ALTER USER netpulse_admin QUOTA UNLIMITED ON netpulse_data;
ALTER USER netpulse_admin QUOTA UNLIMITED ON netpulse_idx;
