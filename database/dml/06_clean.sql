-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda

MERGE INTO ookla_staging s
USING (SELECT ROWID rid FROM ookla_staging
       WHERE TRIM(ref_area_txt) IS NULL OR TRIM(obs_value_txt) IS NULL) d
ON (s.ROWID = d.rid)
WHEN MATCHED THEN DELETE;

-- Cleaning transformations are documented and repeatable in 07_load_tables.sql.
