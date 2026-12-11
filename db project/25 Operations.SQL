USE online_store_db;

-- Q1: Which customer placed each order?

SELECT o.Order_ID, c.Full_Name, o.Order_Date,
  o.Order_Status, o.Total_Amount
FROM Orders o
     JOIN Customers c ON c.Customer_ID = o.Customer_ID
     ORDER BY o.Order_Date;
 
 
-- Q2: What does each order contain, and who sells each item?

SELECT o.Order_ID, c.Full_Name, p.Product_Name, s.Seller_Name,
       od.Quantity, od.Unit_Price,
       od.Quantity * od.Unit_Price AS Line_Total
FROM Orders o
JOIN Customers c
    ON c.Customer_ID = o.Customer_ID
JOIN Order_Details od
    ON od.Order_ID = o.Order_ID
JOIN Products p
    ON p.Product_ID = od.Product_ID
JOIN Sellers s
    ON s.Seller_ID = p.Seller_ID
ORDER BY o.Order_ID, p.Product_Name;

-- Q3: Which customers have never ordered?

SELECT c.Customer_ID, c.Full_Name, c.Email
FROM Customers c
LEFT JOIN Orders o
    ON o.Customer_ID = c.Customer_ID
WHERE o.Order_ID IS NULL;


-- Q4: Which products have never been ordered?

SELECT p.Product_ID, p.Product_Name, p.Stock_Quantity
FROM Order_Details od
RIGHT JOIN Products p
    ON p.Product_ID = od.Product_ID
WHERE od.Order_Detail_ID IS NULL;



-- Q5: What is each category's parent category?

SELECT child.Category_Name,
       parent.Category_Name AS Parent_Category
FROM Categories child
LEFT JOIN Categories parent
    ON parent.Category_ID = child.Parent_Category_ID
ORDER BY parent.Category_Name, child.Category_Name;



-- Q6: Which delivered orders above 1000 belong to Alexandria customers?

SELECT o.Order_ID, c.Full_Name, o.Total_Amount, d.Driver_Name
FROM Orders o
JOIN Customers c
    ON c.Customer_ID = o.Customer_ID
JOIN Customer_Profiles cp
    ON cp.Customer_ID = c.Customer_ID
JOIN Deliveries dl
    ON dl.Order_ID = o.Order_ID
JOIN Drivers d
    ON d.Driver_ID = dl.Driver_ID
WHERE o.Order_Status = 'Delivered'
  AND o.Total_Amount > 1000
  AND cp.City = 'Alexandria';



-- Q7: How many orders and how much order value per month?

SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS Order_Month,
       COUNT(*) AS Orders_Count,
       SUM(Total_Amount) AS Total_Value
FROM Orders
WHERE Order_Status <> 'Cancelled'
GROUP BY Order_Month
ORDER BY Order_Month;



-- Q8: How many units and how much value per category?

SELECT cat.Category_Name,
       SUM(od.Quantity) AS Units,
       SUM(od.Quantity * od.Unit_Price) AS Sales_Value
FROM Categories cat
JOIN Products p
    ON p.Category_ID = cat.Category_ID
JOIN Order_Details od
    ON od.Product_ID = p.Product_ID
JOIN Orders o
    ON o.Order_ID = od.Order_ID
WHERE o.Order_Status <> 'Cancelled'
GROUP BY cat.Category_ID, cat.Category_Name
ORDER BY Sales_Value DESC;




-- Q9: Which customers placed 3 or more orders?

SELECT c.Customer_ID, c.Full_Name,
       COUNT(o.Order_ID) AS Orders_Count
FROM Customers c
JOIN Orders o
    ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_ID, c.Full_Name
HAVING COUNT(o.Order_ID) >= 3
ORDER BY Orders_Count DESC;



-- Q10: Which products sold more than 3 units?

SELECT p.Product_ID, p.Product_Name,
       SUM(od.Quantity) AS Units_Sold
FROM Products p
JOIN Order_Details od
    ON od.Product_ID = p.Product_ID
JOIN Orders o
    ON o.Order_ID = od.Order_ID
WHERE o.Order_Status <> 'Cancelled'
GROUP BY p.Product_ID, p.Product_Name
HAVING SUM(od.Quantity) > 3
ORDER BY Units_Sold DESC;



-- Q11: What are the highest and lowest product prices per category?

SELECT cat.Category_Name,
       MAX(p.Price) AS Highest_Price,
       MIN(p.Price) AS Lowest_Price,
       COUNT(*) AS Products_Count
FROM Categories cat
JOIN Products p
    ON p.Category_ID = cat.Category_ID
