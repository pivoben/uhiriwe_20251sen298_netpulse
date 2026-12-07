-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
SELECT audit_user, audit_time, table_name, operation, result, details
FROM audit_logs ORDER BY audit_time DESC;

SELECT result, COUNT(*) attempt_count FROM audit_logs GROUP BY result;
