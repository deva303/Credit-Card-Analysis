### 1. Overall Customer Default Analysis

**Business Question:** What percentage of customers defaulted on their credit card payments?

| Customer Category | Customers | Percentage |
|---|---:|---:|
| Non-defaulted | 23,335 | 77.87% |
| Defaulted | 6,630 | 22.13% |
| Total | 29,965 | 100% |

**Key Insight:**
22.13% of customers defaulted on their credit card payments, while 77.87% did not default.

**Dashboard KPI:** Customer Default Rate – 22.13%



### 2. Age Group-wise Default Analysis

**Business Question:** Which age groups have the highest customer default rates?

| Age Group | Customers | Defaulted Customers | Default Rate |
|---|---:|---:|---:|
| 20-29 | 9,603 | 2,196 | 22.87% |
| 30-39 | 11,226 | 2,275 | 20.27% |
| 40-49 | 6,456 | 1,481 | 22.94% |
| 50-59 | 2,341 | 582 | 24.86% |
| 60-69 | 314 | 89 | 28.34% |
| 70+ | 25 | 7 | 28.00% |

**Key Insights:**
- The 60-69 age group has the highest observed default rate at 28.34%.
- The 30-39 age group has the lowest default rate at 20.27%.
- The 70+ age group has a small sample size of only 25 customers, so its rate should be interpreted cautiously.

**Dashboard Visualization:** Default Rate by Age Group (Bar Chart).



### 3. Education-wise Default Analysis

**Business Question:** How does the customer default rate vary across education categories?

| Education Code | Customers | Defaulted Customers | Default Rate |
|---|---:|---:|---:|
| 3 | 4,915 | 1,237 | 25.17% |
| 2 | 14,019 | 3,328 | 23.74% |
| 1 | 10,563 | 2,032 | 19.24% |
| 6 | 51 | 8 | 15.69% |
| 5 | 280 | 18 | 6.43% |
| 4 | 123 | 7 | 5.69% |
| 0 | 14 | 0 | 0.00% |

**Key Insights:**
- Education code 3 has the highest default rate among documented codes at 25.17%.
- Education code 2 has a default rate of 23.74%.
- Education code 1 has a default rate of 19.24%.
- Undocumented codes 0, 5, and 6 were retained and analyzed separately. Their results require caution due to limited sample sizes.

**Dashboard Visualization:** Default Rate by Education Code (Bar Chart).



### 4. Marriage-wise Default Analysis

**Business Question:** How does the customer default rate vary across marriage categories?

| Marriage Code | Customers | Defaulted Customers | Default Rate |
|---|---:|---:|---:|
| 3 (Others) | 323 | 84 | 26.01% |
| 1 (Married) | 13,643 | 3,201 | 23.46% |
| 2 (Single) | 15,945 | 3,340 | 20.95% |
| 0 (Undocumented) | 54 | 5 | 9.26% |

**Key Insights:**
- Marriage code 3 has the highest observed default rate at 26.01%.
- Married customers have a default rate of 23.46%.
- Single customers have a default rate of 20.95%.
- Code 0 is undocumented and was retained separately.

**Dashboard Visualization:** Default Rate by Marriage Category (Bar Chart).



### 5. Gender-wise Default Analysis

**Business Question:** How does the customer default rate differ between male and female customers?

| Gender | Customers | Defaulted Customers | Default Rate |
|---|---:|---:|---:|
| Male | 11,874 | 2,869 | 24.16% |
| Female | 18,091 | 3,761 | 20.79% |

**Key Insights:**
- Male customers have an observed default rate of 24.16%.
- Female customers have an observed default rate of 20.79%.
- The difference between the two default rates is 3.37 percentage points.

**Dashboard Visualization:** Default Rate by Gender (Bar Chart).



### 6. Credit Limit-wise Default Analysis

**Business Question:** Do customers with lower credit limits have higher default rates?

| Credit Limit Group | Customers | Defaulted Customers | Default Rate |
|---|---:|---:|---:|
| 10K-50K | 7,673 | 2,439 | 31.79% |
| 50K-100K | 4,817 | 1,244 | 25.83% |
| 100K-200K | 7,867 | 1,534 | 19.50% |
| 200K-300K | 5,053 | 811 | 16.05% |
| 300K-500K | 4,349 | 579 | 13.31% |
| 500K+ | 206 | 23 | 11.17% |

