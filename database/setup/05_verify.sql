-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
SELECT name, open_mode FROM v$pdbs WHERE name = 'I_298UHIRIWE_NETPULSE_DB';

SELECT username, default_tablespace, temporary_tablespace
FROM dba_users WHERE username = 'NETPULSE_ADMIN';

SELECT tablespace_name, bytes/1024/1024 AS size_mb,
       status, contents
FROM dba_tablespaces
WHERE tablespace_name LIKE 'NETPULSE_%';

SELECT tablespace_name, file_name, bytes/1024/1024 AS size_mb,
       autoextensible, maxbytes/1024/1024 AS max_mb
FROM dba_data_files;

SELECT log_mode FROM v$database;
