# Data Cleaning Preparation Log

## 1. Overview

**Project:** Credit Card Default Analysis  
**Database:** MySQL  
**Raw Table:** `credit_card_default_raw`  
**Cleaning Table:** `credit_card_default_cleaning`  
**Target Column:** `default_payment_next_month`

This document records the data cleaning, validation checks, and decisions performed on the credit card default dataset.

The original raw table was preserved throughout the cleaning process. All cleaning operations were performed on a separate working table.

## 2. Working Table Creation

Created a separate working table using the raw dataset.

```sql
CREATE TABLE credit_card_default_cleaning AS
SELECT *
FROM credit_card_default_raw;
```

- Original records: 30,000
- Columns: 25
- Raw table preserved without modifications.

## 3. Primary Key Validation

Checked the uniqueness of the `ID` column.

- Total records: 30,000
- Unique IDs: 30,000
- Duplicate IDs: 0

Added a PRIMARY KEY constraint to the `ID` column.

**Decision:** Successfully established `ID` as the primary key.

## 4. NULL Value Audit

Performed a NULL value audit across all 25 columns.

**Findings:**
- Total records: 30,000 (before duplicate removal)
- NULL values found: 0 across all columns.

**Decision:** No NULL value treatment was required.

Note: Zero values were not treated as NULL or missing values.

## 5. Duplicate Record Identification & Removal

Performed duplicate analysis using all 24 non-ID columns.

**Findings:**
- Duplicate groups identified: 35
- Total records involved: 70
- Redundant records removed: 35
- Records retained: 29,965

**Removal approach:**
- Compared all 24 non-ID columns.
- Retained the record with the smaller ID.
- Removed the corresponding record with the larger ID.

**Post-cleaning validation:**
- Duplicate ID count: 0
- Remaining complete duplicate groups: 0

**Decision:** Removed 35 redundant duplicate records while preserving one record from each duplicate pair.

## 6. Demographic Column Validation

### SEX

Data Dictionary definitions:
- 1 = Male
- 2 = Female

| Code | Records |
|---|---:|
| 1 | 11,874 |
| 2 | 18,091 |

**Finding:** All observed values match the Data Dictionary.

**Decision:** No changes required.

### EDUCATION

Documented codes: 1, 2, 3, 4

Undocumented codes: 0, 5, 6

| Code | Records | Status |
|---|---:|---|
| 0 | 14 | Undocumented |
| 1 | 10,563 | Documented |
| 2 | 14,019 | Documented |
| 3 | 4,915 | Documented |
| 4 | 123 | Documented |
| 5 | 280 | Undocumented |
| 6 | 51 | Undocumented |

**Finding:** Codes 0, 5, and 6 are present in the dataset but are not defined in the Data Dictionary.

**Decision:** Retained all records. Undocumented codes were not deleted or recoded because their meanings could not be established.

### MARRIAGE

Documented codes:
- 1 = Married
- 2 = Single
- 3 = Others

Undocumented code: 0

| Code | Records | Status |
|---|---:|---|
| 0 | 54 | Undocumented |
| 1 | 13,643 | Documented |
| 2 | 15,945 | Documented |
| 3 | 323 | Documented |

**Finding:** Code 0 is present but not defined in the Data Dictionary.

**Decision:** Retained all records. Code 0 was not deleted or recoded because its meaning could not be established.

### AGE

- Minimum age: 21
- Maximum age: 79
- Out-of-range records: 0

**Finding:** All observed ages fall within the range specified in the Data Dictionary.

**Decision:** No changes required.

## 7. Repayment Status Validation

Columns checked:

`PAY_0`, `PAY_2`, `PAY_3`, `PAY_4`, `PAY_5`, `PAY_6`

- Allowed codes: -2 to 8, as specified in the Data Dictionary.
- All observed values fall within the documented allowed codes.
- No invalid or undocumented codes were found.

**Decision:** Retained all records. No changes required.

## 8. Financial Column Validation

### LIMIT_BAL

- Minimum credit limit: 10,000
- Maximum credit limit: 1,000,000
- Zero or negative records: 0

**Decision:** No invalid credit limit values were found.

### BILL_AMT Columns

Columns checked: `BILL_AMT1` to `BILL_AMT6`

| Column | Minimum | Maximum | Negative Records |
|---|---:|---:|---:|
| BILL_AMT1 | -165,580 | 964,511 | 590 |
| BILL_AMT2 | -69,777 | 983,931 | 669 |
| BILL_AMT3 | -157,264 | 1,664,089 | 655 |
| BILL_AMT4 | -170,000 | 891,586 | 675 |
| BILL_AMT5 | -81,334 | 927,171 | 655 |
| BILL_AMT6 | -339,603 | 961,664 | 688 |

**Finding:** Negative bill amounts were observed. The Data Dictionary confirms that negative values are present, and the observed ranges match its documented ranges.

**Decision:** Retained negative values. No records were deleted or modified.

### PAY_AMT Columns

Columns checked: `PAY_AMT1` to `PAY_AMT6`

| Column | Minimum | Maximum | Negative Records |
|---|---:|---:|---:|
| PAY_AMT1 | 0 | 873,552 | 0 |
| PAY_AMT2 | 0 | 1,684,259 | 0 |
| PAY_AMT3 | 0 | 896,040 | 0 |
| PAY_AMT4 | 0 | 621,000 | 0 |
| PAY_AMT5 | 0 | 426,529 | 0 |
| PAY_AMT6 | 0 | 528,666 | 0 |

**Finding:** No negative payment amounts were found.

**Decision:** Retained all records. Zero payment values were preserved because zero does not represent a missing value.

## 9. Target Column Validation

Column checked: `default_payment_next_month`

| Value | Records |
|---|---:|
| 0 | 23,335 |
| 1 | 6,630 |

- Total records: 29,965
- Observed values: 0 and 1
- Invalid values: 0

**Decision:** All observed values are valid binary target values. No changes required.

## 10. Final Data Quality Audit

Performed final validation checks after duplicate removal.

| Validation | Result |
|---|---:|
| Total cleaned records | 29,965 |
| Unique IDs | 29,965 |
| Duplicate IDs | 0 |
| NULL IDs | 0 |
| NULL target values | 0 |
| Total columns | 25 |
| Primary Key | ID |
| Complete duplicate groups | 0 |

### Raw vs Cleaned Record Comparison

| Metric | Records |
|---|---:|
| Original raw records | 30,000 |
| Final cleaned records | 29,965 |
| Records removed | 35 |

The raw table remained unchanged throughout the cleaning process.

## 11. Final Cleaning Decisions

The following actions were completed:

1. Created a separate working table for cleaning.
2. Added a PRIMARY KEY constraint to the ID column.
3. Audited NULL values across all columns.
4. Identified and removed 35 redundant duplicate records.
5. Validated demographic columns.
6. Investigated undocumented categorical codes.
7. Validated repayment status columns.
8. Checked financial columns for unusual or invalid values.
9. Validated the binary target column.
10. Performed final data quality checks.

Undocumented categorical codes were retained rather than deleted or recoded without reliable definitions.

## 12. Final Outcome

The cleaning process reduced the dataset from 30,000 to 29,965 records while preserving all 25 columns.

The cleaned dataset has:
- No duplicate IDs.
- No complete duplicate records.
- No NULL values.
- A verified primary key.
- Validated demographic, repayment, financial, and target columns.
- Documented decisions for undocumented categorical values.

**Final Working Table:** `credit_card_default_cleaning`

**Status:** Data cleaning and validation completed. The cleaned table is ready for the next stage of the project, subject to any further analysis-specific preparation requirements.