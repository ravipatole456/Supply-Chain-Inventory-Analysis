-- Key Performance Indicaters (KPI)

-- Total Inventory value
select sum(Inventory_value)
from fact_orders;

-- Total stock on hand 
select sum(Stock_On_Hand)
from fact_inventory;

-- Total Warehouses
select count(distinct(warehouse_id))
from fact_orders;

-- Total Units Received
select sum(Units_Received)
from fact_inventory;

-- Total Units Shipped 
select sum(units_shipped)
from fact_inventory;

-- Average Safety Stock
select round(avg(safety_stock),2)
from fact_inventory;

-- ============
-- CHARTS
-- ============

-- Quarterly Inventory Value Trend
select Quarter,
		round((sum(inventory_value)),2) as inventory_value
from fact_inventory
group by Quarter;

-- Warehouse Wise Stock Availability
select distinct(warehouse_id),
		sum(stock_on_hand) as stock_on_hand
from fact_inventory
group by Warehouse_ID
order by Warehouse_ID;

-- Inventory Value By Product Category
select p.category as category,
		round(sum(o.inventory_value),2) as inventory_value
from fact_inventory as o
left join dim_product as p 
on o.Product_ID = p.Product_ID
group by p.Category;

-- Quarterly Stock Movement Analysis
select quarter,
		sum(units_received) as units_received,
        sum(units_shipped) as units_shipped
from fact_inventory
group by Quarter;

-- Category Wise Reorder Level Analysis
select p.category,
		sum(o.stock_on_hand) as stock_on_hand,
        sum(o.reorder_level) as reorder_level
from fact_inventory as o
left join dim_product as p
on o.Product_ID = p.Product_ID
group by p.Category
order by Stock_On_Hand desc;

-- Top 5 Suppliers by Inventory values

select s.Supplier_ID,
		s.supplier_name,
        round(sum(o.inventory_value),2) as inventory_value
from fact_orders o
left join dim_suppliers as s
on s.Supplier_ID = o.supplier_id
group by s.Supplier_ID,s.Supplier_Name
order by Inventory_value desc
limit 5




