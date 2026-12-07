-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
CREATE OR REPLACE PROCEDURE pr_update_measurement(p_measurement_id IN NUMBER,p_new_speed IN NUMBER,p_updated OUT NUMBER) AS
  e_invalid EXCEPTION;
BEGIN
  IF p_measurement_id IS NULL OR p_new_speed IS NULL OR p_new_speed < 0 THEN RAISE e_invalid; END IF;
  UPDATE performance_measurements SET speed_mbps=p_new_speed WHERE measurement_id=p_measurement_id;
  p_updated := SQL%ROWCOUNT;
  IF p_updated=0 THEN RAISE NO_DATA_FOUND; END IF;
EXCEPTION
  WHEN NO_DATA_FOUND THEN RAISE_APPLICATION_ERROR(-20010,'Measurement not found');
  WHEN e_invalid THEN RAISE_APPLICATION_ERROR(-20011,'Measurement ID and a non-negative speed are required');
  WHEN OTHERS THEN RAISE_APPLICATION_ERROR(-20019,'Unable to update measurement: '||SQLERRM);
END pr_update_measurement;
/
