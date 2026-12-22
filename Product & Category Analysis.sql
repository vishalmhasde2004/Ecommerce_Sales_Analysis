USE ecommerce_db;


-- Question 1: Top 10 Best-Selling Products

SELECT
    Product_Name,
    SUM(Quantity) AS Total_Quantity_Sold
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;




-- Question 2: Top 10 Products by Revenue

SELECT
    Product_Name,
    ROUND(SUM(Sales), 2) AS Total_Revenue
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY Total_Revenue DESC
LIMIT 10;





-- Question 3: Category-wise Total Sales

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Category_Sales
FROM ecommerce_sales
GROUP BY Category
ORDER BY Category_Sales DESC;




-- Question 4: Category-wise Product Quantity

SELECT
    Category,
    SUM(Quantity) AS Total_Quantity_Sold
FROM ecommerce_sales
GROUP BY Category
ORDER BY Total_Quantity_Sold DESC;




-- Question 5: Highest Revenue Generating Category

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Revenue
FROM ecommerce_sales
GROUP BY Category
ORDER BY Total_Revenue DESC
LIMIT 1;




-- Question 6: Products Receiving Highest Discounts

SELECT
    Product_Name,
    ROUND(AVG(Discount), 2) AS Average_Discount
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY Average_Discount DESC
LIMIT 10;



