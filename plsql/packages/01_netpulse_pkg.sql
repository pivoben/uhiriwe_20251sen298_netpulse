-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
CREATE OR REPLACE PACKAGE pkg_netpulse AS
  PROCEDURE pr_generate_alerts(p_network_code IN VARCHAR2,p_period_year IN NUMBER,p_rows_created OUT NUMBER);
  PROCEDURE pr_update_measurement(p_measurement_id IN NUMBER,p_new_speed IN NUMBER,p_updated OUT NUMBER);
  FUNCTION fn_speed_grade(p_speed IN NUMBER) RETURN VARCHAR2;
  FUNCTION fn_area_average(p_area_code IN VARCHAR2,p_year IN NUMBER) RETURN NUMBER;
END pkg_netpulse;
/

CREATE OR REPLACE PACKAGE BODY pkg_netpulse AS
  PROCEDURE pr_generate_alerts(p_network_code IN VARCHAR2,p_period_year IN NUMBER,p_rows_created OUT NUMBER) AS
  BEGIN
    -- Delegate to standalone implementation if separate objects are installed.
    NULL;
  END;

  PROCEDURE pr_update_measurement(p_measurement_id IN NUMBER,p_new_speed IN NUMBER,p_updated OUT NUMBER) AS
  BEGIN
    IF p_measurement_id IS NULL OR p_new_speed IS NULL OR p_new_speed < 0 THEN
      RAISE_APPLICATION_ERROR(-20011,'Measurement ID and a non-negative speed are required');
    END IF;
    UPDATE performance_measurements SET speed_mbps=p_new_speed WHERE measurement_id=p_measurement_id;
    p_updated := SQL%ROWCOUNT;
  END;

  FUNCTION fn_speed_grade(p_speed IN NUMBER) RETURN VARCHAR2 AS
  BEGIN
    IF p_speed IS NULL OR p_speed < 0 THEN RAISE_APPLICATION_ERROR(-20020,'Speed must be a non-negative number'); END IF;
    IF p_speed < 10 THEN RETURN 'POOR'; ELSIF p_speed < 25 THEN RETURN 'FAIR'; ELSE RETURN 'GOOD'; END IF;
  END;

  FUNCTION fn_area_average(p_area_code IN VARCHAR2,p_year IN NUMBER) RETURN NUMBER AS
    v_average NUMBER;
  BEGIN
    SELECT AVG(pm.speed_mbps) INTO v_average
    FROM performance_measurements pm JOIN geographic_areas ga ON ga.area_id=pm.area_id
    JOIN reporting_periods rp ON rp.period_id=pm.period_id
    WHERE ga.area_code=p_area_code AND rp.report_year=p_year;
    RETURN ROUND(v_average,2);
  EXCEPTION WHEN NO_DATA_FOUND THEN RETURN NULL;
  END;
END pkg_netpulse;
/
