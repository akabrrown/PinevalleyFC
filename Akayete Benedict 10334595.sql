-- Create the database with the exact company name
CREATE DATABASE `Pine Valley Furniture Company`;

-- Select the database to work inside it
USE `Pine Valley Furniture Company`;

-- ============================================
-- TABLE 1: Customer_T (Parent table - no foreign keys)
-- ============================================
CREATE TABLE Customer_T (
    CustomerID          INT PRIMARY KEY,
    CustomerName        VARCHAR(50) NOT NULL,
    CustomerAddress     VARCHAR(50),
    CustomerCity        VARCHAR(50),
    CustomerState       VARCHAR(50),
    CustomerPostalCode  VARCHAR(10)
);

-- ============================================
-- TABLE 2: Product_T (Parent table - no foreign keys)
-- ============================================
CREATE TABLE Product_T (
    ProductID            INT PRIMARY KEY,
    ProductDescription   VARCHAR(50),
    ProductFinish        VARCHAR(20),
    ProductStandardPrice DECIMAL(10,2),
    ProductLineID        INT,
    
    -- CHECK constraint for valid wood finishes
    CONSTRAINT chk_product_finish CHECK (
        ProductFinish IN ('Natural Ash', 'Red Oak', 'Cherry', 'White Ash', 'Walnut', 'Birch', 'Pine')
    )
);

-- ============================================
-- TABLE 3: Order_T (Child table - references Customer_T)
-- ============================================
CREATE TABLE Order_T (
    OrderID      INT PRIMARY KEY,
    OrderDate    DATE,
    CustomerID   INT,
    
    -- Foreign key: links each order to a customer
    CONSTRAINT fk_order_customer 
        FOREIGN KEY (CustomerID) REFERENCES Customer_T(CustomerID)
);

-- ============================================
-- TABLE 4: OrderLine_T (Child table - references Order_T AND Product_T)
-- ============================================
CREATE TABLE OrderLine_T (
    OrderID         INT,
    ProductID       INT,
    OrderedQuantity INT,
    
    -- Composite primary key (OrderID + ProductID together must be unique)
    PRIMARY KEY (OrderID, ProductID),
    
    -- Foreign keys
    CONSTRAINT fk_orderline_order 
        FOREIGN KEY (OrderID) REFERENCES Order_T(OrderID),
    
    CONSTRAINT fk_orderline_product 
        FOREIGN KEY (ProductID) REFERENCES Product_T(ProductID)
);

ALTER TABLE Customer_T
ADD COLUMN CustomerEmail VARCHAR(50);

CREATE INDEX idx_product_price 
ON Product_T(ProductStandardPrice);

-- ============================================
-- INSERT 5 CUSTOMERS (IDs must be 1100-1105 range)
-- ============================================
INSERT INTO Customer_T (CustomerID, CustomerName, CustomerAddress, CustomerCity, CustomerState, CustomerPostalCode) 
VALUES 
(1100, 'YourFirstName', '123 Independence Ave', 'Accra', 'Greater Accra', 'GA001'),
(1101, 'Kwame Asante', '45 Liberation Road', 'Kumasi', 'Ashanti', 'KU002'),
(1102, 'Ama Mensah', '78 Freedom Street', 'Accra', 'Greater Accra', 'GA003'),
(1103, 'Kofi Owusu', '12 Republic Avenue', 'Kumasi', 'Ashanti', 'KU004'),
(1104, 'Abena Darko', '34 Unity Lane', 'Tamale', 'Northern', 'TA005');

-- ============================================
-- INSERT 5 PRODUCTS
-- ============================================
INSERT INTO Product_T (ProductID, ProductDescription, ProductFinish, ProductStandardPrice, ProductLineID) 
VALUES 
(1, 'Dining Table', 'Cherry', 750.00, 1),
(2, 'Office Desk', 'Natural Ash', 450.00, 2),
(3, 'Bookshelf', 'Red Oak', 320.00, 1),
(4, 'Computer Workstation', 'White Ash', 890.00, 2),
(5, 'Coffee Table', 'Walnut', 280.00, 1);

-- ============================================
-- INSERT 5 ORDERS
-- ============================================
INSERT INTO Order_T (OrderID, OrderDate, CustomerID) 
VALUES 
(1001, '2023-03-15', 1100),
(1002, '2023-04-20', 1101),
(1003, '2022-11-10', 1102),
(1004, '2023-06-05', 1103),
(1005, '2023-01-25', 1104);

-- ============================================
-- INSERT 6 ORDER LINES (some products appear in multiple orders)
-- ============================================
INSERT INTO OrderLine_T (OrderID, ProductID, OrderedQuantity) 
VALUES 
(1001, 1, 5),    -- Order 1001: 5 Dining Tables
(1001, 2, 3),    -- Order 1001: 3 Office Desks
(1002, 1, 8),    -- Order 1002: 8 Dining Tables
(1003, 3, 12),   -- Order 1003: 12 Bookshelves
(1004, 4, 2),    -- Order 1004: 2 Workstations
(1005, 5, 15);   -- Order 1005: 15 Coffee Tables

INSERT INTO Product_T (ProductID, ProductDescription, ProductFinish, ProductStandardPrice, ProductLineID) 
VALUES (6, 'Cherry Dining Table', 'Cherry', 800.00, 1);

-- List customers in Greater Accra or Kumasi, sorted alphabetically by name
SELECT CustomerName, CustomerCity, CustomerState
FROM Customer_T
WHERE CustomerState IN ('Greater Accra', 'Kumasi')
ORDER BY CustomerName ASC;

-- Find highest, lowest, and average product prices
SELECT 
    MAX(ProductStandardPrice) AS Max_Price,
    MIN(ProductStandardPrice) AS Min_Price,
    AVG(ProductStandardPrice) AS Avg_Price
FROM Product_T;

-- Show every order with the customer's name
SELECT 
    Order_T.OrderID,
    Customer_T.CustomerName
FROM Order_T
INNER JOIN Customer_T 
    ON Order_T.CustomerID = Customer_T.CustomerID;
    
    -- Total quantity ordered per product, only showing products with total > 10
SELECT 
    ProductID,
    SUM(OrderedQuantity) AS Total_Quantity
FROM OrderLine_T
GROUP BY ProductID
HAVING SUM(OrderedQuantity) > 10;

UPDATE Customer_T
SET CustomerCity = 'Koforidua'
WHERE CustomerID = 1;

UPDATE Customer_T
SET CustomerCity = 'Koforidua'
WHERE CustomerID = 1100;

-- Delete orders placed before January 1, 2023
DELETE FROM Order_T
WHERE OrderDate < '2023-01-01';

GRANT SELECT, INSERT ON `Pine Valley Furniture Company`.Order_T 
TO 'Sales_Clerk'@'localhost';

-- Step 1: Delete the child records first (order lines for Order 1003)
DELETE FROM OrderLine_T WHERE OrderID = 1003;

-- Step 2: Now delete the parent order
DELETE FROM Order_T WHERE OrderDate < '2023-01-01';

CREATE USER 'Sales_Clerk'@'localhost' IDENTIFIED BY 'password123';

GRANT SELECT, INSERT ON `Pine Valley Furniture Company`.Order_T 
TO 'Sales_Clerk'@'localhost';

FLUSH PRIVILEGES;

GRANT SELECT, INSERT ON `Pine Valley Furniture Company`.Order_T 
TO 'Sales_Clerk'@'localhost';

REVOKE DELETE ON `Pine Valley Furniture Company`.Product_T 
FROM 'Sales_Clerk'@'localhost';