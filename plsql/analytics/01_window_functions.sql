-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda

-- 1. Rank Rwanda-like areas by average speed
SELECT area_code, average_mbps,
       RANK() OVER (ORDER BY average_mbps DESC) speed_rank
FROM (SELECT ga.area_code, AVG(pm.speed_mbps) average_mbps
      FROM performance_measurements pm JOIN geographic_areas ga ON ga.area_id=pm.area_id
      GROUP BY ga.area_code);

-- 2. Compare each period with the previous period
SELECT report_year, average_mbps,
       LAG(average_mbps) OVER (ORDER BY report_year) previous_average,
       average_mbps-LAG(average_mbps) OVER (ORDER BY report_year) yearly_change
FROM (SELECT rp.report_year, AVG(pm.speed_mbps) average_mbps
      FROM performance_measurements pm JOIN reporting_periods rp ON rp.period_id=pm.period_id
      GROUP BY rp.report_year);

-- 3. Running average over reporting periods
SELECT report_year, average_mbps,
       AVG(average_mbps) OVER (ORDER BY report_year ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) running_average
FROM (SELECT rp.report_year, AVG(pm.speed_mbps) average_mbps
      FROM performance_measurements pm JOIN reporting_periods rp ON rp.period_id=pm.period_id
      GROUP BY rp.report_year);

-- 4. Row number by network and speed
SELECT network_name,speed_mbps,
       ROW_NUMBER() OVER (PARTITION BY network_name ORDER BY speed_mbps DESC) network_rank
FROM vw_performance_report;
