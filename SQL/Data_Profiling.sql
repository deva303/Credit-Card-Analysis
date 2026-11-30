-- =========================================
-- Project: Credit Card Analysis
-- File: 02_data_profiling.sql
-- Purpose: Initial dataset exploration
-- Database: MySQL
-- =========================================

-- SECTION 1: BASIC DATA EXPLORATION

SELECT COUNT(*) AS total_records FROM credit_card_default_raw;

------------------------------------------------------------------------
-- SECTION 2: TABLE STRUCTURE INSPECTION

SELECT * FROM credit_card_default_raw LIMIT 10;

------------------------------------------------------------------------
-- SECTION 3: NULL VALUE ANALYSIS

DESCRIBE credit_card_default_raw;

SELECT
    COUNT(*) AS total_records,
    SUM(ID IS NULL) AS null_ID,
    SUM(LIMIT_BAL IS NULL) AS null_LIMIT_BAL,
    SUM(SEX IS NULL) AS null_SEX,
    SUM(EDUCATION IS NULL) AS null_EDUCATION,
    SUM(MARRIAGE IS NULL) AS null_MARRIAGE,
    SUM(AGE IS NULL) AS null_AGE,
    SUM(PAY_0 IS NULL) AS null_PAY_0,
    SUM(PAY_2 IS NULL) AS null_PAY_2,
    SUM(PAY_3 IS NULL) AS null_PAY_3,
    SUM(PAY_4 IS NULL) AS null_PAY_4,
    SUM(PAY_5 IS NULL) AS null_PAY_5,
    SUM(PAY_6 IS NULL) AS null_PAY_6,
    SUM(BILL_AMT1 IS NULL) AS null_BILL_AMT1,
    SUM(BILL_AMT2 IS NULL) AS null_BILL_AMT2,
    SUM(BILL_AMT3 IS NULL) AS null_BILL_AMT3,
    SUM(BILL_AMT4 IS NULL) AS null_BILL_AMT4,
    SUM(BILL_AMT5 IS NULL) AS null_BILL_AMT5,
    SUM(BILL_AMT6 IS NULL) AS null_BILL_AMT6,
    SUM(PAY_AMT1 IS NULL) AS null_PAY_AMT1,
    SUM(PAY_AMT2 IS NULL) AS null_PAY_AMT2,
    SUM(PAY_AMT3 IS NULL) AS null_PAY_AMT3,
    SUM(PAY_AMT4 IS NULL) AS null_PAY_AMT4,
    SUM(PAY_AMT5 IS NULL) AS null_PAY_AMT5,
    SUM(PAY_AMT6 IS NULL) AS null_PAY_AMT6,
    SUM(default_payment_next_month IS NULL) AS null_target
FROM credit_card_default_raw;

------------------------------------------------------------------------
-- SECTION 4: DUPLICATE RECORD ANALYSIS

SELECT COUNT(*) AS duplicate_records
FROM (
    SELECT
        LIMIT_BAL, SEX, EDUCATION, MARRIAGE, AGE,
        PAY_0, PAY_2, PAY_3, PAY_4, PAY_5, PAY_6,
        BILL_AMT1, BILL_AMT2, BILL_AMT3, BILL_AMT4,
        BILL_AMT5, BILL_AMT6,
        PAY_AMT1, PAY_AMT2, PAY_AMT3, PAY_AMT4,
        PAY_AMT5, PAY_AMT6, default_payment_next_month
    FROM credit_card_default_raw
    GROUP BY
        LIMIT_BAL, SEX, EDUCATION, MARRIAGE, AGE,
        PAY_0, PAY_2, PAY_3, PAY_4, PAY_5, PAY_6,
        BILL_AMT1, BILL_AMT2, BILL_AMT3, BILL_AMT4,
        BILL_AMT5, BILL_AMT6,
        PAY_AMT1, PAY_AMT2, PAY_AMT3, PAY_AMT4,
        PAY_AMT5, PAY_AMT6, default_payment_next_month
    HAVING COUNT(*) > 1
) AS duplicates;


SELECT
    SUM(record_count) AS total_records_in_duplicate_groups,
    SUM(record_count - 1) AS extra_duplicate_records