**Key Insights:**
- The 10K-50K group has the highest default rate at 31.79%.
- The 500K+ group has the lowest default rate at 11.17%.
- Default rates show a decreasing pattern as credit limit groups increase.
- The 500K+ group has a relatively small sample size of 206 customers.

**Dashboard Visualization:** Default Rate by Credit Limit Group (Bar Chart).



### 7. Repayment Status-wise Default Analysis (PAY_0)

**Business Question:** How does the latest repayment status relate to customer default?

| PAY_0 Code | Customers | Defaulted Customers | Default Rate |
|---:|---:|---:|---:|
| -2 | 2,750 | 364 | 13.24% |
| -1 | 5,682 | 954 | 16.79% |
| 0 | 14,737 | 1,888 | 12.81% |
| 1 | 3,667 | 1,248 | 34.03% |
| 2 | 2,666 | 1,843 | 69.13% |
| 3 | 322 | 244 | 75.78% |
| 4 | 76 | 52 | 68.42% |
| 5 | 26 | 13 | 50.00% |
| 6 | 11 | 6 | 54.55% |
| 7 | 9 | 7 | 77.78% |
| 8 | 19 | 11 | 57.89% |

**Key Insights:**
- PAY_0 code 7 has the highest observed default rate at 77.78%, but represents only 9 customers.
- Code 3 has a default rate of 75.78% across 322 customers.
- Code 2 has a default rate of 69.13% across 2,666 customers.
- Codes 1 and above generally show higher default rates than codes -2, -1, and 0.

**Dashboard Visualization:** Default Rate by Repayment Status (PAY_0).



### 8. Average Bill Amount vs Default Status

Key Findings
Non-defaulting customers recorded higher average bill amounts than defaulting customers across all six billing months.
Both customer groups showed a declining trend in average bill amounts from BILL_AMT1 to BILL_AMT6.
The difference between the two groups narrowed over the observed billing periods:

BILL_AMT1: 3,505.91
BILL_AMT6: 784.85
The difference in average bill amounts alone does not establish a causal relationship with default behaviour.

Business Insight
Non-defaulting customers consistently recorded higher average bill amounts than defaulting customers across all six billing months. However, the difference between the groups gradually narrowed across the observed billing periods.

Visualization Recommendation
Line Chart: Average Bill Amount by Default Status
X-axis: Billing Month (BILL_AMT1 to BILL_AMT6)
Y-axis: Average Bill Amount
Legend: Default Status (0 = Non-Default, 1 = Default)



### 9.  Average Payment Amount vs Default Status

Key Findings
Non-defaulting customers recorded higher average payment amounts than defaulting customers across all six payment months.
The largest difference was observed in PAY_AMT2, approximately 3,256.87.
Defaulting customers' average payments remained between 3,158.48 and 3,444.60, whereas non-defaulting customers' averages ranged from 5,254.62 to 6,648.59.
Lower average payment amounts were associated with a higher observed default rate in this dataset. However, this comparison does not establish causation.

Business Insight
Defaulting customers consistently made lower average payments than non-defaulting customers across all six payment months. This suggests that historical payment behaviour may be an important factor to examine when analysing credit card default patterns.

Visualization Recommendation
Line Chart: Average Payment Amount by Default Status
X-axis: Payment Month (PAY_AMT1 to PAY_AMT6)
Y-axis: Average Payment Amount
Legend: Default Status (0 = Non-Default, 1 = Default)



### 10. Average Credit Limit by Default Status

Key Findings
Non-defaulting customers have an average credit limit of 178,084.51.
Defaulting customers have an average credit limit of 129,984.57.
The difference between the two groups is approximately 48,099.94.
Defaulting customers have a lower average credit limit than non-defaulting customers in this dataset.
This is an observed association and does not establish a causal relationship.

Business Insight
Customers who defaulted had a lower average credit limit compared to customers who did not default. This suggests that credit limit is a useful variable to consider when analysing credit card default patterns.

Conclusion
The analysis identifies a difference in average credit limits between defaulting and non-defaulting customers. Credit limit should be examined alongside repayment behaviour, payment amounts, and other customer characteristics to understand default patterns more comprehensively.