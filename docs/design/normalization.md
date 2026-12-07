# Data Sourcing and Normalization

## Raw dataset

The original source file is `data/raw/OOKLA_ST.csv`. It contains 7,274 records and 23 columns. The Rwanda filter (`REF_AREA = RWA`) produces 32 records. No exact duplicate rows or missing `OBS_VALUE` values were found.

## UNF

The raw relation is a wide table: geography code, network indicator, statistic, year, and value appear in every row. A row mixes descriptive geography and indicator details with observed measurements.

Example RWA row:

| REF_AREA | INDICATOR | COMP_BREAKDOWN_1 | TIME_PERIOD | OBS_VALUE |
|---|---|---|---|---|
| RWA | OOKLA_ST_FIX_PER | MEAN | 2026 | 63.7 |

Dependency problem: source text codes are stored repeatedly and are not atomic enough for controlled relationships.

## 1NF

Every column holds one value and every row represents one measurement. Candidate key: `(REF_AREA, INDICATOR, COMP_BREAKDOWN_1, TIME_PERIOD)`.

Dependency removed: the repeating/file structure is replaced with one measurement per row.

## 2NF

Move geography details and reporting periods to separate tables. Network indicator and aggregation details also move to separate reference tables.

Partial-dependency example: `TIME_PERIOD` identifies one reporting period, while `OBS_VALUE` depends on the whole measurement key. Period details should not be repeated in the measurement table.

## 3NF

Three entities are in Third Normal Form:

- `GEOGRAPHIC_AREAS`: one row per ISO area code
- `NETWORK_TYPES`: fixed or mobile
- `AGGREGATION_TYPES`: MEAN or MEDIAN
- `REPORTING_PERIODS`: one row per year
- `PERFORMANCE_MEASUREMENTS`: foreign keys plus observed speed value
- `QUALITY_THRESHOLDS`: threshold definitions
- `PERFORMANCE_ALERTS`: generated alerts
- `IMPORT_BATCHES`: loading audit
- `AUDIT_LOGS`: operation audit

Transitive-dependency example: unit and aggregation descriptions depend on the aggregation or indicator entity, not directly on the measurement. They are therefore held in dimension tables.

## Raw-to-target field mapping

| Raw field | Target table.column | Cleaning/type conversion |
|---|---|---|
| REF_AREA | GEOGRAPHIC_AREAS.area_code | Trim text |
| INDICATOR | NETWORK_TYPES.network_code | Map fixed/mobile; trim |
| COMP_BREAKDOWN_1 | AGGREGATION_TYPES.aggregation_code | Trim; validate MEAN/MEDIAN |
| TIME_PERIOD | REPORTING_PERIODS.report_year | Text to NUMBER |
| OBS_VALUE | PERFORMANCE_MEASUREMENTS.speed_mbps | Text to NUMBER; reject negative |
| OBS_STATUS | PERFORMANCE_MEASUREMENTS.observation_status | Trim text |
| AGG_METHOD | AGGREGATION_TYPES.aggregation_name | Validate and deduplicate |
| UNIT_MEASURE | NETWORK_TYPES or measurement unit | Validate MBPS |

## Final cardinalities

- One geographic area has many measurements.
- One network type has many measurements.
- One reporting period has many measurements.
- One aggregation type has many measurements.
- One measurement can generate zero or many alerts.
