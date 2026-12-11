USE online_store_db;

-- ============================================================================
-- 1. Categories: Self-referencing FK
-- Links Parent_Category_ID to Categories.Category_ID.
-- If a parent category is deleted, child categories become top-level (SET NULL).
-- If Category_ID changes, update child references automatically (CASCADE).
-- ============================================================================
ALTER TABLE Categories
    DROP FOREIGN KEY categories_ibfk_1,
    ADD CONSTRAINT fk_categories_parent
        FOREIGN KEY (Parent_Category_ID) REFERENCES Categories(Category_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE;

-- ============================================================================
-- 2. Customer_Profiles: 1:1 relationship with Customers
-- Links Customer_ID to Customers.Customer_ID.
-- If a customer is deleted, remove their profile automatically (CASCADE).
-- If Customer_ID changes, update profile reference automatically (CASCADE).
-- ============================================================================
ALTER TABLE Customer_Profiles
    DROP FOREIGN KEY customer_profiles_ibfk_1,
    ADD CONSTRAINT fk_customer_profiles_customer
        FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE;

-- ============================================================================
-- 3. Products: Foreign keys to Sellers and Categories
-- Links Seller_ID to Sellers.Seller_ID (prevent deleting seller with active products).
-- Links Category_ID to Categories.Category_ID (prevent deleting category with products).
-- If PKs update in parent tables, propagate changes automatically (CASCADE).
-- ============================================================================
ALTER TABLE Products
    DROP FOREIGN KEY products_ibfk_1,
    DROP FOREIGN KEY products_ibfk_2,
    ADD CONSTRAINT fk_products_seller
        FOREIGN KEY (Seller_ID) REFERENCES Sellers(Seller_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    ADD CONSTRAINT fk_products_category
        FOREIGN KEY (Category_ID) REFERENCES Categories(Category_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE;

-- ============================================================================
-- 4. Orders: Foreign key to Customers
-- Links Customer_ID to Customers.Customer_ID.
-- Preserves order history by preventing deletion of a customer who placed orders (RESTRICT).
-- If Customer_ID updates, propagate change automatically (CASCADE).
-- ============================================================================
ALTER TABLE Orders
    DROP FOREIGN KEY orders_ibfk_1,
    ADD CONSTRAINT fk_orders_customer
        FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE;

-- ============================================================================
-- 5. Order_Details: Foreign keys to Orders and Products (M:N resolver)
-- Links Order_ID to Orders.Order_ID (deleting an order removes its line items).
-- Links Product_ID to Products.Product_ID (prevents deleting products attached to orders).
-- If PKs update in parent tables, propagate changes automatically (CASCADE).
-- ============================================================================
ALTER TABLE Order_Details
    DROP FOREIGN KEY order_details_ibfk_1,
    DROP FOREIGN KEY order_details_ibfk_2,
    ADD CONSTRAINT fk_order_details_order
        FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    ADD CONSTRAINT fk_order_details_product
        FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE;

-- ============================================================================
-- 6. Payments: Foreign key to Orders
-- Links Order_ID to Orders.Order_ID.
-- If an order is deleted, remove its corresponding payment records (CASCADE).
-- If Order_ID updates, propagate change automatically (CASCADE).
-- ============================================================================
ALTER TABLE Payments
    DROP FOREIGN KEY payments_ibfk_1,
    ADD CONSTRAINT fk_payments_order
        FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE;

-- ============================================================================
-- 7. Deliveries: Foreign keys to Orders and Drivers
-- Orders -> Deliveries is a One-to-Many (1:N) relationship:
-- one order can have multiple delivery records, while each delivery belongs to one order.
-- This relationship is already implemented through Deliveries.Order_ID.
-- Links Order_ID to Orders.Order_ID (deleting an order removes delivery records).
-- Links Driver_ID to Drivers.Driver_ID (sets Driver_ID to NULL if driver record is deleted).
-- If PKs update in parent tables, propagate changes automatically (CASCADE).
-- ============================================================================
ALTER TABLE Deliveries
    DROP FOREIGN KEY deliveries_ibfk_1,
    DROP FOREIGN KEY deliveries_ibfk_2,
    ADD CONSTRAINT fk_deliveries_order
        FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    ADD CONSTRAINT fk_deliveries_driver
        FOREIGN KEY (Driver_ID) REFERENCES Drivers(Driver_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE;

-- ============================================================================
-- 8. Reviews: Foreign keys to Customers and Products
-- Links Customer_ID to Customers.Customer_ID (prevents deleting customer with reviews).
-- Links Product_ID to Products.Product_ID (deleting a product deletes its reviews).
-- If PKs update in parent tables, propagate changes automatically (CASCADE).
-- ============================================================================
ALTER TABLE Reviews
    DROP FOREIGN KEY reviews_ibfk_1,
    DROP FOREIGN KEY reviews_ibfk_2,
    ADD CONSTRAINT fk_reviews_customer
        FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    ADD CONSTRAINT fk_reviews_product
        FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE;

-- ============================================================================
-- NOTE:
-- Admins is intentionally not included in this script because the current
-- database design defines no foreign-key relationship for the Admins table.
--
-- 9. Verification Query
-- Inspects all active foreign keys, referenced tables/columns, and action rules.
-- ============================================================================
SELECT
    kcu.TABLE_NAME AS Child_Table,
    kcu.COLUMN_NAME AS FK_Column,
    rc.CONSTRAINT_NAME,
    kcu.REFERENCED_TABLE_NAME AS Parent_Table,
    kcu.REFERENCED_COLUMN_NAME AS PK_Column,
    rc.DELETE_RULE,
    rc.UPDATE_RULE
FROM information_schema.REFERENTIAL_CONSTRAINTS rc
JOIN information_schema.KEY_COLUMN_USAGE kcu
    ON rc.CONSTRAINT_NAME = kcu.CONSTRAINT_NAME
    AND rc.CONSTRAINT_SCHEMA = kcu.CONSTRAINT_SCHEMA
WHERE rc.CONSTRAINT_SCHEMA = 'online_store_db'
ORDER BY kcu.TABLE_NAME, kcu.COLUMN_NAME;