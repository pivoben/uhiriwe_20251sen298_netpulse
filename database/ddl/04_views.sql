-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda

CREATE OR REPLACE VIEW vw_performance_report AS
SELECT ga.area_code, ga.area_name, nt.network_name, rp.report_year,
       at.aggregation_code, pm.speed_mbps, pm.observation_status
FROM performance_measurements pm
JOIN geographic_areas ga ON ga.area_id = pm.area_id
JOIN network_types nt ON nt.network_id = pm.network_id
JOIN reporting_periods rp ON rp.period_id = pm.period_id
JOIN aggregation_types at ON at.aggregation_id = pm.aggregation_id;

CREATE OR REPLACE VIEW vw_year_network_summary AS
SELECT rp.report_year, nt.network_name,
       COUNT(*) AS measurement_count,
       ROUND(AVG(pm.speed_mbps),2) AS average_mbps,
       ROUND(MIN(pm.speed_mbps),2) AS minimum_mbps,
       ROUND(MAX(pm.speed_mbps),2) AS maximum_mbps
FROM performance_measurements pm
JOIN reporting_periods rp ON rp.period_id = pm.period_id
JOIN network_types nt ON nt.network_id = pm.network_id
GROUP BY rp.report_year, nt.network_name;

CREATE OR REPLACE VIEW vw_readonly_alerts AS
SELECT alert_id, severity, alert_message, created_at
FROM performance_alerts
WITH READ ONLY;
