-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
-- Create the NetPulse PDB. Run as SYS/SYSTEM in the CDB.
-- PDB name is shortened and matches the 30-character rule.

CREATE PLUGGABLE DATABASE i_298uhiriwe_netpulse_db
  ADMIN USER netpulse_admin IDENTIFIED BY Uhiriwe
  FILE_NAME_CONVERT = ('PDBSEED','i_298uhiriwe_netpulse_db');

ALTER PLUGGABLE DATABASE i_298uhiriwe_netpulse_db OPEN;
ALTER PLUGGABLE DATABASE i_298uhiriwe_netpulse_db SAVE STATE;
