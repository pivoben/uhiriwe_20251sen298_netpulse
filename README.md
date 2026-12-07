# NetPulse Rwanda
## Telecommunications Network Performance and Service Quality Monitoring System

**Student:** Uhiriwe Benajamin  
**Student ID:** 20251SEN298  
**Group:** I  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Academic Year:** 2026–2027 (Semester I)  
**Instructor:** Eric Maniraguha  
**PDB:** `i_298uhiriwe_netpulse_db`  
**Repository:** https://github.com/pivoben/uhiriwe_20251sen298_netpulse

## Problem statement

Internet performance varies across countries and reporting periods. This project organizes real speed measurements for Rwanda and supporting global records, identifies poor measured performance and presents trends using Oracle Database and PL/SQL.

## Objectives

**Main objective:** Implement an Oracle telecommunications network-performance monitoring system using real data.

**Specific objectives:**
1. Profile and load a real Ookla/World Bank performance dataset.
2. Normalize source data to Third Normal Form.
3. Implement procedures, functions, cursors, packages and window functions.
4. Apply triggers, weekday/holiday restrictions and auditing.
5. Build an interactive Streamlit dashboard connected to Oracle.
6. Present measured trends and documented limitations.

## Data source

The current file is `data/raw/OOKLA_ST.csv`, copied unchanged from `data/OOKLA_ST.csv`. It contains 7,274 records, 233 country/territory areas and eight reporting periods (2019–2026). Rwanda has 32 rows. Fixed and mobile indicators are both represented.

- Dataset card: [`data/dataset_card.md`](data/dataset_card.md)
- Raw source: [`data/raw/OOKLA_ST.csv`](data/raw/OOKLA_ST.csv)
- Rwanda processed view: [`data/processed/OOKLA_ST_RWA.csv`](data/processed/OOKLA_ST_RWA.csv)
- Provider: World Bank/Open Data and Ookla speed-performance indicators
- Licence: confirm the exact source licence before external publication

## Business process

Selected process: annual network-performance monitoring and alert review. The process is documented in [`docs/business_process/business_process_explanation.md`](docs/business_process/business_process_explanation.md). A shareable BPMN/UML diagram link must be inserted below after the student publishes it from draw.io, Lucidchart or Canva.

- Modeling tool: draw.io / Lucidchart / Canva
- Published diagram link: Add the published draw.io/Lucidchart/Canva link here.
- Diagram file: `docs/business_process/business_process_explanation.md`

## Database design

The 3NF design includes geographic areas, network types, aggregation types, reporting periods, import batches, performance measurements, quality thresholds, alerts and audit logs.

- Normalization: [`docs/design/normalization.md`](docs/design/normalization.md)
- Data dictionary: [`docs/design/data_dictionary.md`](docs/design/data_dictionary.md)
- ERD: `docs/design/erd.png`

## How to run

1. Run `database/setup/01_create_pdb.sql` as an administrator in the CDB.
2. Open the PDB and run `02_create_user.sql`, `03_tablespaces.sql`, `04_archive_log.sql` and `05_verify.sql` as appropriate.
3. Connect as `netpulse_admin`.
4. Run `database/ddl/01_create_tables.sql`.
5. Run `database/ddl/03_indexes.sql` and `database/ddl/04_views.sql`.
6. Import `data/raw/OOKLA_ST.csv` into `OOKLA_STAGING` using SQL Developer or SQL*Loader by running `database/dml/05_staging_load.sql` first.
7. Run `database/dml/06_clean.sql` and `database/dml/07_load_tables.sql`.
8. Run PL/SQL procedures, functions and packages from `plsql/` in their numbered order.
9. Run `plsql/triggers/01_workday_restriction.sql`.
10. Run tests from `tests/` and `database/tests/`.

Passwords or connection secrets must not be committed. Use `<your_password>` in instructions and environment variables.

## PL/SQL and auditing

- Procedures: alert generation, measurement updates and explicit-cursor reporting.
- Functions: speed grading and area average calculation.
- Package: `pkg_netpulse` groups the public operations.
- Cursors: explicit cursor and BULK COLLECT report processing.
- Window functions: ranking, prior-period comparison and running average.
- Restrictions: weekday and holiday writes are denied.
- Audit: allowed and denied attempts are recorded in `AUDIT_LOGS`.
- Security: bind variables, static SQL and least-privilege role design are used where demonstrated.

## Innovation

A Streamlit dashboard is provided in [`innovation/app.py`](innovation/app.py). It connects to Oracle using environment variables and reads the summary and reporting views. It cannot bypass the database restrictions.

Instructions: [`innovation/README.md`](innovation/README.md).

## Data pipeline

```text
Raw OOKLA_ST.csv
  -> data quality profile
  -> UNF / 1NF / 2NF / 3NF design
  -> PDB and tablespaces
  -> staging text load and cleaning
  -> dimensions and measurements
  -> procedures / functions / package / window reports
  -> weekday/holiday triggers and audit log
  -> Streamlit dashboard
  -> analyst trends and poor-performance alerts
```

## Challenges

- The source is an aggregated indicator extract, so it cannot show district-level or raw test-level patterns.
- License and attribution details must be verified exactly before publication.
- Oracle PDB and tablespace names vary by local installation.
- Weekday restrictions must be tested independently from the actual execution date.
- Denied DML must retain an audit row even though the main transaction rolls back.

## Future work

- Add district-level Ookla tile data when accessible and licensed.
- Connect scheduled jobs and email alerts.
- Expand mean/median and fixed/mobile comparisons.
- Add role-based Oracle users for analysts and administrators.
- Add autonomous transaction auditing and live TKPROF evidence.
- Replace local CSV loading with an external-table or SQL*Loader pipeline.

## Repository structure

```text
netpulse-rwanda/
├── README.md
├── data/
├── docs/
├── database/
├── plsql/
├── innovation/
├── queries/
├── tests/
├── trace/
└── screenshots/
```

## References

1. Ookla. (n.d.). *Ookla Open Data*. https://github.com/teamookla/ookla-open-data
2. World Bank. (n.d.). *DataBank: Ookla speed indicators*. https://data.worldbank.org/
3. Oracle. (n.d.). *Oracle Database Documentation*. https://docs.oracle.com/en/database/

Additional sources and exact APA findings are recorded in [`docs/research/research_log.md`](docs/research/research_log.md).

## Deliverables

- Phase reports: [`docs/phase_reports/`](docs/phase_reports/)
- Final presentation: [`docs/presentation/GrpI_20251SEN298_Uhiriwe_NetPulse_Rwanda_presentation.pptx`](docs/presentation/GrpI_20251SEN298_Uhiriwe_NetPulse_Rwanda_presentation.pptx)
- ERD: [`docs/design/erd.png`](docs/design/erd.png)
- Data pipeline: [`docs/pipeline/data_pipeline.png`](docs/pipeline/data_pipeline.png)
