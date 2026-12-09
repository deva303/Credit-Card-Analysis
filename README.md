# Credit-Card-Analysis

## 1. Project Overview
End-to-End Data Analytics Project on the Default of Credit Card Clients dataset using SQL (MySQL) and Power BI. Includes data exploration, data cleaning, data validation, interactive dashboard development, and business insights.

## 2. Business Problem
Credit card companies lose money when customers fail to pay their monthly dues on time a situation known as credit default. For a bank or lender, knowing in advance which customers might miss their next payment helps them manage financial risk, decide safe credit limits, and reduce bad debt. Relying only on basic rules        (like checking a single month's bill) often misses gradual changes in a customer's spending and repayment habits over time.

## 3. Project Objective
The objective of this project is to analyze historical credit card data and predict whether a client will default on their payment next month  using:
* Customer demographics (age, gender, education, marital status)
* Given credit limit (LIMIT_BAL)
* Past 6 months of payment history (PAY_0 to PAY_6)
* Monthly bill statements and actual payments made (BILL_AMT & PAY_AMT)

## 4. Dataset Description
This project uses the *[Default of Credit Card Clients Dataset](https://uci.edu)* from the UCI Machine Learning Repository                                        (also available on [Kaggle](https://kaggle.com)). It contains demographic, credit, billing, and repayment records for *30,000 credit card clients                    in Taiwan* from April 2005 to September 2005.

## 5. Dataset Overview
* Total Records:* 30,000 clients
* Total Features:* 23 explanatory variables (+1 ID column) and 1 binary target variable
* Missing Values:* 0 nulls (contains undocumented category codes like 0 and -2 that require preprocessing)
* Target Distribution:* Imbalanced — ~22.1% Default (1) vs. ~77.9% Non-Default (0)

## 6. Tools & Technologies
MySQL, Power BI, Excel

## 7. Project Workflow
1. Understand business problem
2. Gather requirements
3. Collect data
4. Explore data (EDA)
5. Clean and prepare data
6. Analyze data
7. Visualize data
8. Generate insights
9. Present recommendations

## 8. Data Cleaning Decisions

The following actions were completed:

1. Created a separate working table for cleaning.
2. Added a PRIMARY KEY constraint to the ID column.
3. Audited NULL values across all columns.
4. Identified and removed 35 redundant duplicate records.
5. Validated demographic columns.
6. Investigated undocumented categorical codes.
7. Validated repayment status columns.
8. Checked financial columns for unusual or invalid values.
9. Validated the binary target column.
10. Performed final data quality checks.

Undocumented categorical codes were retained rather than deleted or recoded without reliable definitions.


## 9. Dashboard Visual

![Credit Card Analysis](<Reports/Dashboard Overview.png>)


## 10. Business Recommendations

1. **Monitor Low Credit Limit Customers:** Customers with lower credit limits showed higher default rates. Banks should monitor this segment more closely and assess repayment capacity before increasing credit exposure.

2. **Strengthen Repayment Monitoring:** Customers with delayed repayment statuses showed significantly higher default rates. Banks should introduce early-warning alerts and timely follow-ups for customers with overdue payments.

3. **Identify High-Risk Age Groups:** Older customer groups showed relatively higher default rates in this dataset. Banks can monitor repayment behaviour across age segments while avoiding decisions based on age alone.

4. **Review Credit Utilization Patterns:** Defaulted customers had consistently higher average credit utilization across all six months. Banks should monitor high utilization and provide suitable repayment guidance.

5. **Implement Risk-Based Customer Monitoring:** Banks should combine repayment history, credit utilization, credit limit and other relevant indicators to identify customers who may need additional monitoring or support.
