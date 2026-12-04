

Education vs Default Rates

SELECT
    EDUCATION,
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

GROUP BY EDUCATION
ORDER BY EDUCATION;


Key Findings:
Education code 3 had the highest observed default rate at 25.16%.
Education code 0 had a 0% default rate, but contained only 14 customers.
Education code 2 had the largest population, with 14,030 customers.
Codes 1, 2 and 3 had substantially larger populations than codes 4, 5 and 6.
Codes 0, 5 and 6 require further investigation to understand their meaning.

Business Interpretation:
Default rates differ across the observed education categories. Education may be relevant for further exploratory credit-risk analysis, but the results do not establish causation.
Data Quality Observation:
Some education codes require verification against the dataset's data dictionary. No records were removed or modified during this investigation.

Validation:
Total customers: 30,000
Defaulted customers: 6,636
Non-defaulted customers: 23,364
All records were included in the analysis.

Conclusion:
The analysis identifies differences in default rates across education categories. Further investigation of special or potentially unclassified codes is required before data cleaning.