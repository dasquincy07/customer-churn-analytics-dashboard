-- ======================================
-- Customer Churn Analytics SQL Analysis
-- ======================================

-- 1. Data Quality Check
SELECT 
    COUNT(*) as total_rows,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) as churned_count,
    SUM(
        CASE 
            WHEN TotalCharges IS NULL 
            OR TotalCharges = ' ' 
            THEN 1 ELSE 0 
        END
    ) as missing_total_charges
FROM customers;


-- 2. Data Cleaning
UPDATE customers 
SET TotalCharges = 0 
WHERE TotalCharges = ' '
OR TotalCharges IS NULL;


-- 3. Overall Customer Churn Rate
SELECT 
    COUNT(*) AS total_customers,
    SUM(
        CASE 
            WHEN Churn='Yes' 
            THEN 1 ELSE 0 
        END
    ) AS churned_customers,

    ROUND(
        100.0 *
        SUM(
            CASE 
                WHEN Churn='Yes'
                THEN 1 ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers;


-- 4. Churn by Contract Type
SELECT 
    Contract,

    COUNT(*) AS total_customers,

    SUM(
        CASE 
            WHEN Churn='Yes'
            THEN 1 ELSE 0
        END
    ) AS churned_customers,

    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN Churn='Yes'
                THEN 1 ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customers

GROUP BY Contract

ORDER BY churn_rate_percentage DESC;


-- 5. Churn by Spending Tier
SELECT 

CASE 

WHEN MonthlyCharges < 40
THEN 'Low (< $40)'

WHEN MonthlyCharges >= 40
AND MonthlyCharges < 80
THEN 'Medium ($40 - $80)'

ELSE 'High (> $80)'

END AS spending_tier,

COUNT(*) AS total_customers,

SUM(
CASE
WHEN Churn='Yes'
THEN 1 ELSE 0
END
) AS churned_customers,

ROUND(
100.0 *
SUM(
CASE
WHEN Churn='Yes'
THEN 1 ELSE 0
END
) / COUNT(*),
2
) AS churn_rate_percentage

FROM customers

GROUP BY spending_tier

ORDER BY spending_tier;