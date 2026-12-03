Age vs Default Rates

SELECT
    CASE
        WHEN AGE BETWEEN 20 AND 29 THEN '20-29'
        WHEN AGE BETWEEN 30 AND 39 THEN '30-39'
        WHEN AGE BETWEEN 40 AND 49 THEN '40-49'
        WHEN AGE BETWEEN 50 AND 59 THEN '50-59'
        WHEN AGE BETWEEN 60 AND 69 THEN '60-69'
        WHEN AGE >= 70 THEN '70+'
    END AS age_group,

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

GROUP BY age_group

ORDER BY MIN(AGE);


/*
Key Findings:
The 60–69 age group had the highest observed default rate at 28.34%, with 314 customers.
The 30–39 age group had the lowest default rate at 20.25%.
The 30–39 age group also had the largest customer population, with 11,238 customers.
Default rates did not increase consistently with age.
The 70+ age group contained only 25 customers , so its result should be interpreted cautiously.

Business Interpretation:
Age groups show some differences in observed default rates, but the relationship is not linear. Age may be useful for further credit-risk analysis, but it should not be considered independently.

Validation:
Total customers: 30,000
Defaulted customers: 6,636
Non-defaulted customers: 23,364
All records were assigned to an age group.

Limitations:
The 70+ age group has a very small sample size.
This analysis identifies association, not causation.
Other variables, including repayment history and credit limit, may influence default behaviour.              */
