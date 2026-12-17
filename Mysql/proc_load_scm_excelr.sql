USE scm;

-- Enable local file loading
SET GLOBAL local_infile = 1;

-- 1. Load Dim_Customers
LOAD DATA LOCAL INFILE 'C:/Users/Ravikiran Patole/OneDrive/Desktop/Dim_Customers.csv'
INTO TABLE dim_customers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Customer_ID,
    Customer_Region,
    Customer_Country,
    Customer_City,
    Customer_Segment
);

-- 2. Load Dim_Suppliers
LOAD DATA LOCAL INFILE 'C:/Users/Ravikiran Patole/OneDrive/Desktop/Dim_Suppliers.csv'
INTO TABLE dim_suppliers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Supplier_ID,
    Supplier_Name,
    Supplier_Country,
    Supplier_City,
    Supplier_Tier,
    Reliability_Score
);

-- load dim_warehouse
LOAD DATA LOCAL INFILE 'C:/Users/Ravikiran Patole/OneDrive/Desktop/Dim_Warehouse.csv'
INTO TABLE dim_warehouse
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Warehouse_ID,
    Warehouse_City,
    Warehouse_Country,
    Warehouse_Region,
    Capacity_Units
);

-- load dim_product
LOAD DATA LOCAL INFILE 'C:/Users/Ravikiran Patole/OneDrive/Desktop/Dim_Product.csv'
INTO TABLE dim_product
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Product_ID,
    Product_Name,
    Category,
    Sub_Category,
    Unit_Cost,
    Unit_Price,
    Primary_Supplier_ID
);

-- load fact_inventory
LOAD DATA LOCAL INFILE 'C:/Users/Ravikiran Patole/OneDrive/Desktop/Fact_Inventory.csv'
INTO TABLE fact_inventory
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Product_ID,
    Warehouse_ID,
    @Snapshot_Date,
    Stock_On_Hand,
    Reorder_Level,
    Safety_Stock,
    Units_Received,
    Units_Shipped,
    Days_Of_Supply,
    Stockout_Flag,
    Unit_Cost,
    Unit_Price,
    Inventory_Value,
    Quarter,
    Snapshot_Date_Month_Index,
    Snapshot_Date_Month
)
SET Snapshot_Date = STR_TO_DATE(@Snapshot_Date, '%d-%m-%Y');

-- load fact_orders
LOAD DATA LOCAL INFILE 'C:/Users/Ravikiran Patole/OneDrive/Desktop/Fact_Orders.csv'
INTO TABLE fact_orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Order_ID,
    Customer_ID,
    Product_ID,
    Supplier_ID,
    Warehouse_ID,
    @Order_Date,
    @Ship_Date,
    @Promised_Delivery,
    @Actual_Delivery,
    Ship_Mode,
    Carrier,
    Order_Quantity,
    Shipped_Quantity,
    Unit_Price,
    Unit_Cost,
    Revenue,
    COGS,
    Shipping_Cost,
    Processing_Days,
    Transit_Days,
    Delay_Days,
    Delivery_Status,
    Fill_Rate,
    Inventory_Value,
    Year,
    Quarter
)
SET
    Order_Date = STR_TO_DATE(@Order_Date, '%d-%m-%Y'),
    Ship_Date = STR_TO_DATE(@Ship_Date, '%d-%m-%Y'),
    Promised_Delivery = STR_TO_DATE(@Promised_Delivery, '%d-%m-%Y'),
    Actual_Delivery = STR_TO_DATE(@Actual_Delivery, '%d-%m-%Y');



