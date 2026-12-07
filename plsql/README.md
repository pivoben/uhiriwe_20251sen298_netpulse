# Phase V — PL/SQL Design Answers

1. Procedures manage imports and alerts, functions calculate and validate measurements, and the package groups related operations; this keeps business rules in the Oracle database and prevents inconsistent application implementations.
2. Subprograms use `%TYPE` and cursor-based joins where practical. Column renaming or type-compatible changes should not require hard-coded record types.
3. Values such as poor-performance thresholds are stored in `QUALITY_THRESHOLDS`, not hard-coded in procedures.
4. Predefined `NO_DATA_FOUND`, `TOO_MANY_ROWS`, `DUP_VAL_ON_INDEX` and user-defined validation exceptions are translated into clear application messages.
5. Procedures perform and release their own savepoints; callers decide final `COMMIT` or `ROLLBACK`, except standalone test scripts.
6. Window functions rank areas, compare prior-year speeds and calculate running averages for decision support.
7. Objects are proven using `USER_ERRORS`, successful test calls and test output/screenshots.
8. Naming uses verbs for procedures, `fn_` for functions, `pkg_` for packages, `cur_` for cursors and `e_` for exceptions.