FROM (
    SELECT COUNT(*) AS record_count
    FROM credit_card_default_raw
    GROUP BY
        LIMIT_BAL, SEX, EDUCATION, MARRIAGE, AGE,
        PAY_0, PAY_2, PAY_3, PAY_4, PAY_5, PAY_6,
        BILL_AMT1, BILL_AMT2, BILL_AMT3, BILL_AMT4,
        BILL_AMT5, BILL_AMT6,
        PAY_AMT1, PAY_AMT2, PAY_AMT3, PAY_AMT4,
        PAY_AMT5, PAY_AMT6, default_payment_next_month
    HAVING COUNT(*) > 1
) AS duplicate_groups;


SELECT
    LIMIT_BAL,
    SEX,
    EDUCATION,
    MARRIAGE,
    AGE,
    PAY_0,
    PAY_2,
    PAY_3,
    PAY_4,
    PAY_5,
    PAY_6,
    BILL_AMT1,
    BILL_AMT2,
    BILL_AMT3,
    BILL_AMT4,
    BILL_AMT5,
    BILL_AMT6,
    PAY_AMT1,
    PAY_AMT2,
    PAY_AMT3,
    PAY_AMT4,
    PAY_AMT5,
    PAY_AMT6,
    default_payment_next_month,
    COUNT(*) AS occurrences,
    GROUP_CONCAT(ID ORDER BY ID) AS customer_ids
FROM credit_card_default_raw
GROUP BY
    LIMIT_BAL, SEX, EDUCATION, MARRIAGE, AGE,
    PAY_0, PAY_2, PAY_3, PAY_4, PAY_5, PAY_6,
    BILL_AMT1, BILL_AMT2, BILL_AMT3, BILL_AMT4,
    BILL_AMT5, BILL_AMT6,
    PAY_AMT1, PAY_AMT2, PAY_AMT3, PAY_AMT4,
    PAY_AMT5, PAY_AMT6, default_payment_next_month
HAVING COUNT(*) > 1;

------------------------------------------------------------------------
-- SECTION 5:  Numerical Data Statistical profiling

SELECT
    MIN(LIMIT_BAL) AS min_limit,
    MAX(LIMIT_BAL) AS max_limit,
    AVG(LIMIT_BAL) AS avg_limit,
    MIN(AGE) AS min_age,
    MAX(AGE) AS max_age,
    AVG(AGE) AS avg_age,
    MIN(BILL_AMT1) AS min_bill_amt1,
    MAX(BILL_AMT1) AS max_bill_amt1,
    AVG(BILL_AMT1) AS avg_bill_amt1,
    MIN(PAY_AMT1) AS min_pay_amt1,
    MAX(PAY_AMT1) AS max_pay_amt1,
    AVG(PAY_AMT1) AS avg_pay_amt1
FROM credit_card_default_raw;
------------


SELECT
    MIN(BILL_AMT2), MAX(BILL_AMT2), AVG(BILL_AMT2),
    MIN(BILL_AMT3), MAX(BILL_AMT3), AVG(BILL_AMT3),
    MIN(BILL_AMT4), MAX(BILL_AMT4), AVG(BILL_AMT4),
    MIN(BILL_AMT5), MAX(BILL_AMT5), AVG(BILL_AMT5),
    MIN(BILL_AMT6), MAX(BILL_AMT6), AVG(BILL_AMT6)
FROM credit_card_default_raw;
------------


SELECT
    MIN(PAY_AMT2), MAX(PAY_AMT2), AVG(PAY_AMT2),
    MIN(PAY_AMT3), MAX(PAY_AMT3), AVG(PAY_AMT3),
    MIN(PAY_AMT4), MAX(PAY_AMT4), AVG(PAY_AMT4),
    MIN(PAY_AMT5), MAX(PAY_AMT5), AVG(PAY_AMT5),
    MIN(PAY_AMT6), MAX(PAY_AMT6), AVG(PAY_AMT6)
FROM credit_card_default_raw;
------------

SELECT
    SEX,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY SEX
ORDER BY SEX;
------------

SELECT
    EDUCATION,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY EDUCATION
ORDER BY EDUCATION;

------------
SELECT
    MARRIAGE,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY MARRIAGE
ORDER BY MARRIAGE;

