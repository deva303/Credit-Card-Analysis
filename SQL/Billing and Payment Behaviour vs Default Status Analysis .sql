Billing and Payment Behaviour vs Default Status Analysis

SELECT
    default_payment_next_month,

    COUNT(*) AS total_customers,

    ROUND(AVG(BILL_AMT1), 2) AS avg_bill_amt1,
    ROUND(AVG(BILL_AMT2), 2) AS avg_bill_amt2,
    ROUND(AVG(BILL_AMT3), 2) AS avg_bill_amt3,
    ROUND(AVG(BILL_AMT4), 2) AS avg_bill_amt4,
    ROUND(AVG(BILL_AMT5), 2) AS avg_bill_amt5,
    ROUND(AVG(BILL_AMT6), 2) AS avg_bill_amt6,

    ROUND(AVG(PAY_AMT1), 2) AS avg_pay_amt1,
    ROUND(AVG(PAY_AMT2), 2) AS avg_pay_amt2,
    ROUND(AVG(PAY_AMT3), 2) AS avg_pay_amt3,
    ROUND(AVG(PAY_AMT4), 2) AS avg_pay_amt4,
    ROUND(AVG(PAY_AMT5), 2) AS avg_pay_amt5,
    ROUND(AVG(PAY_AMT6), 2) AS avg_pay_amt6

FROM credit_card_default_raw

GROUP BY default_payment_next_month
ORDER BY default_payment_next_month;


/* 
Key Findings:
Defaulted customers had lower average payment amounts across all six months.
For PAY_AMT1, the defaulted group paid an average of 3,397.04 compared with 6,307.34 for the non-defaulted group.
This represents approximately 46% lower average payment in PAY_AMT1.
Defaulted customers also had slightly lower average billing amounts across all six months.
Payment amounts showed a more noticeable difference between the two customer groups than billing amounts.


Business Interpretation:
Lower average payment amounts are associated with customers who defaulted on their next-month payment. Payment behaviour may therefore be useful for further credit-risk analysis.


Validation:
Total customers: 30,000
Non-defaulted customers: 23,364
Defaulted customers: 6,636


Limitations:
These are group-level averages, not individual customer payment patterns.
The analysis identifies associations and does not establish causation.
Average values may be influenced by extreme billing or payment amounts.                     */