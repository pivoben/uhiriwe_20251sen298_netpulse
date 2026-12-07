-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
-- Each statement is expected to fail. Run and record the ORA error.
INSERT INTO reporting_periods(report_year) VALUES (1999);
INSERT INTO performance_measurements(area_id,network_id,period_id,aggregation_id,speed_mbps)
VALUES (0,0,0,0,-1);
INSERT INTO audit_logs(audit_user,table_name,operation,result) VALUES ('TEST','PERFORMANCE_MEASUREMENTS','EXECUTE','DENIED');
