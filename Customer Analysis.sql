USE ecommerce_db;

-- Question 13: Who are the top 10 customers based on total spending?

SELECT
    Customer_ID,
    Customer_Name,
    SUM(Sales) AS Total_Spending
FROM ecommerce_sales
GROUP BY Customer_ID, Customer_Name
ORDER BY Total_Spending DESC
LIMIT 10;




-- Qustion 14: 	What is the sales comparison between male and female customers?

SELECT
    Gender,
    SUM(Sales) AS Total_Sales,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    AVG(Sales) AS Average_Sales
FROM ecommerce_sales
GROUP BY Gender
ORDER BY Total_Sales DESC;






-- Question 15: Which age group of customers makes the most purchases?

SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS Age_Group,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales) AS Total_Sales
FROM ecommerce_sales
GROUP BY
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END
ORDER BY Total_Orders DESC;









-- Question 16: Which city has the highest number of customers?

SELECT
    City,
    COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM ecommerce_sales
GROUP BY City
ORDER BY Total_Customers DESC
LIMIT 1;







-- Question 17: Which city generates the highest revenue?

SELECT
    City,
    SUM(Sales) AS Total_Revenue
FROM ecommerce_sales
GROUP BY City
ORDER BY Total_Revenue DESC
LIMIT 1;


-- Question 18: How many repeat customers are there?

SELECT
    COUNT(*) AS Repeat_Customers
FROM (
    SELECT
        Customer_ID
    FROM ecommerce_sales
    GROUP BY Customer_ID
    HAVING COUNT(DISTINCT Order_ID) > 1
) AS repeat_customer;