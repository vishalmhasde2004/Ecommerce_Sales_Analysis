USE ecommerce_db;


-- Q24. Which payment method is used the most?

SELECT
    Payment_Method,
    COUNT(Order_ID) AS Total_Orders
FROM ecommerce_sales
GROUP BY Payment_Method
ORDER BY Total_Orders DESC
LIMIT 1;





-- Q25. What is the distribution of orders by order status?

SELECT
    Order_Status,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(
        COUNT(Order_ID) * 100.0 / (SELECT COUNT(*) FROM ecommerce_sales),
        2
    ) AS Order_Percentage
FROM ecommerce_sales
GROUP BY Order_Status
ORDER BY Total_Orders DESC;







-- Q26. What is the average delivery time in days?

SELECT
    ROUND(AVG(Delivery_Days), 2) AS Average_Delivery_Days
FROM ecommerce_sales
WHERE Delivery_Days IS NOT NULL;






-- Q27. Which products have the highest average customer ratings?

SELECT
    Product_Name,
    ROUND(AVG(Rating), 2) AS Average_Rating,
    COUNT(Rating) AS Total_Ratings
FROM ecommerce_sales
WHERE Rating IS NOT NULL
GROUP BY Product_Name
ORDER BY Average_Rating DESC
LIMIT 10;






-- Q28. Which product category has the highest average rating?

SELECT
    Category,
    ROUND(AVG(Rating), 2) AS Average_Rating,
    COUNT(Rating) AS Total_Ratings
FROM ecommerce_sales
WHERE Rating IS NOT NULL
GROUP BY Category
ORDER BY Average_Rating DESC
LIMIT 1;






-- Q29. Is there any relationship between discounts and sales?

SELECT
    Discount,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(AVG(Sales), 2) AS Average_Sales,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM ecommerce_sales
GROUP BY Discount
ORDER BY Discount;








-- Q30. Which products take the longest time to deliver?

SELECT
    Product_Name,
    ROUND(AVG(Delivery_Days), 2) AS Average_Delivery_Days,
    MAX(Delivery_Days) AS Maximum_Delivery_Days
FROM ecommerce_sales
WHERE Delivery_Days IS NOT NULL
GROUP BY Product_Name
ORDER BY Average_Delivery_Days DESC
LIMIT 10;