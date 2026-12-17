
USE scm;
-- =====================================================
-- Drop Table If Exists
-- =====================================================
DROP TABLE IF EXISTS dim_customers;

-- =====================================================
-- Create Customer Dimension Table
-- =====================================================
CREATE TABLE dim_customers (
    Customer_ID VARCHAR(20) PRIMARY KEY,
    Customer_Region VARCHAR(50),
    Customer_Country VARCHAR(100),
    Customer_City VARCHAR(100),
    Customer_Segment VARCHAR(50));

-- =====================================================
-- Drop Table If Exists
-- =====================================================
DROP TABLE IF EXISTS dim_suppliers;

-- =====================================================
-- Create Supplier Dimension Table
-- =====================================================
CREATE TABLE dim_suppliers (
    Supplier_ID VARCHAR(20) PRIMARY KEY,
    Supplier_Name VARCHAR(100),
    Supplier_Country VARCHAR(100),
    Supplier_City VARCHAR(100),
    Supplier_Tier VARCHAR(20),
    Reliability_Score DECIMAL(5,2));

-- =====================================================
-- Drop Table If Exists
-- =====================================================
DROP TABLE IF EXISTS dim_warehouse;

-- =====================================================
-- Create Warehouse Dimension Table
-- =====================================================
CREATE TABLE dim_warehouse (
    Warehouse_ID VARCHAR(20) PRIMARY KEY,
    Warehouse_City VARCHAR(100),
    Warehouse_Country VARCHAR(100),
    Warehouse_Region VARCHAR(100),
    Capacity_Units INT);

-- =====================================================
-- Drop Table If Exists
-- =====================================================
DROP TABLE IF EXISTS dim_product;

-- =====================================================
-- Create Product Dimension Table
-- =====================================================
CREATE TABLE dim_product (
    Product_ID VARCHAR(20) PRIMARY KEY,
    Product_Name VARCHAR(150),
    Category VARCHAR(100),
    Sub_Category VARCHAR(100),
    Unit_Cost DECIMAL(18,2),
    Unit_Price DECIMAL(18,2),
    Primary_Supplier_ID VARCHAR(20));

-- =====================================================
-- Drop Table If Exists
-- =====================================================
DROP TABLE IF EXISTS fact_inventory;

-- =====================================================
-- Create Inventory Snapshot Fact Table
-- =====================================================
CREATE TABLE fact_inventory (
    Product_ID VARCHAR(20),
    Warehouse_ID VARCHAR(20),
    Snapshot_Date DATE,
    Stock_On_Hand INT,
    Reorder_Level INT,
    Safety_Stock INT,
    Units_Received INT,
    Units_Shipped INT,
    Days_Of_Supply DECIMAL(10,2),
    Stockout_Flag TINYINT,
    Unit_Cost DECIMAL(18,2),
    Unit_Price DECIMAL(18,2),
    Inventory_Value DECIMAL(18,2),
    Quarter INT,
    Snapshot_Date_Month_Index INT,
    Snapshot_Date_Month VARCHAR(20),

    PRIMARY KEY (Product_ID, Warehouse_ID, Snapshot_Date));
    
-- =====================================================
-- Drop Table If Exists
-- =====================================================
DROP TABLE IF EXISTS fact_orders;

-- =====================================================
-- Create Order Fulfillment Fact Table
-- =====================================================
CREATE TABLE fact_order_fulfillment (
    Order_ID VARCHAR(30),
    Customer_ID VARCHAR(20),
    Product_ID VARCHAR(20),
    Supplier_ID VARCHAR(20),
    Warehouse_ID VARCHAR(20),
    Order_Date DATE,
    Ship_Date DATE,
    Promised_Delivery DATE,
    Actual_Delivery DATE,
    Ship_Mode VARCHAR(50),
    Carrier VARCHAR(100),
    Order_Quantity INT,
    Shipped_Quantity INT,
    Unit_Price DECIMAL(18,2),
    Unit_Cost DECIMAL(18,2),
    Revenue DECIMAL(18,2),
    COGS DECIMAL(18,2),
    Shipping_Cost DECIMAL(18,2),
    Processing_Days INT,
    Transit_Days INT,
    Delay_Days INT,
    Delivery_Status VARCHAR(50),
    Fill_Rate DECIMAL(10,2),
	Inventory_Value DECIMAL(18,2),
    Year INT,
    Quarter INT);


