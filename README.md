# Supply Chain Analytics | End-to-End Data Analytics Project

## Project Overview

This project focuses on analyzing supply chain operations using **Microsoft Excel, SQL, and Power BI**.

The objective is to transform raw supply chain data into meaningful business insights through data cleaning, inventory analysis, SQL database operations, and interactive dashboard development.

The project consists of three components:
- Inventory Analytics Dashboard using Excel
- Database creation and data operations using SQL
- Supply Chain Control Tower using Power BI

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Inventory analysis, Pivot Tables, and dashboard creation |
| Power Query | Data cleaning and transformation |
| SQL | Database creation, table management, and data loading |
| Microsoft Power BI | Interactive dashboard development |
| DAX | KPI calculations and analytical measures |

## Project Components

### 1. Inventory Analytics Dashboard – Excel

Developed an interactive Inventory Analytics Dashboard using Microsoft Excel.

**Data preparation and analysis:**
- Cleaned and transformed inventory data using Power Query.
- Created Pivot Tables for inventory analysis.
- Analyzed inventory value, stock availability, stock movement, and reorder levels.
- Used Excel charts to build an interactive dashboard.

**Key Performance Indicators:**
1. Total Inventory Value
2. Total Stock on Hand
3. Total Warehouses
4. Total Units Received
5. Total Units Shipped
6. Average Safety Stock

**Dashboard Visualizations:**
1. Monthly Inventory Value Trend
2. Warehouse Wise Stock Availability
3. Inventory Value by Product Category
4. Monthly Stock Movement Analysis
5. Category Wise Reorder Level Analysis
6. Top 5 Suppliers by Inventory Value

**Interactive Filters:**
- Quarter
- Category
- Warehouse ID

- https://github.com/ravipatole456/Supply-Chain-Inventory-Analysis/tree/main/Excel

<img width="1866" height="906" alt="Inventory_Analytics" src="https://github.com/user-attachments/assets/7c2ff8b8-3045-4016-992e-0b3fbe4c1569" />


### 2. SQL – Database Operations

Used SQL to perform database-related operations on the supply chain datasets.

**Activities performed:**
- Created database tables using DDL statements.
- Defined table structures and column data types.
- Developed SQL queries for data loading.
- Created stored procedures for loading data into tables.
- Worked with supply chain datasets for database management and analysis.

- https://github.com/ravipatole456/Supply-Chain-Inventory-Analysis/tree/main/Mysql

### 3. Supply Chain Control Tower – Power BI

Developed an interactive Power BI dashboard to monitor important supply chain operations.

**Data Model:**

The Power BI model consists of six main tables:

**Dimension Tables**
- Dim_Customers
- Dim_Product
- Dim_Suppliers
- Dim_Warehouse

**Fact Tables**
- Fact_Inventory
- Fact_Orders

A separate Date table was also created for time-based analysis.

**Key Performance Indicators:**
1. Total Inventory Value
2. Current Stock
3. Total Orders
4. Total Units Shipped
5. Days of Supply
6. Total Warehouses

**Dashboard Visualizations:**
1. Top 5 Suppliers by Order Quantity
2. Inventory Value by Category
3. Stock on Hand by Warehouse City
4. Monthly Inventory Value by Category
5. Inventory Risk Analysis

**Interactive Filters:**
- Year
- Quarter
- Product Category
- Customer Region
- Warehouse City

- https://github.com/ravipatole456/Supply-Chain-Inventory-Analysis/tree/main/PowerBI

- <img width="1727" height="916" alt="Supply_Chain_Tower" src="https://github.com/user-attachments/assets/2766f995-4a33-4ff2-a79b-b887a55090a5" />


## Data Preparation & Analysis

- Imported and cleaned CSV datasets.
- Performed data transformation using Power Query.
- Created SQL tables and loading procedures.
- Built relationships between fact and dimension tables.
- Created DAX measures for important KPIs.
- Developed Excel Pivot Tables and dashboards.
- Designed interactive dashboards in Excel and Power BI.

## Business Objectives

The project aims to help businesses:
- Monitor inventory levels and valuation.
- Understand supplier performance.
- Analyze warehouse-wise stock distribution.
- Track inventory trends and stock movements.
- Evaluate reorder levels.
- Identify potential inventory risks.
- Support better inventory planning and operational decisions.

## Project Outcome

Developed an end-to-end Supply Chain Analytics project combining Excel-based inventory reporting, SQL database operations, and Power BI dashboard development.

The project demonstrates practical skills in data cleaning, data transformation, SQL, data modeling, DAX, inventory analysis, and business intelligence.

