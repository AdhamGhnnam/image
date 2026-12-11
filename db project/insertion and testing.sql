-- ============================================================================
-- TASK 4: DATA INSERTION AND INTEGRITY TESTING
-- Project: Online Store Management System
-- Database: online_store_db
-- Run after Task 2 (table creation) and Task 3 (relationships / foreign keys).
-- Run once on the empty database created by Tasks 2 and 3.
-- This script inserts realistic sample data and tests data integrity.
-- It does not create, drop, or alter the project tables.
-- ============================================================================

USE online_store_db;

-- PART 1: INSERT PARENT / INDEPENDENT TABLES
-- ============================================================================

-- 1. Customers (15 rows)
INSERT INTO Customers
(Customer_ID, Full_Name, Email, Password, Phone, Created_At)
VALUES
(1, 'Ahmed Hassan', 'ahmed.hassan@example.com', 'hash_ahmed_001', '01010000001', '2026-01-05 10:15:00'),
(2, 'Mariam Ali', 'mariam.ali@example.com', 'hash_mariam_002', '01010000002', '2026-01-18 12:30:00'),
(3, 'Omar Samir', 'omar.samir@example.com', 'hash_omar_003', '01010000003', '2026-02-03 09:00:00'),
(4, 'Nour Khaled', 'nour.khaled@example.com', 'hash_nour_004', NULL, '2026-02-20 16:45:00'),
(5, 'Youssef Adel', 'youssef.adel@example.com', 'hash_youssef_005', '01010000005', '2026-03-11 11:20:00'),
(6, 'Salma Mostafa', 'salma.mostafa@example.com', 'hash_salma_006', '01010000006', '2026-04-02 14:10:00'),
(7, 'Karim Tarek', 'karim.tarek@example.com', 'hash_karim_007', '01010000007', '2026-05-14 08:40:00'),
(8, 'Hana Mahmoud', 'hana.mahmoud@example.com', 'hash_hana_008', NULL, '2026-06-09 17:25:00'),
(9, 'Mostafa Nabil', 'mostafa.nabil@example.com', 'hash_mostafa_009', '01010000009', '2026-08-21 13:05:00'),
(10, 'Laila Ashraf', 'laila.ashraf@example.com', 'hash_laila_010', '01010000010', '2026-10-02 19:30:00'),
(11, 'Amira Wael', 'amira.wael@example.com', 'sample_password_011', '01010000011', '2026-10-15 09:10:00'),
(12, 'Ziad Hossam', 'ziad.hossam@example.com', 'sample_password_012', '01010000012', '2026-10-18 11:20:00'),
(13, 'Farida Ahmed', 'farida.ahmed@example.com', 'sample_password_013', NULL, '2026-10-22 14:30:00'),
(14, 'Adam Sherif', 'adam.sherif@example.com', 'sample_password_014', '01010000014', '2026-10-25 16:40:00'),
(15, 'Malak Tamer', 'malak.tamer@example.com', 'sample_password_015', '01010000015', '2026-10-29 18:50:00');

-- 2. Sellers (15 rows)
INSERT INTO Sellers
(Seller_ID, Seller_Name, Email, Phone, Created_At)
VALUES
(1, 'Tech House', 'sales@techhouse.example.com', '01120000001', '2025-12-01 09:00:00'),
(2, 'Home Style', 'contact@homestyle.example.com', '01120000002', '2025-12-05 10:00:00'),
(3, 'Fashion Point', 'info@fashionpoint.example.com', '01120000003', '2025-12-10 11:00:00'),
(4, 'Book Corner', 'hello@bookcorner.example.com', '01120000004', '2025-12-15 12:00:00'),
(5, 'Smart Accessories', 'team@smartaccessories.example.com', '01120000005', '2025-12-20 13:00:00'),
(6, 'Sports Market', 'support@sportsmarket.example.com', '01120000006', '2026-01-02 14:00:00'),
(7, 'Beauty World', 'care@beautyworld.example.com', '01120000007', '2026-01-07 15:00:00'),
(8, 'Kitchen Plus', 'orders@kitchenplus.example.com', '01120000008', '2026-01-12 16:00:00'),
(9, 'Gadget Zone', 'gadget@gadgetzone.example.com', '01120000009', '2026-01-17 17:00:00'),
(10, 'Daily Needs', 'daily@dailyneeds.example.com', '01120000010', '2026-01-22 18:00:00'),
(11, 'Mobile Square', 'sales@mobilesquare.example.com', '01120000011', '2026-02-01 09:00:00'),
(12, 'Urban Living', 'contact@urbanliving.example.com', '01120000012', '2026-02-05 10:00:00'),
(13, 'Read More Store', 'info@readmore.example.com', '01120000013', '2026-02-09 11:00:00'),
(14, 'Active Sports', 'hello@activesports.example.com', '01120000014', '2026-02-13 12:00:00'),
(15, 'Beauty Basket', 'team@beautybasket.example.com', '01120000015', '2026-02-17 13:00:00');

