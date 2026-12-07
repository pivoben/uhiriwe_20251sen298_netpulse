-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda

MERGE INTO geographic_areas d
USING (SELECT DISTINCT TRIM(ref_area_txt) area_code FROM ookla_staging
       WHERE TRIM(ref_area_txt) IS NOT NULL) s
ON (d.area_code = s.area_code)
WHEN NOT MATCHED THEN INSERT (area_code, area_name)
  VALUES (s.area_code, s.area_code);

MERGE INTO aggregation_types d
USING (SELECT DISTINCT TRIM(comp_breakdown_1_txt) aggregation_code
       FROM ookla_staging WHERE comp_breakdown_1_txt IS NOT NULL) s
ON (d.aggregation_code = s.aggregation_code)
WHEN NOT MATCHED THEN INSERT (aggregation_code) VALUES (s.aggregation_code);

MERGE INTO reporting_periods d
USING (SELECT DISTINCT TO_NUMBER(TRIM(time_period_txt)) report_year
       FROM ookla_staging WHERE TRIM(time_period_txt) IS NOT NULL) s
ON (d.report_year = s.report_year)
WHEN NOT MATCHED THEN INSERT (report_year) VALUES (s.report_year);

MERGE INTO network_types d
USING (SELECT 'FIXED' network_code, 'Fixed broadband' network_name FROM dual UNION ALL
       SELECT 'MOBILE','Mobile broadband' FROM dual) s
ON (d.network_code = s.network_code)
WHEN NOT MATCHED THEN INSERT (network_code,network_name) VALUES (s.network_code,s.network_name);

INSERT INTO import_batches(source_file,record_count,status)
VALUES ('OOKLA_ST.csv',(SELECT COUNT(*) FROM ookla_staging),'LOADED');

INSERT INTO performance_measurements(area_id,network_id,period_id,aggregation_id,batch_id,speed_mbps,observation_status)
SELECT ga.area_id,
       CASE WHEN TRIM(s.indicator_txt) LIKE '%FIX%' THEN
         (SELECT network_id FROM network_types WHERE network_code='FIXED')
       ELSE (SELECT network_id FROM network_types WHERE network_code='MOBILE') END,
       rp.period_id, at.aggregation_id,
       (SELECT MAX(batch_id) FROM import_batches),
       TO_NUMBER(TRIM(s.obs_value_txt)), TRIM(s.obs_status_txt)
FROM ookla_staging s
JOIN geographic_areas ga ON ga.area_code = TRIM(s.ref_area_txt)
JOIN reporting_periods rp ON rp.report_year = TO_NUMBER(TRIM(s.time_period_txt))
JOIN aggregation_types at ON at.aggregation_code = TRIM(s.comp_breakdown_1_txt)
WHERE TRIM(s.obs_value_txt) IS NOT NULL
  AND TO_NUMBER(TRIM(s.obs_value_txt)) >= 0;

COMMIT;
