/*
==========================================================
Project : Amazon Sales Analytics
Author  : Vedant Lingade
Database: PostgreSQL
Dataset : Amazon Sales Dataset (100,000 Records)
Tools   : PostgreSQL | Python | Power BI
==========================================================
*/

-- ========================================================
-- SECTION 1 : SALES PERFORMANCE ANALYSIS
-- ========================================================

-- Business Question 1:
-- Which product categories generate the highest revenue?

SELECT
    Category,
    ROUND(SUM(TotalAmount), 2) AS Revenue
FROM amazon_sales
GROUP BY Category
ORDER BY Revenue DESC;

/*
BUSINESS INSIGHT 

Electronics is the highest revenue-generating category, contributing ₹15.58 million in sales. This
suggests that electronic products are the primary revenue driver and should remain a strategic focus
for inventory planning, marketing campaigns, and promotional offers.

*/



-- Business Question 2:
-- Which brands generate the highest revenue?

SELECT
    Brand,
    ROUND(SUM(TotalAmount), 2) AS Revenue
FROM amazon_sales
GROUP BY Brand
ORDER BY Revenue DESC;

/*
Business Insight: CoreTech is the top-performing brand and contributes the highest revenue, 
making it a key focus area for sales and marketing.

*/



-- ========================================================
-- Business Question 3
-- Which products generate the highest revenue?
-- ========================================================

SELECT
    ProductName,
    ROUND(SUM(TotalAmount), 2) AS Revenue
FROM amazon_sales
GROUP BY ProductName
ORDER BY Revenue DESC
LIMIT 10;





/*
Business Insight

Memory Card 128GB is the highest revenue-generating product, followed closely by LED Desk Lamp and Mechanical Keyboard. 
These products should be prioritized for inventory planning, 
promotional campaigns, and demand forecasting, as they contribute significantly to overall sales.

*/



-- ========================================================
-- Business Question 4
-- Which states generate the highest revenue?
-- ========================================================

SELECT
    State,
    ROUND(SUM(TotalAmount), 2) AS Revenue
FROM amazon_sales
GROUP BY State
ORDER BY Revenue DESC;

/*
Business Insight

Texas (TX) is the highest revenue-generating state, contributing ₹22.86 million in sales. 
This indicates a strong customer base and high purchasing activity in Texas. Amazon should prioritize inventory planning, 
logistics,and targeted marketing campaigns in this region to maximize future sales.
*/



--Which city generates the highest revenue?


SELECT
    City,
    ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazon_sales
GROUP BY City
ORDER BY Revenue DESC;

/*Business Insight 

Charlotte is the highest revenue-generating city, contributing ₹4.75 million in sales. 
This indicates strong customer demand and purchasing activity in Charlotte. The company should focus on maintaining 
inventory availability,improving logistics, and running targeted marketing campaigns in this region to sustain revenue growth.
*/



-- ========================================================
-- Business Question 6
-- What is the monthly revenue trend?
-- ========================================================

SELECT
    DATE_TRUNC('month', OrderDate) AS Month,
    ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazon_sales
GROUP BY DATE_TRUNC('month', OrderDate)
ORDER BY Month;



-- ========================================================
-- Business Question 7
-- Top 10 Customers by Revenue
-- ========================================================

SELECT
    CustomerID,
    CustomerName,
    ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazon_sales
GROUP BY CustomerID, CustomerName
ORDER BY Revenue DESC
LIMIT 10;

/*
BUSINESS INSIGHT 

Pooja Patel is the highest revenue-generating customer with total purchases of ₹5,436.04. The company should consider 
loyalty programs,personalized recommendations, and exclusive offers to retain high-value customers and increase their lifetime value.
*/


-- ========================================================
-- Business Question 8
-- Most Preferred Payment Method
-- ========================================================

SELECT
    PaymentMethod,
    COUNT(*) AS TotalOrders
FROM amazon_sales
GROUP BY PaymentMethod
ORDER BY TotalOrders DESC;

/*
Credit Card is the most preferred payment method with 35,038 orders. 
Introducing cashback offers or reward programs for credit card payments could improve customer satisfaction and encourage repeat purchases.
*/