------------
SELECT
    default_payment_next_month,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY default_payment_next_month
ORDER BY default_payment_next_month;

------------
SELECT
    PAY_0,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY PAY_0
ORDER BY PAY_0;

SELECT
    PAY_2,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY PAY_2
ORDER BY PAY_2;

SELECT
    PAY_3,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY PAY_3
ORDER BY PAY_3;

SELECT
    PAY_4,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY PAY_4
ORDER BY PAY_4;

SELECT
    PAY_5,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY PAY_5
ORDER BY PAY_5;

SELECT
    PAY_6,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY PAY_6
ORDER BY PAY_6;

-------------
-- Statistical profiling over ( LIMIT_BAL , AGE )

SELECT
    MIN(LIMIT_BAL) AS min_limit,
    MAX(LIMIT_BAL) AS max_limit,
    ROUND(AVG(LIMIT_BAL), 2) AS avg_limit,
    ROUND(STDDEV_POP(LIMIT_BAL), 2) AS stddev_limit,

    MIN(AGE) AS min_age,
    MAX(AGE) AS max_age,
    ROUND(AVG(AGE), 2) AS avg_age,
    ROUND(STDDEV_POP(AGE), 2) AS stddev_age

FROM credit_card_default_raw;
-------------

WITH ranked_data AS (
    SELECT
        LIMIT_BAL,
        AGE,
        ROW_NUMBER() OVER (ORDER BY LIMIT_BAL) AS rn,
        COUNT(*) OVER () AS total_rows
    FROM credit_card_default_raw
)
SELECT
    AVG(LIMIT_BAL) AS median_limit_bal,
    (SELECT AVG(AGE)
     FROM (
         SELECT AGE,
                ROW_NUMBER() OVER (ORDER BY AGE) AS rn,
                COUNT(*) OVER () AS total_rows
         FROM credit_card_default_raw
     ) AS age_ranked
     WHERE rn IN (15000, 15001)
    ) AS median_age
FROM ranked_data
WHERE rn IN (15000, 15001);
-------------

WITH ranked_data AS (
    SELECT
        LIMIT_BAL,
        AGE,
        CUME_DIST() OVER (ORDER BY LIMIT_BAL) AS limit_percentile,
        CUME_DIST() OVER (ORDER BY AGE) AS age_percentile
    FROM credit_card_default_raw
)
SELECT
    MIN(CASE WHEN limit_percentile >= 0.25 THEN LIMIT_BAL END) AS limit_q1,
    MIN(CASE WHEN limit_percentile >= 0.50 THEN LIMIT_BAL END) AS limit_q2,
    MIN(CASE WHEN limit_percentile >= 0.75 THEN LIMIT_BAL END) AS limit_q3,

    MIN(CASE WHEN age_percentile >= 0.25 THEN AGE END) AS age_q1,
    MIN(CASE WHEN age_percentile >= 0.50 THEN AGE END) AS age_q2,
    MIN(CASE WHEN age_percentile >= 0.75 THEN AGE END) AS age_q3

FROM ranked_data;
-------------

Bill amounts and payment amounts ( STD_DEV , Median )

SELECT
    ROUND(STDDEV_POP(BILL_AMT1), 2) AS std_bill_amt1,
    ROUND(STDDEV_POP(BILL_AMT2), 2) AS std_bill_amt2,
    ROUND(STDDEV_POP(BILL_AMT3), 2) AS std_bill_amt3,
    ROUND(STDDEV_POP(BILL_AMT4), 2) AS std_bill_amt4,
    ROUND(STDDEV_POP(BILL_AMT5), 2) AS std_bill_amt5,
    ROUND(STDDEV_POP(BILL_AMT6), 2) AS std_bill_amt6
FROM credit_card_default_raw;


SELECT
    ROUND(STDDEV_POP(PAY_AMT1), 2) AS std_pay_amt1,
    ROUND(STDDEV_POP(PAY_AMT2), 2) AS std_pay_amt2,
    ROUND(STDDEV_POP(PAY_AMT3), 2) AS std_pay_amt3,
    ROUND(STDDEV_POP(PAY_AMT4), 2) AS std_pay_amt4,
    ROUND(STDDEV_POP(PAY_AMT5), 2) AS std_pay_amt5,
    ROUND(STDDEV_POP(PAY_AMT6), 2) AS std_pay_amt6