-- 3. Drivers (15 rows; includes unavailable drivers)
INSERT INTO Drivers
(Driver_ID, Driver_Name, Phone, Email, Availability_Status)
VALUES
(1, 'Hassan Fathy', '01230000001', 'hassan.driver@example.com', 'Available'),
(2, 'Mahmoud Saeed', '01230000002', 'mahmoud.driver@example.com', 'Available'),
(3, 'Ali Ibrahim', '01230000003', 'ali.driver@example.com', 'Unavailable'),
(4, 'Tamer Adel', '01230000004', 'tamer.driver@example.com', 'Available'),
(5, 'Mostafa Reda', '01230000005', 'mostafa.driver@example.com', 'On Leave'),
(6, 'Amr Galal', '01230000006', 'amr.driver@example.com', 'Available'),
(7, 'Sherif Nasser', '01230000007', 'sherif.driver@example.com', 'Unavailable'),
(8, 'Bassem Hany', '01230000008', 'bassem.driver@example.com', 'Available'),
(9, 'Ehab Sameh', '01230000009', 'ehab.driver@example.com', 'Available'),
(10, 'Fady Magdy', '01230000010', 'fady.driver@example.com', 'On Leave'),
(11, 'Wael Mostafa', '01230000011', 'wael.driver@example.com', 'Available'),
(12, 'Ramy Adel', '01230000012', 'ramy.driver@example.com', 'Unavailable'),
(13, 'Nader Fawzy', '01230000013', 'nader.driver@example.com', 'Available'),
(14, 'Hany Emad', '01230000014', 'hany.driver@example.com', 'On Leave'),
(15, 'Mina Sameh', '01230000015', 'mina.driver@example.com', 'Available');

-- 4. Admins (15 rows)
INSERT INTO Admins
(Admin_ID, Admin_Name, Email, Password)
VALUES
(1, 'Admin One', 'admin1@onlinestore.example.com', 'hash_admin_001'),
(2, 'Admin Two', 'admin2@onlinestore.example.com', 'hash_admin_002'),
(3, 'Admin Three', 'admin3@onlinestore.example.com', 'hash_admin_003'),
(4, 'Admin Four', 'admin4@onlinestore.example.com', 'hash_admin_004'),
(5, 'Admin Five', 'admin5@onlinestore.example.com', 'hash_admin_005'),
(6, 'Admin Six', 'admin6@onlinestore.example.com', 'hash_admin_006'),
(7, 'Admin Seven', 'admin7@onlinestore.example.com', 'hash_admin_007'),
(8, 'Admin Eight', 'admin8@onlinestore.example.com', 'hash_admin_008'),
(9, 'Admin Nine', 'admin9@onlinestore.example.com', 'hash_admin_009'),
(10, 'Admin Ten', 'admin10@onlinestore.example.com', 'hash_admin_010'),
(11, 'Admin Eleven', 'admin11@onlinestore.example.com', 'sample_password_011'),
(12, 'Admin Twelve', 'admin12@onlinestore.example.com', 'sample_password_012'),
(13, 'Admin Thirteen', 'admin13@onlinestore.example.com', 'sample_password_013'),
(14, 'Admin Fourteen', 'admin14@onlinestore.example.com', 'sample_password_014'),
(15, 'Admin Fifteen', 'admin15@onlinestore.example.com', 'sample_password_015');
-- ============================================================================
-- PART 2: INSERT TABLES WITH SELF-REFERENCING / CUSTOMER RELATIONSHIPS
-- ============================================================================

-- 5. Categories (15 rows)
-- Insert all categories first with NULL parent, then set child categories below.
INSERT INTO Categories
(Category_ID, Category_Name, Parent_Category_ID)
VALUES
(1, 'Electronics', NULL),
(2, 'Mobile Phones', NULL),
(3, 'Computers', NULL),
(4, 'Home and Kitchen', NULL),
(5, 'Furniture', NULL),
(6, 'Fashion', NULL),
(7, 'Books', NULL),
(8, 'Sports', NULL),
(9, 'Beauty', NULL),
(10, 'Accessories', NULL),
(11, 'Tablets', 1),
(12, 'Small Appliances', 4),
(13, 'Children Books', 7),
(14, 'Running Equipment', 8),
(15, 'Skin Care', 9);