-- ========================================================
-- Business Question 9
-- Order Status Distribution
-- ========================================================

SELECT
    OrderStatus,
    COUNT(*) AS TotalOrders
FROM amazon_sales
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;

/*
BUSINESS INSIGHT 
74,628 orders have been successfully delivered, indicating a strong order fulfillment rate. 
The company should focus on reducing pending and shipped orders to further improve customer satisfaction and operational efficiency.
*/



-- ========================================================
-- Business Question 10
-- Quantity Sold by Category
-- ========================================================

SELECT
    Category,
    SUM(Quantity) AS TotalQuantity
FROM amazon_sales
GROUP BY Category
ORDER BY TotalQuantity DESC;

/*
BUSINESS INSIGHT 
Electronics is the highest-selling category with 50,696 units sold, indicating strong customer demand. 
Increasing product variety and maintaining sufficient inventory in this category can help drive additional sales growth.
*/



-- ========================================================
-- Business Question 11
-- Quantity Sold by Brand
-- ========================================================

SELECT
    Brand,
    SUM(Quantity) AS TotalQuantity
FROM amazon_sales
GROUP BY Brand
ORDER BY TotalQuantity DESC;

/* 
BUSINESS INSIGHT 
CoreTech is the highest-selling brand with 30,430 units sold, demonstrating strong customer preference. 
Maintaining product availability and strengthening partnerships with this brand can contribute to sustained revenue growth
*/


--=============================================
--Business Question 12
--Which products receive the highest average discount?
--==============================================

SELECT
    ProductName,
    ROUND(AVG(Discount),2) AS AverageDiscount
FROM amazon_sales
GROUP BY ProductName
ORDER BY AverageDiscount DESC
LIMIT 10;



--Which states have the highest average order value?


SELECT
    State,
    ROUND(AVG(TotalAmount),2) AS AverageOrderValue
FROM amazon_sales
GROUP BY State
ORDER BY AverageOrderValue DESC;




--Which payment method generates the highest revenue?


SELECT
    PaymentMethod,
    ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazon_sales
GROUP BY PaymentMethod
ORDER BY Revenue DESC;




--Which month generates the highest revenue?

SELECT
    EXTRACT(MONTH FROM OrderDate) AS Month,
    ROUND(SUM(TotalAmount),2) AS Revenue
FROM amazon_sales
GROUP BY Month
ORDER BY Revenue DESC;






-- ========================================================
-- Business Question 16
-- Which customers have placed more than one order?
-- ========================================================

SELECT
    CustomerID,
    CustomerName,
    COUNT(OrderID) AS TotalOrders
FROM amazon_sales
GROUP BY CustomerID, CustomerName
HAVING COUNT(OrderID) > 1
ORDER BY TotalOrders DESC;




--Which products have generated more than ₹1,000,000 in revenue?


select 
		ProductName,
		round(sum(TotalAmount),2) as Revenue
from amazon_sales
group by ProductName
having sum(TotalAmount) > 100000
order by Revenue desc;


-- ========================================================
-- Business Question 18
-- Customers spending above average customer spending
-- ========================================================

SELECT
    CustomerID,
    CustomerName,
    ROUND(SUM(TotalAmount),2) AS TotalSpent
FROM amazon_sales
GROUP BY CustomerID, CustomerName
HAVING SUM(TotalAmount) >
(
    SELECT
        AVG(CustomerTotal)
    FROM
    (
        SELECT
            SUM(TotalAmount) AS CustomerTotal
        FROM amazon_sales
        GROUP BY CustomerID
    ) AS AvgCustomerSpend
)
ORDER BY TotalSpent DESC;




-- ========================================================
-- Business Question 19
-- Classify orders by value
-- ========================================================

SELECT
    OrderID,
    TotalAmount,

    CASE

        WHEN TotalAmount >= 1500 THEN 'High Value'

        WHEN TotalAmount >= 700 THEN 'Medium Value'

        ELSE 'Low Value'

    END AS OrderCategory

FROM amazon_sales;


