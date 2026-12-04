SELECT
    COUNT(*) AS total_customers,
    MIN(LIMIT_BAL) AS minimum_credit_limit,
    MAX(LIMIT_BAL) AS maximum_credit_limit,
    ROUND(AVG(LIMIT_BAL), 2) AS average_credit_limit,
    ROUND(
        (
            SELECT AVG(sorted_limits.LIMIT_BAL)
            FROM (
                SELECT
                    LIMIT_BAL,
                    ROW_NUMBER() OVER (ORDER BY LIMIT_BAL) AS rn,
                    COUNT(*) OVER () AS total_rows
                FROM credit_card_default_raw
            ) AS sorted_limits
            WHERE sorted_limits.rn IN (
                FLOOR((sorted_limits.total_rows + 1) / 2),
                FLOOR((sorted_limits.total_rows + 2) / 2)
            )
        ), 2
    ) AS median_credit_limit,
    ROUND(STDDEV(LIMIT_BAL), 2) AS std_credit_limit
FROM credit_card_default_raw;


/* Key Findings:

Total customer records: 30,000
Minimum credit limit: 10,000
Maximum credit limit: 1,000,000
Average credit limit: 167,484.32
Median credit limit: 140,000
Standard deviation: 129,745.50         */
--------------------------------------------
Credit Limit vs Default Rates ( LIMIT_BAL )

SELECT
    CASE
        WHEN LIMIT_BAL BETWEEN 10000 AND 50000
            THEN 'Very Low (10K-50K)'

        WHEN LIMIT_BAL BETWEEN 50001 AND 100000
            THEN 'Low (50K-100K)'

        WHEN LIMIT_BAL BETWEEN 100001 AND 200000
            THEN 'Medium (100K-200K)'

        WHEN LIMIT_BAL BETWEEN 200001 AND 300000
            THEN 'High (200K-300K)'

        WHEN LIMIT_BAL BETWEEN 300001 AND 500000
            THEN 'Very High (300K-500K)'

        WHEN LIMIT_BAL > 500000
            THEN 'Premium (500K+)'
    END AS credit_limit_group,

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

GROUP BY credit_limit_group

ORDER BY MIN(LIMIT_BAL);


/* 
Key observations
1. Highest default rate: Very Low group – 31.79%.
2. Lowest default rate: Premium group – 11.17%, but it contains only 206 customers.
3. Largest customer group: Medium – 7,880 customers.
4. Default rate decreases progressively across all six credit-limit categories.
5. Very Low group ka default rate Premium group se approximately 2.85 times hai.    

Business Interpretation:
Customers in lower credit-limit categories showed higher observed default rates than customers in higher credit-limit categories. Credit limit may be a useful variable for customer risk segmentation.

Validation:
Total customers across all groups: 30,000
Defaulted customers: 6,636
Non-defaulted customers: 23,364
All customer records were assigned to a credit-limit group.


Limitations:
The analysis identifies an association, not causation.
Other factors, such as repayment history, age and financial behaviour, may influence default risk.          */