UPDATE Categories SET Parent_Category_ID = 1 WHERE Category_ID IN (2, 3, 10);
UPDATE Categories SET Parent_Category_ID = 4 WHERE Category_ID = 5;
UPDATE Categories SET Parent_Category_ID = 6 WHERE Category_ID = 9;

-- 6. Customer_Profiles (15 rows; one profile per customer)
INSERT INTO Customer_Profiles
(Profile_ID, Customer_ID, Address, City, Date_Of_Birth)
VALUES
(1, 1, '12 El Horreya Road', 'Alexandria', '2003-04-12'),
(2, 2, '8 Mostafa Kamel Street', 'Alexandria', '2002-09-21'),
(3, 3, '15 Fawzy Moaz Street', 'Alexandria', '2001-01-30'),
(4, 4, '22 El Geish Road', 'Alexandria', '2004-06-17'),
(5, 5, '5 San Stefano Street', 'Alexandria', '2003-11-08'),
(6, 6, '19 Sidi Gaber Street', 'Alexandria', '2002-03-25'),
(7, 7, '7 Miami Street', 'Alexandria', '2001-12-02'),
(8, 8, NULL, 'Alexandria', '2004-02-14'),
(9, 9, '31 Louran Street', 'Alexandria', '2000-08-19'),
(10, 10, '4 Smouha Street', 'Alexandria', '2003-07-05'),
(11, 11, '10 El Iqbal Street', 'Alexandria', '2003-02-11'),
(12, 12, '25 Mostafa Kamel Street', 'Alexandria', '2002-05-19'),
(13, 13, '6 Victor Emanuel Street', 'Alexandria', '2004-08-23'),
(14, 14, '18 Abu Qir Road', 'Alexandria', '2001-10-07'),
(15, 15, '3 El Nasr Street', 'Alexandria', '2003-12-15');

-- ============================================================================
-- PART 3: INSERT TRANSACTIONAL TABLES
-- ============================================================================

-- 7. Products (15 rows)
-- Each product references an existing seller and category.
INSERT INTO Products
(Product_ID, Seller_ID, Category_ID, Product_Name, Description, Price, Stock_Quantity)
VALUES
(1, 1, 2, 'Android Smartphone', 'Mid-range smartphone, 128GB storage', 8500.00, 25),
(2, 2, 4, 'Electric Kettle', '1.7 litre stainless steel kettle', 650.00, 40),
(3, 3, 6, 'Classic T-Shirt', 'Cotton everyday T-shirt', 300.00, 60),
(4, 4, 7, 'SQL for Beginners', 'Introductory database book', 450.00, 18),
(5, 5, 10, 'Wireless Earbuds', 'Bluetooth wireless earbuds', 1200.00, 30),
(6, 6, 8, 'Football', 'Standard size football', 550.00, 22),
(7, 7, 9, 'Face Moisturizer', NULL, 280.00, 35),
(8, 8, 5, 'Desk Lamp', 'LED adjustable desk lamp', 750.00, 12),
(9, 9, 1, 'Wireless Mouse', 'Optical wireless mouse', 400.00, 0),
(10, 10, 3, 'Laptop Stand', 'Adjustable aluminium laptop stand', 900.00, 16),
(11, 11, 11, 'Android Tablet', 'Tablet with 10-inch display', 6200.00, 14),
(12, 12, 12, 'Coffee Maker', 'Compact home coffee maker', 1850.00, 9),
(13, 13, 13, 'Children Story Book', 'Illustrated story book for children', 220.00, 32),
(14, 14, 14, 'Running Shoes', 'Lightweight running shoes', 1450.00, 7),
(15, 15, 15, 'Skin Care Set', 'Daily skin care product set', 780.00, 0);

-- 8. Orders (15 rows; dates span multiple months and statuses vary)
INSERT INTO Orders
(Order_ID, Customer_ID, Order_Date, Order_Status, Total_Amount)
VALUES
(1, 1, '2026-01-10 10:30:00', 'Delivered', 8500.00),
(2, 2, '2026-02-14 12:15:00', 'Delivered', 650.00),
(3, 3, '2026-03-05 15:20:00', 'Shipped', 300.00),
(4, 4, '2026-04-18 09:45:00', 'Pending', 450.00),
(5, 5, '2026-05-22 18:10:00', 'Delivered', 1200.00),
(6, 6, '2026-06-11 13:00:00', 'Cancelled', 550.00),
(7, 7, '2026-07-09 16:35:00', 'Delivered', 280.00),
(8, 8, '2026-08-27 11:50:00', 'Processing', 750.00),
(9, 9, '2026-09-13 14:25:00', 'Pending', 400.00),
(10, 10, '2026-10-06 19:05:00', 'Delivered', 900.00),
(11, 11, '2026-10-15 10:00:00', 'Delivered', 6200.00),
(12, 12, '2026-10-18 12:00:00', 'Processing', 1850.00),
(13, 13, '2026-10-22 15:00:00', 'Pending', 440.00),
(14, 14, '2026-10-25 17:00:00', 'Shipped', 1450.00),
(15, 15, '2026-10-29 19:00:00', 'Cancelled', 780.00);