FROM credit_card_default_raw;


WITH ranked_data AS (
    SELECT
        BILL_AMT1,
        ROW_NUMBER() OVER (ORDER BY BILL_AMT1) AS rn,
        COUNT(*) OVER () AS total_rows
    FROM credit_card_default_raw
)
SELECT
    AVG(BILL_AMT1) AS median_bill_amt1
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------


WITH ranked_data AS (
    SELECT
        BILL_AMT2,
        ROW_NUMBER() OVER (ORDER BY BILL_AMT2) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(BILL_AMT2) AS median_bill_amt2
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------


WITH ranked_data AS (
    SELECT
        BILL_AMT3,
        ROW_NUMBER() OVER (ORDER BY BILL_AMT3) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(BILL_AMT3) AS median_bill_amt3
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------


WITH ranked_data AS (
    SELECT
        BILL_AMT4,
        ROW_NUMBER() OVER (ORDER BY BILL_AMT4) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(BILL_AMT4) AS median_bill_amt4
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------


WITH ranked_data AS (
    SELECT
        BILL_AMT5,
        ROW_NUMBER() OVER (ORDER BY BILL_AMT5) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(BILL_AMT5) AS median_bill_amt5
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------


WITH ranked_data AS (
    SELECT
        BILL_AMT6,
        ROW_NUMBER() OVER (ORDER BY BILL_AMT6) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(BILL_AMT6) AS median_bill_amt6
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------


WITH ranked_data AS (
    SELECT
        PAY_AMT1,
        ROW_NUMBER() OVER (ORDER BY PAY_AMT1) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(PAY_AMT1) AS median_pay_amt1
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------


WITH ranked_data AS (
    SELECT
        PAY_AMT2,
        ROW_NUMBER() OVER (ORDER BY PAY_AMT2) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(PAY_AMT2) AS median_pay_amt2
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------


WITH ranked_data AS (
    SELECT
        PAY_AMT3,
        ROW_NUMBER() OVER (ORDER BY PAY_AMT3) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(PAY_AMT3) AS median_pay_amt3
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------

WITH ranked_data AS (
    SELECT
        PAY_AMT4,
        ROW_NUMBER() OVER (ORDER BY PAY_AMT4) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(PAY_AMT4) AS median_pay_amt4
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------

WITH ranked_data AS (
    SELECT
        PAY_AMT5,
        ROW_NUMBER() OVER (ORDER BY PAY_AMT5) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(PAY_AMT5) AS median_pay_amt5
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------

WITH ranked_data AS (
    SELECT
        PAY_AMT6,
        ROW_NUMBER() OVER (ORDER BY PAY_AMT6) AS rn
    FROM credit_card_default_raw
)
SELECT
    AVG(PAY_AMT6) AS median_pay_amt6
FROM ranked_data
WHERE rn IN (15000, 15001);
----------------

-- UNIQUE VALUES IN ( BILL_AMT , PAY_AMT )

SELECT
    COUNT(DISTINCT BILL_AMT1) AS unique_bill_amt1,
    COUNT(DISTINCT BILL_AMT2) AS unique_bill_amt2,
    COUNT(DISTINCT BILL_AMT3) AS unique_bill_amt3,
    COUNT(DISTINCT BILL_AMT4) AS unique_bill_amt4,
    COUNT(DISTINCT BILL_AMT5) AS unique_bill_amt5,
    COUNT(DISTINCT BILL_AMT6) AS unique_bill_amt6,

    COUNT(DISTINCT PAY_AMT1) AS unique_pay_amt1,
    COUNT(DISTINCT PAY_AMT2) AS unique_pay_amt2,
    COUNT(DISTINCT PAY_AMT3) AS unique_pay_amt3,
    COUNT(DISTINCT PAY_AMT4) AS unique_pay_amt4,
    COUNT(DISTINCT PAY_AMT5) AS unique_pay_amt5,
    COUNT(DISTINCT PAY_AMT6) AS unique_pay_amt6
FROM credit_card_default_raw;
----------------

-- ID sequence and range

SELECT
    MIN(ID) AS min_id,
    MAX(ID) AS max_id,
    COUNT(DISTINCT ID) AS unique_ids,
    COUNT(*) AS total_records
FROM credit_card_default_raw;
----------------

( Categorical columns profiling )

SELECT
    'SEX' AS column_name,
    GROUP_CONCAT(DISTINCT SEX ORDER BY SEX) AS distinct_values
FROM credit_card_default_raw

UNION ALL

SELECT
    'EDUCATION',
    GROUP_CONCAT(DISTINCT EDUCATION ORDER BY EDUCATION)
FROM credit_card_default_raw

UNION ALL

SELECT
    'MARRIAGE',
    GROUP_CONCAT(DISTINCT MARRIAGE ORDER BY MARRIAGE)
FROM credit_card_default_raw

UNION ALL

SELECT
    'default_payment_next_month',
    GROUP_CONCAT(
        DISTINCT default_payment_next_month
        ORDER BY default_payment_next_month
    )
FROM credit_card_default_raw;
----------------

LIMIT_BAL frequency distribution

SELECT
    LIMIT_BAL,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY LIMIT_BAL
ORDER BY LIMIT_BAL;
----------------

AGE distribution

SELECT
    AGE,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM credit_card_default_raw),
        2
    ) AS percentage
FROM credit_card_default_raw
GROUP BY AGE
ORDER BY AGE;
----------------

BILL_AMT distribution

SELECT
    'BILL_AMT1' AS column_name,
    COUNT(*) AS total_records,
    SUM(BILL_AMT1 < 0) AS negative_values,
    SUM(BILL_AMT1 = 0) AS zero_values,
    SUM(BILL_AMT1 > 0) AS positive_values
FROM credit_card_default_raw

UNION ALL

SELECT
    'BILL_AMT2',
    COUNT(*),
    SUM(BILL_AMT2 < 0),
    SUM(BILL_AMT2 = 0),
    SUM(BILL_AMT2 > 0)
FROM credit_card_default_raw

UNION ALL

SELECT
    'BILL_AMT3',
    COUNT(*),
    SUM(BILL_AMT3 < 0),
    SUM(BILL_AMT3 = 0),
    SUM(BILL_AMT3 > 0)
FROM credit_card_default_raw

UNION ALL

SELECT
    'BILL_AMT4',
    COUNT(*),
    SUM(BILL_AMT4 < 0),
    SUM(BILL_AMT4 = 0),
    SUM(BILL_AMT4 > 0)
FROM credit_card_default_raw

UNION ALL

SELECT
    'BILL_AMT5',
    COUNT(*),
    SUM(BILL_AMT5 < 0),
    SUM(BILL_AMT5 = 0),
    SUM(BILL_AMT5 > 0)
FROM credit_card_default_raw

UNION ALL

SELECT
    'BILL_AMT6',
    COUNT(*),
    SUM(BILL_AMT6 < 0),
    SUM(BILL_AMT6 = 0),
    SUM(BILL_AMT6 > 0)
FROM credit_card_default_raw;
----------------

PAY_AMT distribution

SELECT
    'PAY_AMT1' AS column_name,
    COUNT(*) AS total_records,
    SUM(PAY_AMT1 = 0) AS zero_payments,
    SUM(PAY_AMT1 > 0) AS positive_payments
FROM credit_card_default_raw

UNION ALL

SELECT 'PAY_AMT2', COUNT(*), SUM(PAY_AMT2 = 0), SUM(PAY_AMT2 > 0)
FROM credit_card_default_raw

UNION ALL

SELECT 'PAY_AMT3', COUNT(*), SUM(PAY_AMT3 = 0), SUM(PAY_AMT3 > 0)
FROM credit_card_default_raw

UNION ALL

SELECT 'PAY_AMT4', COUNT(*), SUM(PAY_AMT4 = 0), SUM(PAY_AMT4 > 0)
FROM credit_card_default_raw

UNION ALL

SELECT 'PAY_AMT5', COUNT(*), SUM(PAY_AMT5 = 0), SUM(PAY_AMT5 > 0)
FROM credit_card_default_raw

UNION ALL

SELECT 'PAY_AMT6', COUNT(*), SUM(PAY_AMT6 = 0), SUM(PAY_AMT6 > 0)
FROM credit_card_default_raw;
