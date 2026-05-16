# Key Findings — Telecom Customer Churn Analysis

## Overview
Total customers analyzed: 3,333  
Overall churn rate: **14.49%** (483 customers lost)

---

## Finding 1: International Plan Subscribers Churn at 3x the Average Rate

- Customers WITH international plan: **42.41% churn rate**
- Customers WITHOUT international plan: **11.50% churn rate**

**Business Insight:**  
International plan subscribers are the highest-value customers — they pay a premium for 
international calling. Yet they churn at nearly 4x the rate of regular customers. This 
strongly suggests the international plan is not delivering perceived value — likely a 
pricing problem, not a service problem (avg service calls for this group are actually 
*lower* than non-international customers).

**Recommendation:**  
Introduce a competitive unlimited international calling tier. The current plan pricing 
appears to be driving silent dissatisfaction — customers leave without complaining.

---

## Finding 2: Customer Service Calls Reveal a Clear Danger Zone

| Calls Made | Churn Rate |
|---|---|
| 0 calls | 13.20% |
| 1 call | 10.33% |
| 2 calls | 11.46% |
| 3 calls | 10.26% |
| **4 calls** | **45.78%** |
| 5 calls | 60.61% |
| 6 calls | 63.64% |
| 9 calls | 100.00%* |

*Small sample size (n=2) — interpret with caution.

**Business Insight:**  
Churn rate is stable at ~10-13% for customers making 0-3 service calls. At the 4th call, 
churn nearly quadruples to 45.78%. Every customer who called 9 times left the company. 
This suggests unresolved issues — not just bad service — are driving churn.

**Recommendation:**  
Implement a real-time alert system: flag any customer reaching their 4th service call. 
Deploy a retention specialist or proactive offer (discount, free upgrade) at that exact 
moment. The cost of a retention offer is far lower than acquiring a new customer.

---

## Finding 3: Churn is Not Tenure-Driven

| Tenure | Churn Rate |
|---|---|
| 0-3 months | 13.29% |
| 3-6 months | 15.32% |
| 6-12 months | 14.77% |

**Business Insight:**  
Churn is remarkably consistent across all tenure buckets — new and older customers 
leave at similar rates. This rules out onboarding failure or loyalty decay as primary 
drivers. The problem is structural — pricing and service quality — not lifecycle-based.

**Note:** account_length column represents days, not months. No customers in this 
dataset exceed 1 year of tenure.

---

## Finding 4: High Day Charges are the Strongest Churn Predictor

| Daily Charge | Churn Rate |
|---|---|
| Low (< $20) | 11.61% |
| Medium ($20-$35) | 9.68% |
| High ($35-$50) | 21.12% |
| **Very High (> $50)** | **74.14%** |

**Business Insight:**  
74% of customers billed over $50/day churn — this is the single strongest churn 
predictor in the dataset. Heavy users are being billed the most and leaving the fastest. 
This is a classic sign of pricing that penalizes loyal, high-usage customers.

**Recommendation:**  
Introduce a capped or unlimited day-calling plan for heavy users. Retaining even 30% 
of the Very High charge churners would represent significant revenue recovery.

---

## Summary of Recommendations

| Priority | Action | Expected Impact |
|---|---|---|
| High | Reprice international plan | Reduce 42% churn in premium segment |
| High | Trigger retention alert at 4th service call | Intercept customers before they decide to leave |
| High | Introduce heavy-user pricing cap | Address 74% churn in highest-billing segment |

---

## Limitations
- Dataset does not include call reason data — root cause of service calls cannot be 
  determined from this analysis alone
- Sample sizes for extreme values (9 calls, very high charges) are small — 
  findings directionally valid but should be validated with larger data
- Geographic and demographic variables not analyzed in this version

---

*Analysis conducted by Jainil Srivastava | Tool: PostgreSQL | May 2026*