-- 9. Order_Details (15 rows; one line item for each sample order)
INSERT INTO Order_Details
(Order_Detail_ID, Order_ID, Product_ID, Quantity, Unit_Price)
VALUES
(1, 1, 1, 1, 8500.00),
(2, 2, 2, 1, 650.00),
(3, 3, 3, 1, 300.00),
(4, 4, 4, 1, 450.00),
(5, 5, 5, 1, 1200.00),
(6, 6, 6, 1, 550.00),
(7, 7, 7, 1, 280.00),
(8, 8, 8, 1, 750.00),
(9, 9, 9, 1, 400.00),
(10, 10, 10, 1, 900.00),
(11, 11, 11, 1, 6200.00),
(12, 12, 12, 1, 1850.00),
(13, 13, 13, 2, 220.00),
(14, 14, 14, 1, 1450.00),
(15, 15, 15, 1, 780.00);

-- 10. Payments (15 rows; includes failed / pending / refunded examples)
INSERT INTO Payments
(Payment_ID, Order_ID, Payment_Date, Amount, Payment_Method, Payment_Status)
VALUES
(1, 1, '2026-01-10 10:35:00', 8500.00, 'Card', 'Paid'),
(2, 2, '2026-02-14 12:20:00', 650.00, 'Cash', 'Paid'),
(3, 3, '2026-03-05 15:25:00', 300.00, 'Wallet', 'Paid'),
(4, 4, '2026-04-18 09:50:00', 450.00, 'Card', 'Pending'),
(5, 5, '2026-05-22 18:15:00', 1200.00, 'Card', 'Paid'),
(6, 6, '2026-06-11 13:05:00', 550.00, 'Wallet', 'Refunded'),
(7, 7, '2026-07-09 16:40:00', 280.00, 'Cash', 'Paid'),
(8, 8, '2026-08-27 11:55:00', 750.00, 'Card', 'Failed'),
(9, 9, '2026-09-13 14:30:00', 400.00, 'Wallet', 'Pending'),
(10, 10, '2026-10-06 19:10:00', 900.00, 'Cash', 'Paid'),
(11, 11, '2026-10-15 10:05:00', 6200.00, 'Card', 'Paid'),
(12, 12, '2026-10-18 12:05:00', 1850.00, 'Wallet', 'Pending'),
(13, 13, '2026-10-22 15:05:00', 440.00, 'Cash', 'Pending'),
(14, 14, '2026-10-25 17:05:00', 1450.00, 'Card', 'Paid'),
(15, 15, '2026-10-29 19:05:00', 780.00, 'Wallet', 'Refunded');

-- 11. Deliveries (15 rows; some Driver_ID values are NULL)
INSERT INTO Deliveries
(Delivery_ID, Order_ID, Driver_ID, Delivery_Date, Delivery_Status)
VALUES
(1, 1, 1, '2026-01-11 09:00:00', 'Delivered'),
(2, 2, 2, '2026-02-15 10:00:00', 'Delivered'),
(3, 3, 4, '2026-03-06 12:00:00', 'In Transit'),
(4, 4, NULL, NULL, 'Scheduled'),
(5, 5, 6, '2026-05-23 09:30:00', 'Delivered'),
(6, 6, NULL, NULL, 'Cancelled'),
(7, 7, 8, '2026-07-10 11:00:00', 'Delivered'),
(8, 8, 9, '2026-08-28 14:00:00', 'In Transit'),
(9, 9, NULL, NULL, 'Scheduled'),
(10, 10, 1, '2026-10-07 10:30:00', 'Delivered'),
(11, 11, 11, '2026-10-16 09:00:00', 'Delivered'),
(12, 12, 12, NULL, 'Scheduled'),
(13, 13, NULL, NULL, 'Scheduled'),
(14, 14, 13, '2026-10-26 11:00:00', 'In Transit'),
(15, 15, NULL, NULL, 'Cancelled');

