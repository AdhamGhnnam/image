USE online_store_db;

-- operation 1

-- قبل التنفيذ
SELECT Product_ID, Product_Name, Price, Stock_Quantity FROM Products WHERE Product_ID = 1;
SELECT Order_ID, Customer_ID, Order_Status, Total_Amount FROM Orders ORDER BY Order_ID DESC LIMIT 5;

START TRANSACTION;

INSERT INTO Orders (Order_ID,Customer_ID, Order_Date, Order_Status, Total_Amount)
VALUES (41,1, NOW(), 'Confirmed', 0.00);

SET @qty = 2;

SELECT Price INTO @unit_price
FROM Products
WHERE Product_ID = 1;

INSERT INTO Order_Details (Order_Detail_ID,Order_ID, Product_ID, Quantity, Unit_Price)
VALUES (50,41, 1, @qty, @unit_price);

UPDATE Products
SET Stock_Quantity = Stock_Quantity - @qty
WHERE Product_ID = 1
  AND Stock_Quantity >= @qty;

UPDATE Orders
SET Total_Amount = @qty * @unit_price
WHERE Order_ID = 41;

COMMIT;

-- بعد التنفيذ
SELECT * FROM Orders WHERE Order_ID = 41;
SELECT * FROM Order_Details WHERE Order_ID = 41;
SELECT Product_ID, Product_Name, Stock_Quantity FROM Products WHERE Product_ID = 1;




-- operation 2

SELECT Product_ID, Product_Name, Stock_Quantity
FROM Products
WHERE Product_ID = 3;

SELECT Order_ID, Customer_ID, Order_Status, Total_Amount
FROM Orders
ORDER BY Order_ID DESC
LIMIT 5;

-- 2) EXECUTION: Start transaction, check stock, and ROLLBACK on shortage
START TRANSACTION;

SET @failed_order_id = 42;
SET @req_qty = 100;

INSERT INTO Orders (Order_ID,Customer_ID, Order_Date, Order_Status, Total_Amount)
VALUES (@failed_order_id,2, NOW(), 'Pending', 0.00);


SELECT Stock_Quantity, Price
INTO @current_stock, @unit_price
FROM Products
WHERE Product_ID = 3;

-- Inspect @current_stock vs @req_qty (here 23 < 50 -> shortage!)
SELECT @current_stock AS Available_Stock,
       @req_qty AS Requested_Quantity,
       CASE
           WHEN @current_stock < @req_qty THEN 'INSUFFICIENT STOCK -> ROLLBACK'
           ELSE 'STOCK AVAILABLE'
       END AS Stock_Check_Status;

-- Cancel all changes made in this transaction
ROLLBACK;

-- 3) AFTER: Confirm stock is unchanged and failed order was rolled back
SELECT Product_ID, Product_Name, Stock_Quantity
FROM Products
WHERE Product_ID = 3;

SELECT Order_ID, Customer_ID, Order_Status, Total_Amount
FROM Orders
ORDER BY Order_ID DESC
LIMIT 5;





-- operation 3

SELECT Product_ID, Product_Name, Price, Stock_Quantity
FROM Products
WHERE Product_ID IN (3, 14);

START TRANSACTION;

SET @order_id = 42;

INSERT INTO Orders ( Order_ID,Customer_ID, Order_Date, Order_Status, Total_Amount)
VALUES (@order_id,3, NOW(), 'Confirmed', 0.00);


SET @qty1 = 3;
SELECT Price INTO @price1
FROM Products
WHERE Product_ID = 3;

INSERT INTO Order_Details (Order_Detail_ID,Order_ID, Product_ID, Quantity, Unit_Price)
VALUES (51,@order_id, 3, @qty1, @price1);

UPDATE Products
SET Stock_Quantity = Stock_Quantity - @qty1
WHERE Product_ID = 3
  AND Stock_Quantity >= @qty1;

SAVEPOINT sp_after_item1;

SET @qty2 = 50;
SELECT Stock_Quantity INTO @stock2
FROM Products
WHERE Product_ID = 14;

