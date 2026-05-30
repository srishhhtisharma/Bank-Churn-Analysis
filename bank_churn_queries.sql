
-- Bank Customer Churn Analysis
USE bank_churn;
-- Total Customers
SELECT COUNT(*) AS total_customers 
FROM churn_data;
-- Churn vs Retained Customers
SELECT churn, COUNT(*) AS count,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM churn_data), 2) AS percentage
FROM churn_data
GROUP BY churn;
-- Overall Churn Rate
SELECT 
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM churn_data;
-- Country Wise Churn
SELECT country,
COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM churn_data
GROUP BY country
ORDER BY churn_rate DESC;
-- Gender Wise Churn
SELECT gender,
COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM churn_data
GROUP BY gender;
-- Age Group Wise Churn
SELECT 
CASE 
    WHEN age < 30 THEN 'Young (18-29)'
    WHEN age BETWEEN 30 AND 45 THEN 'Middle (30-45)'
    WHEN age BETWEEN 46 AND 60 THEN 'Senior (46-60)'
    ELSE 'Old (60+)'
END AS age_group,
COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM churn_data
GROUP BY age_group
ORDER BY churn_rate DESC;
-- Credit Score Wise Churn
SELECT 
CASE 
    WHEN credit_score < 580 THEN 'Poor (<580)'
    WHEN credit_score BETWEEN 580 AND 669 THEN 'Fair (580-669)'
    WHEN credit_score BETWEEN 670 AND 739 THEN 'Good (670-739)'
    WHEN credit_score BETWEEN 740 AND 799 THEN 'Very Good (740-799)'
    ELSE 'Excellent (800+)'
END AS credit_segment,
COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM churn_data
GROUP BY credit_segment
ORDER BY churn_rate DESC;
-- Balance Wise Churn
SELECT 
CASE 
    WHEN balance = 0 THEN 'Zero Balance'
    WHEN balance < 50000 THEN 'Low (<50K)'
    WHEN balance BETWEEN 50000 AND 100000 THEN 'Medium (50K-100K)'
    WHEN balance BETWEEN 100001 AND 150000 THEN 'High (100K-150K)'
    ELSE 'Very High (150K+)'
END AS balance_segment,
COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM churn_data
GROUP BY balance_segment
ORDER BY churn_rate DESC;
-- Active Member Wise Churn
SELECT active_member,
COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM churn_data
GROUP BY active_member;
-- Products Wise Churn
SELECT products_number,
COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM churn_data
GROUP BY products_number
ORDER BY churn_rate DESC;