-- 12. Reviews (15 rows; one unique customer/product pair per row)
INSERT INTO Reviews
(Review_ID, Customer_ID, Product_ID, Rating, Comment, Review_Date)
VALUES
(1, 1, 1, 5, 'Excellent product and fast service.', '2026-01-15 12:00:00'),
(2, 2, 2, 4, 'Works well and is easy to use.', '2026-02-20 13:10:00'),
(3, 3, 3, 4, 'Good quality for the price.', '2026-03-12 17:30:00'),
(4, 4, 4, 5, 'Very useful book for beginners.', '2026-04-25 10:20:00'),
(5, 5, 5, 3, 'Sound quality is acceptable.', '2026-05-29 15:40:00'),
(6, 6, 6, 4, 'Good for casual play.', '2026-06-18 11:15:00'),
(7, 7, 7, 5, 'A very nice product.', '2026-07-16 16:50:00'),
(8, 8, 8, 4, NULL, '2026-09-02 09:25:00'),
(9, 9, 9, 3, 'The product is fine.', '2026-09-20 14:35:00'),
(10, 10, 10, 5, 'Sturdy and practical.', '2026-10-12 18:05:00'),
(11, 11, 11, 5, 'Clear display and good performance.', '2026-10-20 12:00:00'),
(12, 12, 12, 4, 'Useful appliance for everyday use.', '2026-10-23 13:00:00'),
(13, 13, 13, 5, 'A nice book with attractive illustrations.', '2026-10-27 14:00:00'),
(14, 14, 14, 4, 'Comfortable shoes for running.', '2026-10-30 15:00:00'),
(15, 15, 15, 3, NULL, '2026-11-02 16:00:00');

-- ============================================================
-- Extra data for Task 4 (adds on top of existing data)
-- Adds: 2 customers with no orders, 3 never-sold products,
-- 25 new orders (IDs 16-40) spread over Jan-Dec 2026,
-- matching Order_Details, Payments and Deliveries.
-- ============================================================

-- 1) Two new customers who never ordered (Phone left NULL)
INSERT INTO Customers (Customer_ID, Full_Name, Email, Password, Phone, Created_At) VALUES
(16, 'Rana Fathy',  'rana.fathy@example.com',  'hashed_pw_16', NULL, '2026-03-01 10:00:00'),
(17, 'Tamer Ezzat', 'tamer.ezzat@example.com', 'hashed_pw_17', NULL, '2026-06-15 14:30:00');

-- 2) Two new customers_Profile whose customers never ordered 
INSERT INTO customer_profiles (Profile_ID,Customer_ID, Address,City,Date_Of_Birth) VALUES
(16, 16,  NULL,  'Alexandria', '2001-12-12'),
(17, 17, 'Alagami al bitash', 'Alexandria', '2009-10-20');



-- 2) Three products that are never sold
INSERT INTO Products (Product_ID, Seller_ID, Category_ID, Product_Name, Description, Price, Stock_Quantity) VALUES
(16, 1, 1, 'Bluetooth Speaker', 'Portable speaker',  950.00, 20),
(17, 2, 2, 'Yoga Mat',          NULL,                350.00, 40),
(18, 3, 3, 'Notebook Set',      NULL,                120.00, 100);

-- 3) 25 new orders (totals are calculated later from Order_Details)
INSERT INTO Orders (Order_ID, Customer_ID, Order_Date, Order_Status, Total_Amount) VALUES
(16, 1,  '2026-01-25 11:00:00', 'Delivered',  0),
(17, 2,  '2026-02-03 13:30:00', 'Delivered',  0),
(18, 3,  '2026-02-20 16:45:00', 'Delivered',  0),
(19, 1,  '2026-03-12 09:15:00', 'Delivered',  0),
(20, 4,  '2026-03-28 18:20:00', 'Cancelled',  0),
(21, 5,  '2026-04-07 12:10:00', 'Delivered',  0),
(22, 2,  '2026-04-25 15:40:00', 'Delivered',  0),
(23, 6,  '2026-05-09 10:25:00', 'Delivered',  0),
(24, 3,  '2026-05-30 17:00:00', 'Shipped',    0),
(25, 7,  '2026-06-17 14:05:00', 'Delivered',  0),
(26, 8,  '2026-06-29 19:30:00', 'Delivered',  0),
(27, 1,  '2026-07-15 11:50:00', 'Delivered',  0),
(28, 9,  '2026-07-30 20:10:00', 'Pending',    0),
(29, 4,  '2026-08-08 13:00:00', 'Delivered',  0),
(30, 10, '2026-08-21 09:40:00', 'Delivered',  0),
(31, 5,  '2026-09-02 16:20:00', 'Delivered',  0),
(32, 2,  '2026-09-19 12:35:00', 'Cancelled',  0),
(33, 6,  '2026-10-03 15:55:00', 'Delivered',  0),
(34, 7,  '2026-10-20 10:45:00', 'Shipped',    0),
(35, 1,  '2026-11-04 18:00:00', 'Delivered',  0),
(36, 3,  '2026-11-11 14:15:00', 'Processing', 0),
(37, 8,  '2026-11-18 11:25:00', 'Delivered',  0),
(38, 4,  '2026-11-26 19:50:00', 'Pending',    0),
(39, 9,  '2026-12-02 10:05:00', 'Processing', 0),
(40, 2,  '2026-12-06 13:20:00', 'Delivered',  0);

