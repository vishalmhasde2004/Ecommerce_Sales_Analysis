USE ecommerce_db;


-- Question 1: Total Orders

SELECT COUNT(DISTINCT Order_ID) AS Total_Orders
FROM ecommerce_sales;



-- Question 2: Total Revenue

SELECT
    ROUND(SUM(Sales), 2) AS Total_Revenue
FROM ecommerce_sales;



-- Question 3: Total Quantity of Products Sold

SELECT
    SUM(Quantity) AS Total_Quantity_Sold
FROM ecommerce_sales;




-- Question 4: Average Order Value (AOV)

SELECT
    ROUND(
        SUM(Sales) / COUNT(DISTINCT Order_ID),
        2
    ) AS Average_Order_Value
FROM ecommerce_sales;




-- Question 5: Total Unique Customers

SELECT
    COUNT(DISTINCT Customer_ID) AS Total_Unique_Customers
FROM ecommerce_sales;




-- Question 6: Average Discount

SELECT
    ROUND(AVG(Discount), 2) AS Average_Discount
FROM ecommerce_sales;