GROUP BY cat.Category_ID, cat.Category_Name
ORDER BY Highest_Price DESC;



-- Q12: What are each customer's largest and smallest orders?

SELECT c.Customer_ID, c.Full_Name,
       MAX(o.Total_Amount) AS Largest_Order,
       MIN(o.Total_Amount) AS Smallest_Order
FROM Customers c
JOIN Orders o
    ON o.Customer_ID = c.Customer_ID
WHERE o.Order_Status <> 'Cancelled'
GROUP BY c.Customer_ID, c.Full_Name
ORDER BY Largest_Order DESC;



-- Q13: How many deliveries has each driver completed, including none?

SELECT d.Driver_ID, d.Driver_Name,
       COUNT(dl.Delivery_ID) AS Completed,
       MAX(dl.Delivery_Date) AS Last_Delivery
FROM Drivers d
LEFT JOIN Deliveries dl
    ON dl.Driver_ID = d.Driver_ID
    AND dl.Delivery_Status = 'Delivered'
GROUP BY d.Driver_ID, d.Driver_Name
ORDER BY Completed DESC;






-- Q14: Which products are priced above the average price of all products?
-- Technique: Non-correlated scalar subquery.
SELECT Product_ID, Product_Name, Price
FROM Products
WHERE Price > (SELECT AVG(Price) FROM Products)
ORDER BY Price DESC;

-- Q15: Which products are priced above the average price in their own category?
-- Technique: Correlated subquery.
SELECT p.Product_ID, p.Product_Name, p.Category_ID, p.Price
FROM Products AS p
WHERE p.Price > (
    SELECT AVG(p2.Price)
    FROM Products AS p2
    WHERE p2.Category_ID = p.Category_ID
)
ORDER BY p.Category_ID, p.Price DESC;

-- Q16: Which orders have a total amount greater than that customer's average order value?
-- Technique: Correlated subquery.
SELECT o.Order_ID, o.Customer_ID, o.Order_Date, o.Total_Amount
FROM Orders AS o
WHERE o.Order_Status <> 'Cancelled'
  AND o.Total_Amount > (
      SELECT AVG(o2.Total_Amount)
      FROM Orders AS o2
      WHERE o2.Customer_ID = o.Customer_ID
        AND o2.Order_Status <> 'Cancelled'
  )
ORDER BY o.Customer_ID, o.Total_Amount DESC;

-- Q17: Which customers have spent more than the average amount spent by customers?
-- Technique: Nested, non-correlated subqueries (multiple levels).
-- The inner query calculates each customer's spend; the outer subquery averages those spends.
SELECT c.Customer_ID, c.Full_Name, customer_spending.Total_Spent
FROM Customers AS c
JOIN (
    SELECT o.Customer_ID, SUM(o.Total_Amount) AS Total_Spent
    FROM Orders AS o
    WHERE o.Order_Status <> 'Cancelled'
    GROUP BY o.Customer_ID
) AS customer_spending
    ON customer_spending.Customer_ID = c.Customer_ID
WHERE customer_spending.Total_Spent > (
    SELECT AVG(spending_by_customer.Total_Spent)
    FROM (
        SELECT o2.Customer_ID, SUM(o2.Total_Amount) AS Total_Spent
        FROM Orders AS o2
        WHERE o2.Order_Status <> 'Cancelled'
        GROUP BY o2.Customer_ID
    ) AS spending_by_customer
)
ORDER BY customer_spending.Total_Spent DESC;

-- Q18: Which products have at least one successfully paid order?
-- Technique: EXISTS subquery across related tables.
SELECT p.Product_ID, p.Product_Name, p.Price
FROM Products AS p
WHERE EXISTS (
    SELECT 1
    FROM Order_Details AS od
    JOIN Orders AS o ON o.Order_ID = od.Order_ID
    JOIN Payments AS pay ON pay.Order_ID = o.Order_ID
    WHERE od.Product_ID = p.Product_ID
      AND o.Order_Status <> 'Cancelled'
      AND pay.Payment_Status = 'Paid'
)
ORDER BY p.Product_Name;

-- Q19: Which customers have no successful (Paid) payments?
-- Technique: NOT EXISTS correlated subquery.
SELECT c.Customer_ID, c.Full_Name, c.Email
FROM Customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders AS o
    JOIN Payments AS pay ON pay.Order_ID = o.Order_ID
    WHERE o.Customer_ID = c.Customer_ID
      AND pay.Payment_Status = 'Paid'
)
ORDER BY c.Customer_ID;

