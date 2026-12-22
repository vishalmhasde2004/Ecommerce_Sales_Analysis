USE ecommerce_db;


-- Q19. What is the month-wise sales trend?

SELECT
    Year,
    Month,
    SUM(Sales) AS Total_Sales
FROM ecommerce_sales
GROUP BY Year, Month
ORDER BY Year, 
    CASE Month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END;






-- Q20. In which month were the highest sales recorded?


SELECT
    Month,
    SUM(Sales) AS Total_Sales
FROM ecommerce_sales
GROUP BY Month
ORDER BY Total_Sales DESC
LIMIT 1;





-- Q21. What is the weekday-wise sales performance?

SELECT
    Weekday,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales
FROM ecommerce_sales
GROUP BY Weekday
ORDER BY Total_Sales DESC;






-- Q22. What is the year-wise revenue comparison?

SELECT
    Year,
    SUM(Sales) AS Total_Revenue
FROM ecommerce_sales
GROUP BY Year
ORDER BY Year;






-- Q23. In which month were the highest number of orders placed?

SELECT
    Month,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM ecommerce_sales
GROUP BY Month
ORDER BY Total_Orders DESC
LIMIT 1;