-- 4) Order details (Unit_Price = current product price)
INSERT INTO Order_Details (Order_ID, Product_ID, Quantity, Unit_Price) VALUES
(16, 3, 2, 300.00), (16, 7, 1, 280.00),
(17, 5, 1, 1200.00),
(18, 2, 1, 650.00), (18, 13, 3, 220.00),
(19, 10, 1, 900.00),
(20, 6, 1, 550.00),
(21, 8, 1, 750.00), (21, 4, 2, 450.00),
(22, 14, 1, 1450.00),
(23, 1, 1, 8500.00),
(24, 12, 1, 1850.00),
(25, 3, 4, 300.00), (25, 13, 2, 220.00),
(26, 5, 2, 1200.00),
(27, 11, 1, 6200.00),
(28, 7, 3, 280.00),
(29, 2, 2, 650.00), (29, 10, 1, 900.00),
(30, 4, 1, 450.00),
(31, 14, 2, 1450.00),
(32, 8, 1, 750.00),
(33, 3, 2, 300.00), (33, 6, 2, 550.00),
(34, 5, 1, 1200.00), (34, 13, 1, 220.00),
(35, 12, 1, 1850.00), (35, 7, 2, 280.00),
(36, 1, 1, 8500.00),
(37, 10, 2, 900.00),
(38, 2, 1, 650.00), (38, 3, 1, 300.00),
(39, 4, 3, 450.00),
(40, 11, 1, 6200.00);

-- 5) Update each new order's total from its details (update based on another table)
UPDATE Orders o
SET o.Total_Amount = (
    SELECT SUM(od.Quantity * od.Unit_Price)
    FROM Order_Details od
    WHERE od.Order_ID = o.Order_ID
)
WHERE o.Order_ID BETWEEN 16 AND 40;

-- 6) Payments: only Delivered and Shipped orders are paid (one NULL payment method)
INSERT INTO Payments (Order_ID, Payment_Date, Amount, Payment_Method, Payment_Status)
SELECT Order_ID,
       DATE_ADD(Order_Date, INTERVAL 1 HOUR),
       Total_Amount,
       CASE
           WHEN Order_ID = 30 THEN 'Card'
           WHEN MOD(Order_ID, 3) = 0 THEN 'Card'
           WHEN MOD(Order_ID, 3) = 1 THEN 'Cash'
           ELSE 'Wallet'
       END,
       'Paid'
FROM Orders
WHERE Order_ID BETWEEN 16 AND 40
  AND Order_Status IN ('Delivered', 'Shipped');

-- 7) Deliveries
-- Delivered: driver (1-8) + delivery date
INSERT INTO Deliveries (Order_ID, Driver_ID, Delivery_Date, Delivery_Status)
SELECT Order_ID, 1 + MOD(Order_ID, 8), DATE_ADD(Order_Date, INTERVAL 3 DAY), 'Delivered'
FROM Orders
WHERE Order_ID BETWEEN 16 AND 40 AND Order_Status = 'Delivered';

-- Shipped: driver assigned, no delivery date yet
INSERT INTO Deliveries (Order_ID, Driver_ID, Delivery_Date, Delivery_Status)
SELECT Order_ID, 1 + MOD(Order_ID, 8), NULL, 'In Transit'
FROM Orders
WHERE Order_ID BETWEEN 16 AND 40 AND Order_Status = 'Shipped';

-- Processing: no driver and no date yet
INSERT INTO Deliveries (Order_ID, Driver_ID, Delivery_Date, Delivery_Status)
SELECT Order_ID, NULL, NULL, 'Scheduled'
FROM Orders
WHERE Order_ID BETWEEN 16 AND 40 AND Order_Status = 'Processing';

-- 8) Quick check
SELECT 'Customers' AS tbl, COUNT(*) AS rows_count FROM Customers
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Order_Details', COUNT(*) FROM Order_Details
UNION ALL SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL SELECT 'Deliveries', COUNT(*) FROM Deliveries;

-- ============================================================================
-- PART 4: DATA INTEGRITY TESTS (run AFTER all inserts)
-- ============================================================================

