-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
SELECT fn_speed_grade(5) poor_grade, fn_speed_grade(20) fair_grade, fn_speed_grade(100) good_grade FROM dual;
SELECT fn_area_average('RWA',2026) average_rwa FROM dual;

DECLARE
  v_rows NUMBER;
BEGIN
  pkg_netpulse.pr_update_measurement(1,55,v_rows);
  DBMS_OUTPUT.PUT_LINE('Updated rows='||v_rows);
EXCEPTION WHEN OTHERS THEN DBMS_OUTPUT.PUT_LINE(SQLERRM); END;
/
