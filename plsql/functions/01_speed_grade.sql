-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
CREATE OR REPLACE FUNCTION fn_speed_grade(p_speed IN NUMBER) RETURN VARCHAR2 AS
BEGIN
  IF p_speed IS NULL OR p_speed < 0 THEN
    RAISE_APPLICATION_ERROR(-20020,'Speed must be a non-negative number');
  END IF;
  IF p_speed < 10 THEN RETURN 'POOR';
  ELSIF p_speed < 25 THEN RETURN 'FAIR';
  ELSE RETURN 'GOOD'; END IF;
END fn_speed_grade;
/
