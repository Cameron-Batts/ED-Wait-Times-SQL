# dbt version (Snowflake)

The same ED wait times analysis, rebuilt as a dbt project so it runs on Snowflake.

## What changed from the SQLite version

| SQLite version | dbt version |
|---|---|
| `raw_*` tables loaded by `run_analysis.py` | dbt seeds in `seeds/` (all columns loaded as text) |
| `01_clean.sql` views | `models/staging/` (views) |
| Medians built with `ROW_NUMBER()` and `COUNT()` | Native `MEDIAN()` |
| `GLOB` check before `CAST` | `TRY_CAST` |
| Six queries in `02_analysis.sql` | Five mart tables in `models/marts/` (q01 coverage is not ported) |
| No tests | Uniqueness, not-null and accepted-values tests in `models/schema.yml` |

## Checked results

All five mart tables match the SQLite results in `../results/` (same row counts, same values to rounding). I ran this check on DuckDB, which shares `MEDIAN`, `TRY_CAST` and window syntax with Snowflake. It has not been run on a Snowflake account yet.

## Run it

```bash
pip install dbt-snowflake        # or dbt-duckdb for a free local check
cp profiles.yml.example ~/.dbt/profiles.yml   # then set the environment variables it names
dbt build
```
