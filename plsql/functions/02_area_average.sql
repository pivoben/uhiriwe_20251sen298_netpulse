-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
CREATE OR REPLACE FUNCTION fn_area_average(p_area_code IN VARCHAR2,p_year IN NUMBER) RETURN NUMBER AS
  v_average NUMBER;
BEGIN
  SELECT AVG(pm.speed_mbps) INTO v_average
  FROM performance_measurements pm
  JOIN geographic_areas ga ON ga.area_id=pm.area_id
  JOIN reporting_periods rp ON rp.period_id=pm.period_id
  WHERE ga.area_code=p_area_code AND rp.report_year=p_year;
  RETURN ROUND(v_average,2);
EXCEPTION
  WHEN NO_DATA_FOUND THEN RETURN NULL;
  WHEN OTHERS THEN RAISE_APPLICATION_ERROR(-20021,'Unable to calculate area average: '||SQLERRM);
END fn_area_average;
/