-- 1. Row counts: every table should contain at least 10 rows.
SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Rows FROM Customers
UNION ALL SELECT 'Customer_Profiles', COUNT(*) FROM Customer_Profiles
UNION ALL SELECT 'Sellers', COUNT(*) FROM Sellers
UNION ALL SELECT 'Drivers', COUNT(*) FROM Drivers
UNION ALL SELECT 'Admins', COUNT(*) FROM Admins
UNION ALL SELECT 'Categories', COUNT(*) FROM Categories
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Order_Details', COUNT(*) FROM Order_Details
UNION ALL SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL SELECT 'Deliveries', COUNT(*) FROM Deliveries
UNION ALL SELECT 'Reviews', COUNT(*) FROM Reviews;

-- 2. Confirm that at least 40 orders exist across several months.
SELECT COUNT(*) AS Total_Orders,
       COUNT(DISTINCT DATE_FORMAT(Order_Date, '%Y-%m')) AS Active_Months
FROM Orders;

-- 3. Check order totals against their order details. Expected: zero rows.
SELECT o.Order_ID, o.Total_Amount,
       COALESCE(SUM(od.Quantity * od.Unit_Price), 0) AS Calculated_Total
FROM Orders o
LEFT JOIN Order_Details od ON od.Order_ID = o.Order_ID
GROUP BY o.Order_ID, o.Total_Amount
HAVING o.Total_Amount <> COALESCE(SUM(od.Quantity * od.Unit_Price), 0);

-- 4. Check for orphan records. Each query should return zero rows.
SELECT p.Product_ID
FROM Products p LEFT JOIN Sellers s ON s.Seller_ID = p.Seller_ID
WHERE s.Seller_ID IS NULL;

SELECT p.Product_ID
FROM Products p LEFT JOIN Categories c ON c.Category_ID = p.Category_ID
WHERE c.Category_ID IS NULL;

SELECT o.Order_ID
FROM Orders o LEFT JOIN Customers c ON c.Customer_ID = o.Customer_ID
WHERE c.Customer_ID IS NULL;

SELECT od.Order_Detail_ID
FROM Order_Details od
LEFT JOIN Orders o ON o.Order_ID = od.Order_ID
LEFT JOIN Products p ON p.Product_ID = od.Product_ID
WHERE o.Order_ID IS NULL OR p.Product_ID IS NULL;

-- 5. Confirm the required examples: customers with no orders and products never sold.
SELECT c.Customer_ID, c.Full_Name
FROM Customers c
LEFT JOIN Orders o ON o.Customer_ID = c.Customer_ID
WHERE o.Order_ID IS NULL;

SELECT p.Product_ID, p.Product_Name
FROM Products p
LEFT JOIN Order_Details od ON od.Product_ID = p.Product_ID
WHERE od.Product_ID IS NULL;

-- 6. Confirm one-to-one customer profiles. Expected: zero rows.
SELECT Customer_ID, COUNT(*) AS Profiles_Count
FROM Customer_Profiles
GROUP BY Customer_ID
HAVING COUNT(*) > 1;

-- 7. Show monthly order activity.
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS Order_Month,
       COUNT(*) AS Orders_Count,
       SUM(Total_Amount) AS Total_Order_Value
FROM Orders
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Order_Month;

-- ============================================================================
-- PART 5: NEGATIVE TESTS - INVALID OPERATIONS MUST BE REJECTED
-- The handlers catch the expected MySQL errors so the whole script continues.
-- Expected errors: 1062 = duplicate key, 1452 = foreign-key violation.
-- ============================================================================

DROP PROCEDURE IF EXISTS Test_Duplicate_Customer_ID;
DROP PROCEDURE IF EXISTS Test_Invalid_Seller_FK;
DROP PROCEDURE IF EXISTS Test_Duplicate_Customer_Profile;

DELIMITER $$

CREATE PROCEDURE Test_Duplicate_Customer_ID()
BEGIN
    DECLARE rejected INT DEFAULT 0;
    DECLARE CONTINUE HANDLER FOR 1062 SET rejected = 1;

    INSERT INTO Customers
        (Customer_ID, Full_Name, Email, Password, Phone, Created_At)
    VALUES
        (1, 'Invalid Duplicate', 'duplicate@example.com', 'test_hash', NULL, NOW());

    IF rejected = 1 THEN
        SELECT 'PASS: duplicate Customer_ID was rejected (error 1062).' AS Test_Result;
    ELSE
        SELECT 'FAIL: duplicate Customer_ID was accepted.' AS Test_Result;
    END IF;
END$$

CREATE PROCEDURE Test_Invalid_Seller_FK()
BEGIN
    DECLARE rejected INT DEFAULT 0;
    DECLARE CONTINUE HANDLER FOR 1452 SET rejected = 1;

    INSERT INTO Products
        (Product_ID, Seller_ID, Category_ID, Product_Name, Description, Price, Stock_Quantity)
    VALUES
        (999, 9999, 1, 'Invalid FK Product', 'Must not be inserted', 100.00, 5);

    IF rejected = 1 THEN
        SELECT 'PASS: product with a non-existing Seller_ID was rejected (error 1452).' AS Test_Result;
    ELSE
        SELECT 'FAIL: product with a non-existing Seller_ID was accepted.' AS Test_Result;
    END IF;