-- Q20: What is the highest-priced product (or tied products) in each category?
-- Technique: Correlated subquery using MAX.
SELECT cat.Category_Name, p.Product_ID, p.Product_Name, p.Price
FROM Products AS p
JOIN Categories AS cat ON cat.Category_ID = p.Category_ID
WHERE p.Price = (
    SELECT MAX(p2.Price)
    FROM Products AS p2
    WHERE p2.Category_ID = p.Category_ID
)
ORDER BY cat.Category_Name, p.Product_Name;

-- Q21: What is the lowest-priced product (or tied products) in each category?
-- Technique: Correlated subquery using MIN.
SELECT cat.Category_Name, p.Product_ID, p.Product_Name, p.Price
FROM Products AS p
JOIN Categories AS cat ON cat.Category_ID = p.Category_ID
WHERE p.Price = (
    SELECT MIN(p2.Price)
    FROM Products AS p2
    WHERE p2.Category_ID = p.Category_ID
)
ORDER BY cat.Category_Name, p.Product_Name;

-- Q22: How are customers classified by their total spending?
-- Gold: 5,000 or more; Silver: 2,000 to less than 5,000; Bronze: below 2,000.
-- Technique: Aggregate query with CASE classification.
SELECT c.Customer_ID,
       c.Full_Name,
       COALESCE(SUM(CASE WHEN o.Order_Status <> 'Cancelled'
                         THEN o.Total_Amount ELSE 0 END), 0) AS Total_Spent,
       CASE
           WHEN COALESCE(SUM(CASE WHEN o.Order_Status <> 'Cancelled'
                                  THEN o.Total_Amount ELSE 0 END), 0) >= 5000
               THEN 'Gold'
           WHEN COALESCE(SUM(CASE WHEN o.Order_Status <> 'Cancelled'
                                  THEN o.Total_Amount ELSE 0 END), 0) >= 2000
               THEN 'Silver'
           ELSE 'Bronze'
       END AS Customer_Tier
FROM Customers AS c
LEFT JOIN Orders AS o ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_ID, c.Full_Name
ORDER BY Total_Spent DESC, c.Customer_ID;

-- Q23: What is the sales ranking of products within each category?
-- Technique: Window function ROW_NUMBER with PARTITION BY.
WITH product_sales AS (
    SELECT p.Product_ID,
           p.Product_Name,
           cat.Category_Name,
           COALESCE(SUM(CASE WHEN o.Order_Status <> 'Cancelled'
                             THEN od.Quantity ELSE 0 END), 0) AS Units_Sold
    FROM Products AS p
    JOIN Categories AS cat ON cat.Category_ID = p.Category_ID
    LEFT JOIN Order_Details AS od ON od.Product_ID = p.Product_ID
    LEFT JOIN Orders AS o ON o.Order_ID = od.Order_ID
    GROUP BY p.Product_ID, p.Product_Name, cat.Category_Name
)
SELECT Product_ID, Product_Name, Category_Name, Units_Sold,
       ROW_NUMBER() OVER (
           PARTITION BY Category_Name
           ORDER BY Units_Sold DESC, Product_ID
       ) AS Sales_Rank_In_Category
FROM product_sales
ORDER BY Category_Name, Sales_Rank_In_Category;

-- Q24: Which customers rank highest by total spending?
-- Technique: DENSE_RANK window function.
WITH customer_totals AS (
    SELECT c.Customer_ID,
           c.Full_Name,
           COALESCE(SUM(CASE WHEN o.Order_Status <> 'Cancelled'
                             THEN o.Total_Amount ELSE 0 END), 0) AS Total_Spent
    FROM Customers AS c
    LEFT JOIN Orders AS o ON o.Customer_ID = c.Customer_ID
    GROUP BY c.Customer_ID, c.Full_Name
)
SELECT Customer_ID, Full_Name, Total_Spent,
       DENSE_RANK() OVER (ORDER BY Total_Spent DESC) AS Spending_Rank
FROM customer_totals
ORDER BY Spending_Rank, Customer_ID;

-- Q25: What is the month-by-month cumulative sales revenue?
-- Technique: SUM window function with an ordered frame.
WITH monthly_sales AS (
    SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS Sales_Month,
           SUM(Total_Amount) AS Monthly_Revenue
    FROM Orders
    WHERE Order_Status <> 'Cancelled'
    GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
)
SELECT Sales_Month,
       Monthly_Revenue,
       SUM(Monthly_Revenue) OVER (
           ORDER BY Sales_Month
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS Cumulative_Revenue
FROM monthly_sales
ORDER BY Sales_Month;

-- ============================================================================
-- END OF TASK 7 (Q14-Q25)
-- ============================================================================




