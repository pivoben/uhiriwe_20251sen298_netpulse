-- Uhiriwe Benajamin | 20251SEN298 | Group I | NetPulse Rwanda
CREATE INDEX idx_measurement_area ON performance_measurements(area_id) TABLESPACE netpulse_idx;
CREATE INDEX idx_measurement_network ON performance_measurements(network_id) TABLESPACE netpulse_idx;
CREATE INDEX idx_measurement_period ON performance_measurements(period_id) TABLESPACE netpulse_idx;
CREATE INDEX idx_measurement_aggregation ON performance_measurements(aggregation_id) TABLESPACE netpulse_idx;
CREATE INDEX idx_measurement_batch ON performance_measurements(batch_id) TABLESPACE netpulse_idx;
CREATE INDEX idx_alert_measurement ON performance_alerts(measurement_id) TABLESPACE netpulse_idx;
CREATE INDEX idx_holiday_date ON holidays(holiday_date) TABLESPACE netpulse_idx;
CREATE INDEX idx_measurement_speed ON performance_measurements(speed_mbps) TABLESPACE netpulse_idx;
CREATE INDEX idx_measurement_join ON performance_measurements(area_id, period_id, network_id) TABLESPACE netpulse_idx;
CREATE UNIQUE INDEX uq_holiday_name_date ON holidays(holiday_name, holiday_date) TABLESPACE netpulse_idx;
