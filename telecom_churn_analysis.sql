-- ================================================
-- Telecom Customer Churn Analysis
-- Analyst: Jainil Srivastava
-- Dataset: Telecom Churn Dataset (Kaggle)
-- Tool: PostgreSQL
-- ================================================


-- QUERY 1: Full Data Overview
SELECT * FROM telecom_churn;


-- QUERY 2: Overall Churn Rate
SELECT
    ROUND(AVG(CASE WHEN churn = 'TRUE' THEN 1.0 ELSE 0.0 END)*100, 2) AS churn_rate_percent
FROM telecom_churn;


-- QUERY 3: Churn by International Plan
SELECT
    international_plan,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'TRUE' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(AVG(CASE WHEN churn = 'TRUE' THEN 1.0 ELSE 0.0 END)*100, 2) AS churn_rate_percent
FROM telecom_churn
GROUP BY international_plan
ORDER BY churn_rate_percent DESC;


-- QUERY 4: International Plan + Avg Service Calls
SELECT
    international_plan,
    ROUND(AVG(customer_service_calls), 2) AS avg_service_calls,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'TRUE' THEN 1 ELSE 0 END) AS churned,
    ROUND(AVG(CASE WHEN churn = 'TRUE' THEN 1.0 ELSE 0.0 END)*100, 2) AS churn_rate_percent
FROM telecom_churn
GROUP BY international_plan
ORDER BY churn_rate_percent DESC;


-- QUERY 5: Customer Service Calls vs Churn
SELECT
    customer_service_calls,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'TRUE' THEN 1 ELSE 0 END) AS churned,
    ROUND(AVG(CASE WHEN churn = 'TRUE' THEN 1.0 ELSE 0.0 END)*100, 2) AS churn_rate_percent
FROM telecom_churn
GROUP BY customer_service_calls
ORDER BY customer_service_calls ASC;


-- QUERY 6: Tenure Bucket vs Churn
-- Note: account_length is in DAYS not months
SELECT
    CASE
        WHEN account_length BETWEEN 0 AND 90 THEN '0-3 months'
        WHEN account_length BETWEEN 91 AND 180 THEN '3-6 months'
        WHEN account_length BETWEEN 181 AND 365 THEN '6-12 months'
        ELSE '1 year+'
    END AS tenure_bucket,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'TRUE' THEN 1 ELSE 0 END) AS churned,
    ROUND(AVG(CASE WHEN churn = 'TRUE' THEN 1.0 ELSE 0.0 END)*100, 2) AS churn_rate_percent
FROM telecom_churn
GROUP BY tenure_bucket
ORDER BY churn_rate_percent DESC;


-- QUERY 7: Day Charges vs Churn
SELECT
    CASE
        WHEN total_day_charge < 20 THEN 'Low (< $20)'
        WHEN total_day_charge BETWEEN 20 AND 35 THEN 'Medium ($20-$35)'
        WHEN total_day_charge BETWEEN 35 AND 50 THEN 'High ($35-$50)'
        ELSE 'Very High (> $50)'
    END AS charge_bucket,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'TRUE' THEN 1 ELSE 0 END) AS churned,
    ROUND(AVG(CASE WHEN churn = 'TRUE' THEN 1.0 ELSE 0.0 END)*100, 2) AS churn_rate_percent
FROM telecom_churn
GROUP BY charge_bucket
ORDER BY churn_rate_percent DESC;