-- ========================================================
-- Business Question 20
-- Top 10 Customers using CTE
-- ========================================================

WITH CustomerRevenue AS
(
    SELECT
        CustomerID,
        CustomerName,
        ROUND(SUM(TotalAmount),2) AS Revenue

    FROM amazon_sales

    GROUP BY CustomerID, CustomerName
)

SELECT *

FROM CustomerRevenue

ORDER BY Revenue DESC

LIMIT 10;



-- ========================================================
-- Business Question 21
-- Rank Customers using ROW_NUMBER()
-- ========================================================

SELECT
    CustomerID,
    CustomerName,
    ROUND(SUM(TotalAmount),2) AS Revenue,

    ROW_NUMBER() OVER(
        ORDER BY SUM(TotalAmount) DESC
    ) AS CustomerRank

FROM amazon_sales

GROUP BY CustomerID, CustomerName;




--Rank Customers using RANK()


SELECT
    CustomerID,
    CustomerName,
    ROUND(SUM(TotalAmount),2) AS Revenue,

    RANK() OVER(
        ORDER BY SUM(TotalAmount) DESC
    ) AS CustomerRank

FROM amazon_sales

GROUP BY CustomerID, CustomerName;



-- Use DENSE_RANK()

SELECT
    CustomerID,
    CustomerName,
    ROUND(SUM(TotalAmount),2) AS Revenue,

    DENSE_RANK() OVER(
        ORDER BY SUM(TotalAmount) DESC
    ) AS CustomerRank

FROM amazon_sales

GROUP BY CustomerID, CustomerName;


--Previous Month Revenue (LAG())

WITH MonthlyRevenue AS
(
    SELECT
        DATE_TRUNC('month', OrderDate) AS Month,
        SUM(TotalAmount) AS Revenue

    FROM amazon_sales

    GROUP BY DATE_TRUNC('month', OrderDate)
)

SELECT
    Month,
    Revenue,

    LAG(Revenue) OVER(
        ORDER BY Month
    ) AS PreviousMonthRevenue

FROM MonthlyRevenue;





-- Next Month Revenue (LEAD())

WITH MonthlyRevenue AS
(
    SELECT
        DATE_TRUNC('month', OrderDate) AS Month,
        SUM(TotalAmount) AS Revenue

    FROM amazon_sales

    GROUP BY DATE_TRUNC('month', OrderDate)
)

SELECT
    Month,
    Revenue,

    LEAD(Revenue) OVER(
        ORDER BY Month
    ) AS NextMonthRevenue

FROM MonthlyRevenue;






-- ========================================================
-- Business Question 26
-- Display customer and product details for every order
-- using INNER JOIN
-- ========================================================

SELECT
    o.OrderID,
    c.CustomerName,
    p.ProductName,
    o.Quantity,
    o.TotalAmount

FROM orders o

INNER JOIN customers c
    ON o.CustomerID = c.CustomerID

INNER JOIN products p
    ON o.ProductID = p.ProductID

ORDER BY o.OrderDate

LIMIT 10;






-- ========================================================
-- Business Question 27
-- Find customers with no orders
-- ========================================================

SELECT
    c.CustomerID,
    c.CustomerName,
    o.OrderID
FROM customers c

LEFT JOIN orders o
    ON c.CustomerID = o.CustomerID

WHERE o.OrderID IS NULL;








-- ========================================================
-- Business Question 28
-- Display all products including those with no orders
-- ========================================================

SELECT
    p.ProductID,
    p.ProductName,
    o.OrderID,
    o.TotalAmount
FROM orders o

RIGHT JOIN products p
    ON o.ProductID = p.ProductID

ORDER BY p.ProductName;




-- ========================================================
-- Business Question 29
-- FULL OUTER JOIN
-- ========================================================

SELECT
    c.CustomerID,
    c.CustomerName,
    o.OrderID,
    o.TotalAmount
FROM customers c

FULL OUTER JOIN orders o
    ON c.CustomerID = o.CustomerID

ORDER BY c.CustomerID NULLS LAST
LIMIT 20;