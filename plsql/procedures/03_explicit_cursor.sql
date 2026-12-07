-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
CREATE OR REPLACE PROCEDURE pr_report_low_speed(p_network_code IN VARCHAR2,p_threshold IN NUMBER) AS
  CURSOR cur_low_speed IS
    SELECT ga.area_code, rp.report_year, pm.speed_mbps
    FROM performance_measurements pm
    JOIN geographic_areas ga ON ga.area_id=pm.area_id
    JOIN reporting_periods rp ON rp.period_id=pm.period_id
    JOIN network_types nt ON nt.network_id=pm.network_id
    WHERE nt.network_code=p_network_code AND pm.speed_mbps<p_threshold
    ORDER BY pm.speed_mbps;
  TYPE t_low_type IS TABLE OF cur_low_speed%ROWTYPE;
  v_low t_low_type;
BEGIN
  OPEN cur_low_speed;
  FETCH cur_low_speed BULK COLLECT INTO v_low;
  CLOSE cur_low_speed;
  FOR i IN 1..v_low.COUNT LOOP
    DBMS_OUTPUT.PUT_LINE(v_low(i).area_code||'|'||v_low(i).report_year||'|'||v_low(i).speed_mbps);
  END LOOP;
EXCEPTION
  WHEN OTHERS THEN
    IF cur_low_speed%ISOPEN THEN CLOSE cur_low_speed; END IF;
    RAISE_APPLICATION_ERROR(-20030,'Unable to generate low-speed report: '||SQLERRM);
END pr_report_low_speed;
/