END$$

CREATE PROCEDURE Test_Duplicate_Customer_Profile()
BEGIN
    DECLARE rejected INT DEFAULT 0;
    DECLARE CONTINUE HANDLER FOR 1062 SET rejected = 1;

    INSERT INTO Customer_Profiles
        (Profile_ID, Customer_ID, Address, City, Date_Of_Birth)
    VALUES
        (999, 1, 'Duplicate profile address', 'Alexandria', '2000-01-01');

    IF rejected = 1 THEN
        SELECT 'PASS: second profile for the same customer was rejected (1:1 rule).' AS Test_Result;
    ELSE
        SELECT 'FAIL: a customer received more than one profile.' AS Test_Result;
    END IF;
END$$

DELIMITER ;

CALL Test_Duplicate_Customer_ID();
CALL Test_Invalid_Seller_FK();
CALL Test_Duplicate_Customer_Profile();

DROP PROCEDURE IF EXISTS Test_Duplicate_Customer_ID;
DROP PROCEDURE IF EXISTS Test_Invalid_Seller_FK;
DROP PROCEDURE IF EXISTS Test_Duplicate_Customer_Profile;


-- test for updating

DROP PROCEDURE IF EXISTS Test_Invalid_Seller_Update;

DELIMITER $$

CREATE PROCEDURE Test_Invalid_Seller_Update()
BEGIN
    DECLARE rejected INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR 1452
        SET rejected = 1;

    UPDATE Products
    SET Seller_ID = 9999
    WHERE Product_ID = 1;


    IF rejected = 1 THEN
        SELECT 'PASS: invalid Seller_ID update was rejected.'
        AS Test_Result;
    ELSE
        SELECT 'FAIL: invalid Seller_ID update was accepted.'
        AS Test_Result;
    END IF;
END$$

DELIMITER ;

CALL Test_Invalid_Seller_Update();

DROP PROCEDURE IF EXISTS Test_Invalid_Seller_Update;

-- ============================================================================
-- PART 6: COMPLEX BUSINESS RULE INSIDE A TRANSACTION
-- Rule: an order can be placed only when enough stock is available.
-- The order, order detail, and stock update succeed or fail together.
-- This example attempts to sell 2 units of Product_ID = 3.
-- ============================================================================

DROP PROCEDURE IF EXISTS Place_Test_Order_With_Stock_Check;

DELIMITER $$
CREATE PROCEDURE Place_Test_Order_With_Stock_Check()
BEGIN
    DECLARE available_stock INT DEFAULT 0;
    DECLARE current_price DECIMAL(10,2) DEFAULT 0;
    DECLARE requested_quantity INT DEFAULT 2;

    START TRANSACTION;

    SELECT Stock_Quantity, Price
      INTO available_stock, current_price
    FROM Products
    WHERE Product_ID = 3
    FOR UPDATE;

    IF available_stock >= requested_quantity THEN
        INSERT INTO Orders
            (Order_ID, Customer_ID, Order_Date, Order_Status, Total_Amount)
        VALUES
            (41, 1, '2026-12-07 12:00:00', 'Processing',
             current_price * requested_quantity);

        INSERT INTO Order_Details
            (Order_ID, Product_ID, Quantity, Unit_Price)
        VALUES
            (41, 3, requested_quantity, current_price);

        UPDATE Products
        SET Stock_Quantity = Stock_Quantity - requested_quantity
        WHERE Product_ID = 3;

        COMMIT;
        SELECT 'PASS: order 41 was placed and stock was reduced.' AS Transaction_Result;
    ELSE
        ROLLBACK;
        SELECT 'REJECTED: insufficient stock; no changes were saved.' AS Transaction_Result;
    END IF;
END$$
DELIMITER ;

CALL Place_Test_Order_With_Stock_Check();
DROP PROCEDURE IF EXISTS Place_Test_Order_With_Stock_Check;

-- Final check: order 41 and its details should exist if stock was sufficient.
SELECT o.Order_ID, o.Total_Amount, od.Product_ID, od.Quantity,
       p.Stock_Quantity AS Remaining_Stock
FROM Orders o
JOIN Order_Details od ON od.Order_ID = o.Order_ID
JOIN Products p ON p.Product_ID = od.Product_ID
WHERE o.Order_ID = 41;

-- ============================================================================
-- END OF TASK 4 - DATA INSERTION AND INTEGRITY TESTING
-- ============================================================================
