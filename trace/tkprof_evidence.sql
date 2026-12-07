ALTER SESSION SET TRACEFILE_IDENTIFIER='NETPULSE_PERF';
ALTER SYSTEM SET timed_statistics=TRUE;
ALTER SESSION SET SQL_TRACE=TRUE;
SELECT COUNT(*),AVG(speed_mbps) FROM performance_measurements pm
JOIN geographic_areas ga ON ga.area_id=pm.area_id
JOIN network_types nt ON nt.network_id=pm.network_id
JOIN reporting_periods rp ON rp.period_id=pm.period_id
WHERE rp.report_year>=2020;
ALTER SESSION SET SQL_TRACE=FALSE;