SELECT @stock2 AS Available_Stock,
       @qty2 AS Requested_Qty,
       (@qty2 > @stock2) AS Is_Insufficient_Stock;

ROLLBACK TO sp_after_item1;

UPDATE Orders
SET Total_Amount = @qty1 * @price1
WHERE Order_ID = @order_id;

COMMIT;

SELECT * FROM Orders WHERE Order_ID = @order_id;
SELECT * FROM Order_Details WHERE Order_ID = @order_id;
SELECT Product_ID, Product_Name, Stock_Quantity
FROM Products
WHERE Product_ID IN (3, 14);





-- operation 4

SELECT p.Product_ID,
       p.Product_Name,
       p.Price AS Old_Price,
       r.Rating AS Rate,
       r.Comment
FROM Products p
LEFT JOIN Reviews r ON p.Product_ID = r.Product_ID
ORDER BY p.Product_ID;

START TRANSACTION;

UPDATE Products
SET Price = ROUND(Price * 1.10, 2)
WHERE Product_ID IN (
    SELECT Product_ID
    FROM (
        SELECT Product_ID
        FROM Reviews
        GROUP BY Product_ID
        HAVING AVG(Rating) >= 4.5
    ) AS top_rated_products
);

SELECT p.Product_ID,
       p.Product_Name,
       p.Price AS New_Price,
       r.Rating AS Rate,
       r.Comment
FROM Products p
LEFT JOIN Reviews r ON p.Product_ID = r.Product_ID
ORDER BY p.Product_ID;

ROLLBACK;




-- operation 5

-- on delete cascade

SELECT * FROM Orders WHERE Order_ID = 4;
SELECT * FROM Order_Details WHERE Order_ID = 4;
SELECT * FROM Payments WHERE Order_ID = 4;
SELECT * FROM Deliveries WHERE Order_ID = 4;

START TRANSACTION;

DELETE FROM Orders
WHERE Order_ID = 4;

SELECT * FROM Orders WHERE Order_ID = 4;
SELECT * FROM Order_Details WHERE Order_ID = 4;
SELECT * FROM Payments WHERE Order_ID = 4;
SELECT * FROM Deliveries WHERE Order_ID = 4;

ROLLBACK;

-- on delet set null

SELECT Driver_ID, Driver_Name, Availability_Status
FROM Drivers
WHERE Driver_ID = 1;

SELECT Delivery_ID, Order_ID, Driver_ID, Delivery_Status
FROM Deliveries
WHERE Driver_ID = 1;

SET @d1 = (SELECT Delivery_ID FROM Deliveries WHERE Driver_ID =1 ORDER BY Delivery_ID LIMIT 1 OFFSET 0 );
SET @d2 = (SELECT Delivery_ID FROM Deliveries WHERE Driver_ID =1 ORDER BY Delivery_ID LIMIT 1 OFFSET 1 );

START TRANSACTION;

DELETE FROM Drivers
WHERE Driver_ID = 1;

SELECT Driver_ID, Driver_Name, Availability_Status
FROM Drivers
WHERE Driver_ID = 1;

SELECT Delivery_ID, Order_ID, Driver_ID, Delivery_Status
FROM Deliveries
WHERE Delivery_ID IN (@d1, @d2);


ROLLBACK;





-- operation 6

-- update on cascade

SELECT Order_ID, Customer_ID, Order_Status, Total_Amount
FROM Orders
WHERE Order_ID = 1;

SELECT * FROM Order_Details WHERE Order_ID = 1;
SELECT * FROM Payments WHERE Order_ID = 1;
SELECT * FROM Deliveries WHERE Order_ID = 1;

START TRANSACTION;

UPDATE Orders
SET Order_ID = 1001
WHERE Order_ID = 1;

SELECT Order_ID, Customer_ID, Order_Status, Total_Amount
FROM Orders
WHERE Order_ID = 1001;

SELECT * FROM Order_Details WHERE Order_ID = 1001;
SELECT * FROM Payments WHERE Order_ID = 1001;
SELECT * FROM Deliveries WHERE Order_ID = 1001;

ROLLBACK;



