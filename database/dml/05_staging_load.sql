-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda

CREATE TABLE ookla_staging (
  structure_txt VARCHAR2(20), structure_id_txt VARCHAR2(100), action_txt VARCHAR2(10),
  freq_txt VARCHAR2(10), ref_area_txt VARCHAR2(20), indicator_txt VARCHAR2(100),
  sex_txt VARCHAR2(20), age_txt VARCHAR2(20), urbanisation_txt VARCHAR2(20),
  comp_breakdown_1_txt VARCHAR2(20), comp_breakdown_2_txt VARCHAR2(20),
  comp_breakdown_3_txt VARCHAR2(20), time_period_txt VARCHAR2(20), obs_value_txt VARCHAR2(30),
  obs_status_txt VARCHAR2(20), obs_conf_txt VARCHAR2(20), unit_measure_txt VARCHAR2(20),
  unit_mult_txt VARCHAR2(20), unit_type_txt VARCHAR2(20), agg_method_txt VARCHAR2(20),
  decimals_txt VARCHAR2(20), time_format_txt VARCHAR2(20), database_id_txt VARCHAR2(50)
) TABLESPACE netpulse_data;

-- Load data/raw/OOKLA_ST.csv through SQL Developer Data Import, SQL*Loader,
-- or an external table. This staging table keeps every source column as text.
