# Phase VI — Rule Enforcement and Auditing Report

## 1. Holiday scope

`fn_is_restricted_day` uses `TRUNC(p_date)` and the `HOLIDAYS` table. At month/year boundaries it is date-based, so a stored holiday remains restricted automatically and no month-dependent hard-code is needed.

## 2. Triggers

Simple triggers provide operation-specific messages and audit rows. A compound trigger is provided for row and statement-level extension of a future bulk-rule implementation. Today, all protected operations should retain the same function check.

## 3. Auditing denied actions

A denied trigger inserts the audit row before raising `RAISE_APPLICATION_ERROR`. Oracle must keep the audit insert autonomous or in an autonomous transaction if it is to survive the surrounding blocked DML. The final implementation should use `PRAGMA AUTONOMOUS_TRANSACTION` with `COMMIT` in the denied logging branch.

## 4. SQL Trace / TKPROF

Create and run two SQL trace files: one indexed join and one transaction with and without the composite index. Compare parse, execute and fetch values. Keep the raw `.trc` and TKPROF `.txt` in `trace/`.

## 5. Access control

The lab should create an analyst role with SELECT privileges and deny direct INSERT/UPDATE/DELETE on protected tables. Package procedures are granted only to authorized users.

## 6. SQL injection

Bind variables and static SQL prevent injection. Test a value such as `'x' OR 1=1--` through the procedure parameter and verify no unauthorized row is changed.

## 7. Date testing

Test by inserting future holiday dates and invoking `fn_is_restricted_day(DATE '2026-12-12')` for Saturday and the holiday date. A normal weekday can be tested by passing a known Monday date to the function.

## 8. Feedback

The data and schema structure worked consistently. Main challenges were the OCR-like PDF extraction, source licensing verification and Oracle access differences. Future work includes autonomous audit logging, a live PDB demonstration and a user-facing dashboard.
