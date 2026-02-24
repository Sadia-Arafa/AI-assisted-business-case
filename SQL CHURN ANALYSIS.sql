select*from [customer churn] ;

SELECT COUNT(customerID)from [customer churn] 

SELECT 
    'Overall' AS Category, 
    'Total' AS Type, 
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]

SELECT 
    'Gender' AS Category, 
    gender AS Type, 
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]
GROUP BY gender

SELECT 
    'Contract' AS Category, 
    Contract AS Type, 
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]
GROUP BY Contract

SELECT 
    'InternetService' AS Category, 
    InternetService AS Type, 
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]
GROUP BY InternetService
ORDER BY Category, ChurnPercentage DESC;

SELECT 
    'SeniorCitizen' AS Category, 
    SeniorCitizen AS Value, 
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]
GROUP BY SeniorCitizen;

SELECT 
    'Dependents' AS Category, 
    Dependents, 
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]
GROUP BY Dependents;

SELECT 
    'OnlineSecurity' AS Category, 
    OnlineSecurity, 
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]
GROUP BY OnlineSecurity;

SELECT 
    'TechSupport' AS Category, 
    TechSupport, 
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]
GROUP BY TechSupport;

SELECT 
    'PaymentMethod' AS Category, 
    PaymentMethod, 
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]
GROUP BY PaymentMethod;

SELECT 
    'PaperlessBilling' AS Category, 
    PaperlessBilling, 
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]
GROUP BY PaperlessBilling;

SELECT 
    CASE 
        WHEN tenure <= 12 THEN '0-1 Year'
        WHEN tenure <= 24 THEN '1-2 Years'
        WHEN tenure <= 48 THEN '2-4 Years'
        ELSE 'Over 4 Years' 
    END AS TenureRange,
    COUNT(*) AS TotalCustomers,
    ROUND(SUM(CAST(Churn AS FLOAT)) / COUNT(*) * 100, 2) AS ChurnPercentage
FROM [customer churn]
GROUP BY 
    CASE 
        WHEN tenure <= 12 THEN '0-1 Year'
        WHEN tenure <= 24 THEN '1-2 Years'
        WHEN tenure <= 48 THEN '2-4 Years'
        ELSE 'Over 4 Years' 
    END
ORDER BY ChurnPercentage DESC;








