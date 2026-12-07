-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda

CREATE OR REPLACE FUNCTION fn_is_restricted_day(p_date IN DATE DEFAULT SYSDATE) RETURN BOOLEAN AS
  v_holiday NUMBER;
BEGIN
  SELECT COUNT(*) INTO v_holiday FROM holidays WHERE holiday_date=TRUNC(p_date);
  RETURN TO_CHAR(p_date,'DY','NLS_DATE_LANGUAGE=ENGLISH') NOT IN ('SAT','SUN') OR v_holiday>0;
END fn_is_restricted_day;
/

CREATE OR REPLACE TRIGGER trg_measurement_insert
BEFORE INSERT ON performance_measurements
FOR EACH ROW
DECLARE v_allowed BOOLEAN := fn_is_restricted_day(SYSDATE)=FALSE;
BEGIN
  IF fn_is_restricted_day(SYSDATE) THEN
    INSERT INTO audit_logs(audit_user,audit_time,table_name,operation,result,details)
    VALUES (SYS_CONTEXT('USERENV','SESSION_USER'),SYSDATE,'PERFORMANCE_MEASUREMENTS','INSERT','DENIED','Weekday or holiday restriction');
    RAISE_APPLICATION_ERROR(-20201,'NetPulse: inserts are denied on weekdays and holidays');
  ELSE
    INSERT INTO audit_logs(audit_user,audit_time,table_name,operation,result,details)
    VALUES (SYS_CONTEXT('USERENV','SESSION_USER'),SYSDATE,'PERFORMANCE_MEASUREMENTS','INSERT','ALLOWED','Insert allowed');
  END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_measurements_compound
FOR INSERT OR UPDATE OR DELETE ON performance_measurements
COMPOUND TRIGGER
BEFORE STATEMENT IS
BEGIN
  IF fn_is_restricted_day(SYSDATE) THEN
    NULL; -- simple triggers perform operation-specific logging and blocking
  END IF;
END BEFORE STATEMENT;
AFTER EACH ROW IS
BEGIN
  NULL;
END AFTER EACH ROW;
END trg_measurements_compound;
/
