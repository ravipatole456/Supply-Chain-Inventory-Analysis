-- Key Performance Indicaters (KPI)

-- Total Revenue
select round(sum(revenue),2)
from fact_orders;

-- Total Gross Profit
select round(sum(revenue - cogs),2) as gross_profit
from fact_orders;

-- Total Orders
select count(distinct(order_id))
from fact_orders;

-- Fill Rate
select round(sum(shipped_quantity) * 100 /
sum(Order_Quantity),2)  as fill_rate
from fact_orders;

-- CHARTS

-- Quarterly Revenue Analysis
select quarter,
		round(sum(revenue),2) as revenue
from fact_orders
group by quarter;

-- Revenue by Category
select p.category,
		round(sum(o.revenue),2) as revenue
from fact_orders as o
left join dim_product as p
on p.Product_ID = o.Product_ID
group by p.Category
order by Revenue desc;

-- Delivery Status
select delivery_status,
		count(distinct(order_id)) as total_orders,
        round(count(distinct order_id)* 100/ (select count(distinct order_id) from fact_orders),2) as percentage
from fact_orders
group by Delivery_Status
order by total_orders desc;

-- Revenue by Customer Region
select c.customer_region,
		round(sum(o.revenue),2) as revenue
from fact_orders as o
left join dim_customers as c
on c.Customer_ID = o.customer_id
group by Customer_Region  
order by Revenue desc;

--  Grade Wise Suppliers
select Supplier_Tier as grade,
		count(Supplier_ID) as supplier_count
from dim_suppliers
group by grade;

-- Avg Transit Days by Ship Mode
select ship_mode,
		avg(transit_days) as avg_transit_days
from fact_orders
group by Ship_Mode
order by avg_transit_days desc