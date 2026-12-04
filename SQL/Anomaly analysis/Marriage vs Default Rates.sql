Marriage vs Default Rates

SELECT
    MARRIAGE,
    COUNT(*) AS total_customers,

    SUM(default_payment_next_month = 1)
        AS defaulted_customers,

    SUM(default_payment_next_month = 0)
        AS non_defaulted_customers,

    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate_percentage

FROM credit_card_default_raw

GROUP BY MARRIAGE
ORDER BY MARRIAGE;


/*
Business Interpretation:
Default rates differ across the observed marriage categories. However, the results do not establish that marital status causes default behaviour.
Data Quality Observation:
The meaning of all category codes, particularly codes 0 and 3, should be verified against the dataset's data dictionary before cleaning.

Validation:
Total customers: 30,000
Defaulted customers: 6,636
Non-defaulted customers: 23,364
All records were included in the four observed categories.

Conclusion:
The analysis identifies differences in default rates across marriage categories. Further investigation of special codes is required before making data-cleaning decisions.         */