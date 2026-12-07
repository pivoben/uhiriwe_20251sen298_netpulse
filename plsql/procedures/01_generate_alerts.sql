-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
CREATE OR REPLACE PROCEDURE pr_generate_alerts(
  p_network_code IN VARCHAR2,
  p_period_year IN NUMBER,
  p_rows_created OUT NUMBER
) AS
  e_bad_input EXCEPTION;
  v_threshold NUMBER;
BEGIN
  IF p_network_code IS NULL OR p_period_year IS NULL THEN RAISE e_bad_input; END IF;

  SELECT poor_speed_mbps INTO v_threshold
  FROM quality_thresholds qt
  JOIN network_types nt ON nt.network_id = qt.network_id
  WHERE nt.network_code = p_network_code;

  INSERT INTO performance_alerts(measurement_id,severity,alert_message)
  SELECT pm.measurement_id,
         CASE WHEN pm.speed_mbps < v_threshold/2 THEN 'CRITICAL'
              ELSE 'HIGH' END,
         'Poor measured speed: ' || pm.speed_mbps || ' Mbps; threshold ' || v_threshold
  FROM performance_measurements pm
  JOIN network_types nt ON nt.network_id = pm.network_id
  JOIN reporting_periods rp ON rp.period_id = pm.period_id
  WHERE nt.network_code=p_network_code
    AND rp.report_year=p_period_year
    AND pm.speed_mbps < v_threshold;

  p_rows_created := SQL%ROWCOUNT;
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    p_rows_created := 0;
    RAISE_APPLICATION_ERROR(-20001,'No threshold or matching data was found');
  WHEN e_bad_input THEN
    RAISE_APPLICATION_ERROR(-20002,'Network code and period year are required');
  WHEN OTHERS THEN
    RAISE_APPLICATION_ERROR(-20099,'Unable to generate alerts: ' || SQLERRM);
END pr_generate_alerts;
/
