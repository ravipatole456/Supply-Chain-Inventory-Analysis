# Supply Chain Inventory Analysis

**An End-to-End Data Analytics Project using Excel, SQL, and Power BI**

## Project Overview

This project focuses on analyzing supply chain and inventory operations using Microsoft Excel, SQL, and Power BI.

The objective is to transform raw supply chain data into meaningful insights through data cleaning, inventory analysis, database operations, and interactive dashboard development.

The project is divided into three main components:

- **Excel:** Inventory Analytics Dashboard
- **SQL:** Database creation and data loading
- **Power BI:** Supply Chain Control Tower Dashboard

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Inventory analysis, Pivot Tables, and dashboard creation |
| Power Query | Data cleaning and transformation |
| SQL | Database creation, table management, and data loading |
| Microsoft Power BI | Interactive dashboard development |
| DAX | KPI calculations and analytical measures |

---

## 1. Inventory Analytics Dashboard – Excel

Developed an interactive inventory dashboard using Microsoft Excel.

### Data Preparation & Analysis
- Cleaned and transformed inventory data using Power Query.
- Created Pivot Tables for inventory analysis.
- Analyzed inventory value, stock availability, stock movement, and reorder levels.
- Used Excel charts and slicers to build an interactive dashboard.

### Key Performance Indicators
1. Total Inventory Value
2. Total Stock on Hand
3. Total Warehouses
4. Total Units Received
5. Total Units Shipped
6. Average Safety Stock

### Dashboard Visualizations
1. Monthly Inventory Value Trend
2. Warehouse Wise Stock Availability
3. Inventory Value by Product Category
4. Monthly Stock Movement Analysis
5. Category Wise Reorder Level Analysis
6. Top 5 Suppliers by Inventory Value

### Interactive Filters
- Quarter
- Category
- Warehouse ID

**Project Files:** [Excel Folder](Excel/)

<img width="1866" height="906" alt="Inventory_Analytics" src="https://github.com/user-attachments/assets/d190ed43-47d0-439a-9054-aa452b3f91c8" />

---

## 2. SQL – Database Operations

Used SQL to manage supply chain datasets and perform database-related operations.

### Activities Performed
- Created database tables using DDL statements.
- Defined table structures and column data types.
- Developed SQL queries for data loading.
- Created stored procedures to load data into tables.
- Organized supply chain data for further analysis.

**Project Files:** [SQL Folder](Mysql/)

---

## 3. Supply Chain Control Tower – Power BI

Developed an interactive Power BI dashboard to monitor important supply chain and inventory metrics.

### Data Model

The Power BI data model consists of six main tables.

**Dimension Tables**
- Dim_Customers
- Dim_Product
- Dim_Suppliers
- Dim_Warehouse

**Fact Tables**
- Fact_Inventory
- Fact_Orders

A separate Date table was also created for time-based analysis.

### Key Performance Indicators
1. Total Inventory Value
2. Current Stock
3. Total Orders
4. Total Units Shipped
5. Days of Supply
6. Total Warehouses

### Dashboard Visualizations
1. Top 5 Suppliers by Order Quantity
2. Inventory Value by Category
3. Stock on Hand by Warehouse City
4. Monthly Inventory Value by Category
5. Inventory Risk Analysis

### Interactive Filters
- Year
- Quarter
- Product Category
- Customer Region
- Warehouse City

**Project Files:** [Power BI Folder](PowerBI/)

<img width="1727" height="916" alt="Supply_Chain_Tower" src="https://github.com/user-attachments/assets/a9bbc526-116f-48fb-a269-1c97e4df1955" />

---

## Data Preparation & Analysis

The overall project involved:

- Importing and cleaning CSV datasets.
- Performing data transformation using Power Query.
- Creating SQL tables and stored procedures for data loading.
- Building relationships between fact and dimension tables in Power BI.
- Creating DAX measures for important KPIs.
- Developing Pivot Tables and dashboards in Excel.
- Designing an interactive Supply Chain Control Tower in Power BI.

## Business Objectives

The project focuses on understanding and monitoring:

- Inventory levels and inventory valuation.
- Supplier-wise performance.
- Warehouse-wise stock distribution.
- Monthly inventory trends and stock movements.
- Reorder levels and inventory requirements.
- Potential inventory risks.

## Key Learnings

Through this project, I gained practical experience in:

- Data cleaning and transformation.
- Excel Pivot Tables and dashboard development.
- SQL database creation and stored procedures.
- Data modeling and table relationships.
- DAX measures and KPI calculations.
- Supply chain and inventory analysis.
- Presenting data through interactive dashboards.

## Project Outcome

Completed an end-to-end Supply Chain Inventory Analysis project combining Excel-based reporting, SQL database operations, and Power BI dashboard development.

The project demonstrates the application of data analytics tools to organize, analyze, and present supply chain information in a structured way.
