1. INTRODUCTION
This document provides a comprehensive summary of the SQL scripts developed for the Pine Valley Furniture Company database assignment. The database manages customers, products, orders, and order lines for a Ghanaian furniture manufacturer operating across all regional capitals in Ghana.

2. DATABASE SCHEMA OVERVIEW
Table
Table	Type	Description	Primary Key	Foreign Keys
Customer_T	Parent	Stores customer information	CustomerID	None
Product_T	Parent	Stores product catalog	ProductID	None
Order_T	Child	Stores order headers	OrderID	CustomerID → Customer_T
OrderLine_T	Child	Stores order line items	(OrderID, ProductID)	OrderID → Order_T, ProductID → Product_T


3. DDL SUMMARY (DATA DEFINITION LANGUAGE)
Table
Query	Purpose	Key Features
CREATE DATABASE	Creates the database container	Uses backticks for spaced name
CREATE TABLE Customer_T	Stores customer data	Primary key: CustomerID
CREATE TABLE Product_T	Stores product data	Primary key: ProductID, CHECK constraint on finishes
CREATE TABLE Order_T	Stores order headers	Foreign key to Customer_T
CREATE TABLE OrderLine_T	Stores order details	Composite PK, two foreign keys
ALTER TABLE	Adds CustomerEmail column	Schema modification without data loss
CREATE INDEX	Optimizes price searches	Index on ProductStandardPrice
CHECK Constraint Details:
•	Allowed values: 'Natural Ash', 'Red Oak', 'Cherry', 'White Ash', 'Walnut', 'Birch', 'Pine'
•	Ensures data integrity for wood finishes

4. DML SUMMARY (DATA MANIPULATION LANGUAGE)
Table
Query	Purpose	SQL Technique
INSERT (5 records each)	Populates all tables	Bulk value insertion
INSERT (Cherry Dining Table)	Specific product insertion	Single row insert
SELECT with WHERE and ORDER BY	Filter customers by state	Filtering & sorting
SELECT with MAX, MIN, AVG	Price statistics	Aggregate functions
SELECT with INNER JOIN	Link orders to customers	Table joining
SELECT with GROUP BY and HAVING	Total quantities per product	Grouping with conditions
UPDATE	Change customer city	Data modification
DELETE	Remove old orders	Data removal with date filter

5. DCL SUMMARY (DATA CONTROL LANGUAGE)
Table
Query	Purpose	Target User
GRANT SELECT, INSERT	Allow readingand adding orders	Sales_Clerk
REVOKE DELETE	Prevent product deletion	Sales_Clerk
Security Rationale: Sales clerks need to view orders and create new ones, but should not delete products from the catalog.
