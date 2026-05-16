# Telecom Customer Churn Analysis

## Project Overview
This project analyzes customer churn behavior for a telecom company using SQL (PostgreSQL). 
The goal was to identify key drivers of churn and provide actionable business recommendations 
to reduce customer attrition.

## Business Problem
Customer acquisition costs 5x more than retention. With an overall churn rate of 14.49%, 
understanding *who* is churning and *why* is critical to the company's revenue strategy.

## Dataset
- **Source:** Kaggle — Telecom Churn Dataset
- **Size:** 3,333 customers, 20 columns
- **Tool:** PostgreSQL

## Key Findings

| Factor | Insight |
|---|---|
| International Plan | Subscribers churn at 42.41% — 3x the company average |
| Customer Service Calls | Churn spikes to 45.78% at 4+ calls — clear danger zone |
| Account Tenure | Churn is consistent across tenure — not a tenure-driven problem |
| Day Charges | Customers billed over $50/day churn at 74.14% |

## Business Recommendations
1. **Reprice the International Plan** — 42% churn signals customers feel the plan is not worth the cost. Introduce a competitive unlimited international tier.
2. **Trigger retention alerts at the 4th service call** — Deploy a proactive retention offer (discount, plan upgrade) before the customer decides to leave.
3. **Review high-usage pricing** — Customers paying $50+/day churn at 74%. A capped pricing plan for heavy users could significantly reduce attrition.

## Files in this Repository
| File | Description |
|---|---|
| `telecom_churn_analysis.sql` | All SQL queries used for analysis |
| `findings.md` | Detailed findings and business insights |

## Tools Used
- PostgreSQL — Data extraction and analysis
- Tableau Public — Data visualization (dashboard link below)

## Dashboard
*Tableau Public dashboard link — coming soon*

## Author
**Jainil Srivastava**  
PGDM — Institute of Management Studies, Ghaziabad  
[LinkedIn](https://www.linkedin.com/in/jainil-srivastava-247a08197)
