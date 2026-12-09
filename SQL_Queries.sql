SELECT * FROM clean_ecommerce;

SHOW TABLES;

SELECT COUNT(Order_ID) AS Total_Orders
FROM clean_ecommerce;

SELECT SUM(Sales) AS Total_Sales
FROM clean_ecommerce;


SELECT
    Product,
    SUM(net_amount) AS Total_Sales
FROM clean_ecommerce
GROUP BY Product
ORDER BY Total_Sales DESC;


SELECT SUM(Profit) AS Total_Profit
FROM clean_ecommerce;


SELECT SUM(Qty) AS Total_Quantity
FROM clean_ecommerce;


SELECT
    City,
    SUM(net_amount) AS Total_Sales
FROM clean_ecommerce
GROUP BY city
ORDER BY Total_Sales DESC;


SELECT
    Month,
    SUM(net_amount) AS Total_Sales
FROM clean_ecommerce
GROUP BY MONTH
ORDER BY Total_Sales DESC;


SELECT
    Product,
    SUM(profit) AS profit
FROM clean_ecommerce
GROUP BY Product
ORDER BY profit DESC;


SELECT 
    payment_mode,
    COUNT(*) AS Total_Orders
FROM clean_ecommerce
GROUP BY payment_mode;


SELECT *
FROM clean_ecommerce
WHERE Order_Status = 'Cancelled';


SELECT
    Payment_Mode,
    COUNT(Order_ID) AS Total_Cancelled
FROM clean_ecommerce
WHERE Order_Status = 'Cancelled'
GROUP BY Payment_Mode;


SELECT COUNT(Order_ID) AS Cancelled_Orders
FROM clean_ecommerce
WHERE Order_Status = 'Cancelled';


SELECT
    Order_ID,
    Customer_Name,
    Product,
    Discount,
    Sales,
    Net_Amount
FROM clean_ecommerce
ORDER BY Discount DESC
LIMIT 20;


SELECT *
FROM clean_ecommerce
WHERE Discount > 10
ORDER BY Discount DESC;


SELECT AVG(Discount) AS Average_Discount
FROM clean_ecommerce;


SELECT
    State,
    SUM(Sales) AS Total_Sales
FROM clean_ecommerce
GROUP BY State
ORDER BY Total_Sales DESC;


SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM clean_ecommerce
GROUP BY Category;


SELECT
    Payment_Mode,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales
FROM clean_ecommerce
GROUP BY Payment_Mode
ORDER BY Total_Sales DESC;


SELECT
    Category,
    SUM(Sales) AS Category_Sales,
    ROUND(
        SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM clean_ecommerce),
        2
    ) AS Sales_Percentage
FROM clean_ecommerce
GROUP BY Category;


SELECT
    Year,
    Month,
    SUM(Profit) AS Monthly_Profit,
    LAG(SUM(Profit)) OVER (
        ORDER BY Year, MIN(Order_Date)
    ) AS Previous_Month_Profit
FROM clean_ecommerce
GROUP BY Year, Month
ORDER BY Year, MIN(Order_Date);