Sex vs Default Rates


SELECT
    SEX,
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

GROUP BY SEX
ORDER BY SEX;


/*
Business Interpretation:
The two coded SEX categories show a difference in observed default rates. This is a descriptive association and does not establish that gender causes default behaviour.

Validation:
Total customers: 30,000
Defaulted customers: 6,636
Non-defaulted customers: 23,364
All records were included in the two categories.

Conclusion:
The analysis identifies a difference in default rates between the two SEX categories. This variable can be documented as an exploratory finding, but the difference alone should not be used to make individual credit decisions.               */