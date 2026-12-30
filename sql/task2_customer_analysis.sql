-- Task 2: SQL and Data Extraction
-- Dataset: IBM Telco Customer Churn

-- 1. Display first 10 customers
SELECT * FROM customers LIMIT 10;

-- 2. Find churned customers
SELECT customer_id, tenure, monthly_charges
FROM customers
WHERE churn = 'Yes';

-- 3. Top 10 customers by total charges
SELECT customer_id, total_charges
FROM customers
ORDER BY total_charges DESC
LIMIT 10;

-- 4. Customer count by contract
SELECT contract, COUNT(*) AS total_customers
FROM customers
GROUP BY contract;

-- 5. Churn rate by contract
SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY contract;

-- 6. Average monthly charges by internet service
SELECT internet_service, AVG(monthly_charges) AS average_charges
FROM customers
GROUP BY internet_service;

-- 7. Customers above average monthly charges
SELECT customer_id, monthly_charges
FROM customers
WHERE monthly_charges > (SELECT AVG(monthly_charges) FROM customers);

-- 8. Rank customers by total charges
SELECT
    customer_id,
    total_charges,
    RANK() OVER (ORDER BY total_charges DESC) AS customer_rank
FROM customers;
-- 9. Create a view for contract-wise churn analysis

CREATE VIEW IF NOT EXISTS contract_churn_view AS
SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY contract;

-- 10. Retrieve data from the view

SELECT * FROM contract_churn_view;