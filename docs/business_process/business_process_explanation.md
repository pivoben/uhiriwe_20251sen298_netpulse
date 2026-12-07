# Business Process — Monitoring Network Performance

## Purpose

The process monitors annual fixed and mobile internet speed measurements, identifies poor-performance observations, generates alerts and makes summaries available to decision-makers.

## Actors

- Data administrator: imports and validates Ookla data.
- Database system: executes constraints, procedures, triggers and audit logic.
- Network analyst: reviews averages, trends and poor-performance alerts.
- Decision-maker: uses dashboard results to prioritize follow-up work.

## Process

The process begins when the data administrator loads a new dataset batch. The database checks required fields, converts types and inserts geography, network, period and measurement records. The monitoring package calculates thresholds and creates alerts for poor observations. The compound and simple triggers enforce weekday/holiday restrictions on protected writes. Every allowed or denied attempt is written to the audit log. Analysts query reporting views or run window-function reports. The dashboard presents trends and alerts. The process ends after the analyst validates the results or forwards an identified issue for investigation.

## Data activities

- **Create:** import batch, measurements and generated alerts.
- **Retrieve:** reporting views, rankings and historical trends.
- **Update:** measurement corrections and threshold changes.
- **Delete/archive:** controlled removal of superseded batches and restricted audit-history handling.
