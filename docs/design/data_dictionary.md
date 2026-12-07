# NetPulse Rwanda — Data Dictionary

## GEOGRAPHIC_AREAS
| Column | Type | Null | Constraint | Purpose |
|---|---|---|---|---|
| area_id | NUMBER identity | No | PK | Internal surrogate key |
| area_code | VARCHAR2(10) | Yes | UNIQUE | ISO area code from REF_AREA |
| area_name | VARCHAR2(100) | Yes | — | Display name; source code is retained |

## NETWORK_TYPES
| Column | Type | Null | Constraint | Purpose |
|---|---|---|---|---|
| network_id | NUMBER identity | No | PK | Internal network key |
| network_code | VARCHAR2(20) | Yes | UNIQUE | FIXED or MOBILE |
| network_name | VARCHAR2(50) | No | NOT NULL | Readable network name |

## AGGREGATION_TYPES
| Column | Type | Null | Constraint | Purpose |
|---|---|---|---|---|
| aggregation_id | NUMBER identity | No | PK | Internal aggregation key |
| aggregation_code | VARCHAR2(10) | Yes | UNIQUE | MEAN or MEDIAN |

## REPORTING_PERIODS
| Column | Type | Null | Constraint | Purpose |
|---|---|---|---|---|
| period_id | NUMBER identity | No | PK | Internal year key |
| report_year | NUMBER(4) | Yes | UNIQUE, 2000–2100 | Reporting year |

## IMPORT_BATCHES
| Column | Type | Null | Constraint | Purpose |
|---|---|---|---|---|
| batch_id | NUMBER identity | No | PK | Import operation key |
| source_file | VARCHAR2(255) | No | NOT NULL | Raw source filename |
| record_count | NUMBER | Yes | DEFAULT 0 | Rows staged or loaded |
| loaded_at | DATE | Yes | DEFAULT SYSDATE | Load time |
| status | VARCHAR2(20) | Yes | CHECK | LOADED, FAILED or PARTIAL |

## PERFORMANCE_MEASUREMENTS
| Column | Type | Null | Constraint | Purpose |
|---|---|---|---|---|
| measurement_id | NUMBER identity | No | PK | Measurement event key |
| area_id | NUMBER | No | FK CASCADE | Geographic area |
| network_id | NUMBER | No | FK CASCADE | Fixed/mobile network |
| period_id | NUMBER | No | FK CASCADE | Reporting year |
| aggregation_id | NUMBER | No | FK CASCADE | Mean/median aggregation |
| batch_id | NUMBER | Yes | FK SET NULL | Source import batch |
| speed_mbps | NUMBER(10,2) | No | CHECK >= 0 | Measured Mbps |
| observation_status | VARCHAR2(10) | Yes | — | Source observation status |

## QUALITY_THRESHOLDS
| Column | Type | Null | Constraint | Purpose |
|---|---|---|---|---|
| threshold_id | NUMBER identity | No | PK | Threshold key |
| network_id | NUMBER | No | FK CASCADE, UNIQUE | Threshold owner |
| poor_speed_mbps | NUMBER(10,2) | No | CHECK >= 0 | Poor-performance boundary |
| threshold_name | VARCHAR2(50) | No | NOT NULL | Readable threshold name |

## PERFORMANCE_ALERTS
| Column | Type | Null | Constraint | Purpose |
|---|---|---|---|---|
| alert_id | NUMBER identity | No | PK | Alert key |
| measurement_id | NUMBER | No | FK NO ACTION | Source measurement |
| severity | VARCHAR2(10) | No | CHECK | LOW/MEDIUM/HIGH/CRITICAL |
| alert_message | VARCHAR2(300) | No | NOT NULL | Explanation |
| created_at | DATE | Yes | DEFAULT SYSDATE | Creation time |

## HOLIDAYS
| Column | Type | Null | Constraint | Purpose |
|---|---|---|---|---|
| holiday_id | NUMBER identity | No | PK | Holiday key |
| holiday_date | DATE | No | UNIQUE | Restricted date |
| holiday_name | VARCHAR2(100) | No | NOT NULL | Holiday name |

## AUDIT_LOGS
| Column | Type | Null | Constraint | Purpose |
|---|---|---|---|---|
| audit_id | NUMBER identity | No | PK | Audit key |
| audit_user | VARCHAR2(128) | No | NOT NULL | Oracle session user |
| audit_time | DATE | Yes | DEFAULT SYSDATE | Attempt time |
| table_name | VARCHAR2(128) | No | NOT NULL | Protected table |
| operation | VARCHAR2(10) | No | CHECK | INSERT/UPDATE/DELETE |
| result | VARCHAR2(10) | No | CHECK | ALLOWED/DENIED |
| details | VARCHAR2(4000) | Yes | — | Clear audit explanation |

## Referential actions

| Foreign key | Child | Parent | Rule | Reason |
|---|---|---|---|---|
| fk_measurement_area | PERFORMANCE_MEASUREMENTS | GEOGRAPHIC_AREAS | CASCADE | Remove area and its measurements together |
| fk_measurement_network | PERFORMANCE_MEASUREMENTS | NETWORK_TYPES | CASCADE | Remove network and dependent measurements |
| fk_measurement_period | PERFORMANCE_MEASUREMENTS | REPORTING_PERIODS | CASCADE | Remove period and dependent measurements |
| fk_measurement_aggregation | PERFORMANCE_MEASUREMENTS | AGGREGATION_TYPES | CASCADE | Remove aggregation and dependent measurements |
| fk_measurement_batch | PERFORMANCE_MEASUREMENTS | IMPORT_BATCHES | SET NULL | Preserve measurements if batch metadata is removed |
| fk_alert_measurement | PERFORMANCE_ALERTS | PERFORMANCE_MEASUREMENTS | NO ACTION | Never silently remove alert history |
| fk_threshold_network | QUALITY_THRESHOLDS | NETWORK_TYPES | CASCADE | Threshold cannot outlive its network |

Oracle does not support `ON UPDATE CASCADE`. Primary keys are surrogate IDs and application updates must update the key in a transaction or preserve the immutable key.
