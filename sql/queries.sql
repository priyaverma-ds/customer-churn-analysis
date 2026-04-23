-- =========================================
-- Customer Churn Analysis - SQL Project
-- =========================================

-- 1. Create Database
CREATE DATABASE churn_project;

-- 2. Use Database
USE churn_project;

-- =========================================
-- NOTE:
-- Table imported using MySQL Import Wizard
-- File: cleaned_churn.csv
-- Rename table to: cleaned_churn (if needed)
-- =========================================

-- Rename table (ONLY if name is cleaned_churn.csv)
RENAME TABLE `cleaned_churn.csv` TO cleaned_churn;

-- =========================================
-- 3. View Dataset
-- =========================================
SELECT * 
FROM cleaned_churn;

-- =========================================
-- 4. Churn Analysis
-- =========================================

-- Total customers by churn
SELECT 
    Churn, 
    COUNT(*) AS total_customers
FROM cleaned_churn
GROUP BY Churn;

-- Churn percentage
SELECT 
    Churn,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM cleaned_churn), 2) AS churn_percentage
FROM cleaned_churn
GROUP BY Churn;

-- =========================================
-- 5. Contract Analysis
-- =========================================

-- Churn by contract type

-- Churn by Contract Type
SELECT 
    Contract, 
    COUNT(*) AS churn_count
FROM cleaned_churn
WHERE Churn = 'Yes'
GROUP BY Contract
ORDER BY churn_count DESC;

-- =========================================
-- 6. Charges Analysis
-- =========================================

-- Average monthly charges (churned customers)
SELECT 
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM cleaned_churn
WHERE Churn = 'Yes';

-- =========================================
-- 7. Tenure Analysis
-- =========================================

-- Average tenure (churned customers)
SELECT 
    ROUND(AVG(tenure), 2) AS avg_tenure
FROM cleaned_churn
WHERE Churn = 'Yes';

-- =========================================
-- 8. Risk-Based Analysis
-- =========================================

-- High risk customers (high charges + monthly contract)
SELECT *
FROM cleaned_churn
WHERE MonthlyCharges > 70 
AND Contract = 'Month-to-month';

-- Low tenure customers (new users)
SELECT *
FROM cleaned_churn
WHERE tenure < 12;

-- =========================================
-- 9. Advanced Analysis
-- =========================================

-- Combined churn indicators by contract
SELECT 
    Contract,
    ROUND(AVG(MonthlyCharges), 2) AS avg_charges,
    ROUND(AVG(tenure), 2) AS avg_tenure
FROM cleaned_churn
WHERE Churn = 'Yes'
GROUP BY Contract;


