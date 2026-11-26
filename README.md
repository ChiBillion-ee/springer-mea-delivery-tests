# Springer Capital – Training Task 3: MEA Delivery Tests

## 1. Project Overview

This project implements data quality checks and source freshness monitoring for synthetic Management Effectiveness Agreement (MEA) delivery data using dbt and ClickHouse.

The objective is to identify incomplete records, invalid agreement statuses, incorrect numeric targets, duplicate business keys, and stale source data before the data is used for downstream reporting and analysis.

## 2. Technologies Used

- dbt Core 1.12.7
- ClickHouse
- Python
- SQL
- YAML
- dbt_utils
- dbt_expectations

## 3. Project Objectives

The project focuses on:

1. Creating a staging model for MEA agreement data.
2. Validating required fields.
3. Checking accepted agreement status values.
4. Validating numeric target values.
5. Detecting duplicate business keys.
6. Monitoring source data freshness.

## 4. Data Quality Tests

The following checks were implemented:

| Test | Purpose |
|---|---|
| Required fields | Checks that mandatory fields are populated. |
| Agreement status | Accepts draft, agreed, and superseded values. |
| Numeric target | Checks that monthly target values are not null. |
| Unique business key | Checks uniqueness across unit, reporting_month, and data_item. |
| Source freshness | Monitors the age of the source data using ingested_at. |

## 5. Staging Transformation

The staging model is:

`stg_mea__agreements`

It transforms the source MEA agreement data into a staging view in ClickHouse and provides the foundation for downstream data quality testing.

## 6. Testing and Verification Results

### A. Clean Table

The clean source table was tested successfully.

Results:

- PASS: 5
- WARN: 0
- ERROR: 0

All four data quality tests and the staging model completed successfully.

### B. Messy Table

The messy source table was used to demonstrate data quality issue detection.

Actual results:

- PASS: 2
- WARN: 1
- ERROR: 2

The tests identified:
- An invalid agreement status.
- An invalid or missing numeric target.
- A duplicate business key.

The required-fields test passed in this run.

### C. Source Freshness

Source freshness was monitored using the `ingested_at` field.

Original configuration:

- Warning threshold: 25 hours.
- Error threshold: 49 hours.

The recorded source data age was approximately 46 hours and 52 minutes.

For the error demonstration, the error threshold was temporarily reduced to 45 hours. dbt subsequently returned `ERROR STALE`.

The original 49-hour threshold was restored after the demonstration.

## 7. Commands Used

Run the clean or messy table build with:

```powershell
python -c "from dbt.cli.main import cli; cli()" build --select source:mea_agreement stg_mea__agreements
```

Run source freshness checks with:

```powershell
python -c "from dbt.cli.main import cli; cli()" source freshness
```

## 8. Evidence

The project verification evidence includes:

1. Clean-table successful dbt build.
2. Messy-table failed dbt build.
3. Source freshness error.

Screenshots document the execution results of each verification scenario.

## 9. Conclusion

The MEA Delivery Tests project demonstrates how dbt and ClickHouse can be used to implement automated data quality testing and source freshness monitoring.

The project successfully demonstrated the identification of data quality issues in messy records, successful validation of clean records, and detection of stale source data.

These checks help improve data reliability and support more dependable downstream reporting and analytics.

---

**Project:** Springer Capital Internship – Task 3  
**Focus:** Data Engineering / Data Analytics  
**Tools:** dbt Core, ClickHouse, Python and SQL
