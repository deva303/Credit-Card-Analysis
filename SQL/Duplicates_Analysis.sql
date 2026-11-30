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

------------------------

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

------------------------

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
