Investigation 01: Repayment Status vs Default Rate
--------------------------------------------------

SELECT
    PAY_0,
    COUNT(*) AS total_customers,

    SUM(default_payment_next_month = 1) AS defaulted_customers,

    SUM(default_payment_next_month = 0) AS non_defaulted_customers,

    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate_percentage

FROM credit_card_default_raw

GROUP BY PAY_0
ORDER BY PAY_0;

/* Key Findings:

Customers with PAY_0 = 2 had a default rate of 69.14% , Customers with PAY_0 = 3 had a default rate of 75.78%.
PAY_0 = 7 recorded the highest default rate at 77.78% , but this group contained only 9 customers.
Customers with PAY_0 values of -2, -1 and 0 had comparatively lower default rates.
Conclusion: The results indicate an association between repayment status and next-month default behaviour. Higher repayment delays generally correspond to higher default rates, although small group sizes require cautious interpretation.         */

--------------------------------------------------
PAY_2 vs Default Rate


SELECT
    PAY_2,
    COUNT(*) AS total_customers,

    SUM(default_payment_next_month = 1) AS defaulted_customers,

    SUM(default_payment_next_month = 0) AS non_defaulted_customers,

    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate_percentage

FROM credit_card_default_raw

GROUP BY PAY_2
ORDER BY PAY_2;

/* Key Findings:

PAY_2 = 2 recorded a default rate of 55.61% across 3,927 customers , PAY_2 = 3 recorded a default rate of 61.66% across 326 customers.
PAY_2 = 6 recorded the highest default rate of 75%, but this group contained only 12 customers.
PAY_2 = -1 and 0 recorded comparatively lower default rates of 15.97% and 15.91%.
Conclusion: Customers with repayment status 2 and 3 showed considerably higher default rates than customers with status 0. This pattern is consistent with the PAY_0 investigation.    */

--------------------------------------------------
PAY_3 vs Default Rate


SELECT
    PAY_3,
    COUNT(*) AS total_customers,

    SUM(default_payment_next_month = 1) AS defaulted_customers,

    SUM(default_payment_next_month = 0) AS non_defaulted_customers,

    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate_percentage

FROM credit_card_default_raw

GROUP BY PAY_3
ORDER BY PAY_3;

/* Key Findings:

PAY_3 = 7 recorded the highest default rate of 81.48%, with 27 customers , PAY_3 = 2 recorded a default rate of 51.56%, across 3,819 customers.
PAY_3 = 3 recorded a default rate of 57.50%, across 240 customers , PAY_3 = -1 recorded the lowest default rate of 15.59%.
Conclusion: Higher repayment delay categories generally exhibit higher default rates than status 0. This pattern is also visible in the PAY_0 and PAY_2 investigations.         */

--------------------------------------------------
PAY_4 vs Default Rate


SELECT
    PAY_4,
    COUNT(*) AS total_customers,

    SUM(default_payment_next_month = 1) AS defaulted_customers,

    SUM(default_payment_next_month = 0) AS non_defaulted_customers,

    ROUND(
        AVG(default_payment_next_month) * 100,
        2
    ) AS default_rate_percentage

FROM credit_card_default_raw

GROUP BY PAY_4
ORDER BY PAY_4;

/* Key observations:

1. Repayment status 2 has a 52.33% default rate, substantially higher than status 0 at 18.33%.
2. Statuses 3 and 4 also show elevated default rates: 61.11% and 66.67%.
3. Status 7 has the highest observed rate (82.76%), but represents only 58 customers.
4. Statuses 1, 6, and 8 have very small customer counts, so their percentages should be interpreted cautiously.
Important EDA finding: Statuses 2 and 3 consistently show higher default rates than status 0 across all four months. This suggests a strong association between repayment delays and the likelihood of next-month default.              */
--------------------------------------------------
PAY_5 vs Default Rate

SELECT
    PAY_5,
    COUNT(*) AS total_customers,
    SUM(default_payment_next_month = 1) AS defaulted_customers,
    SUM(default_payment_next_month = 0) AS non_defaulted_customers,
    ROUND(AVG(default_payment_next_month) * 100, 2) AS default_rate_percentage
FROM credit_card_default_raw
GROUP BY PAY_5
ORDER BY PAY_5;

/* Key observations:
1. Status 2 has a default rate of 54.19%, compared with 18.85% for status 0.
2. Statuses 3 and 4 also have high default rates: 63.48% and 60.71%.
3. Status 7 has an 82.76% default rate, based on 58 customers.
4. Status 8 shows 100%, but it represents only one customer. We should not draw a meaningful conclusion from that percentage.
Finding so far: Across all five months, repayment status 2 and 3 have consistently higher default rates than status 0.           */
--------------------------------------------------
PAY_6 vs Default Rate

SELECT
    PAY_6,
    COUNT(*) AS total_customers,
    SUM(default_payment_next_month = 1) AS defaulted_customers,
    SUM(default_payment_next_month = 0) AS non_defaulted_customers,
    ROUND(AVG(default_payment_next_month) * 100, 2) AS default_rate_percentage
FROM credit_card_default_raw
GROUP BY PAY_6
ORDER BY PAY_6;

/*Key observations:
- Status 2 has a 50.65% default rate, compared with 18.84% for status 0.
- Status 3 has a 64.13% default rate.
- Status 7 has an 82.61% default rate, but represents only 46 customers.
- Status 8 has a 100% rate, but only 2 customers. This is too small a group for a reliable conclusion.     */   
--------------------------------------------------    

Overall EDA findings

1. Higher default rates with repayment delays: Statuses 2 and 3 consistently show substantially higher default rates than status 0 across all six months.
2. Status 2: Its default rate ranges from 50.65% to 69.14%.
3. Status 3: Its default rate ranges from 57.50% to 75.78%.
4. Status 0: Its default rate ranges from 12.81% to 18.85%.
5. Rare repayment categories: Some categories have very few customers, so their unusually high default percentages should not be treated as reliable patterns.

Business interpretation: Repayment history appears to be an important indicator associated with customers' next-month default risk. This finding may help identify customer groups that deserve closer attention when assessing credit risk.

One important limitation: these are grouped associations, not proof of causation. Also, the customer groups can differ across repayment-status categories and months.








