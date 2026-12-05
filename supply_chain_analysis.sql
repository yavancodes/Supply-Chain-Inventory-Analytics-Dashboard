-- Supply Chain & Inventory Analytics
-- Compatible with SQLite. Import data/supply_chain_inventory_cleaned.csv
-- into a table named supply_chain_inventory.
-- Dates are stored as YYYY-MM-DD text; numeric fields as numeric values.

CREATE TABLE IF NOT EXISTS supply_chain_inventory (
    Order_ID TEXT PRIMARY KEY, Order_Date TEXT, Product_ID TEXT, Product_Name TEXT,
    Category TEXT, Supplier TEXT, Warehouse TEXT, Unit_Cost REAL,
    Order_Quantity INTEGER, Stock_On_Hand INTEGER, Reorder_Level INTEGER,
    Lead_Time_Days INTEGER, Delivery_Date TEXT, Order_Status TEXT,
    Order_Value REAL, Stock_Status TEXT, Delivery_Days_Calculated INTEGER,
    Order_Month TEXT
);

-- 1. Overall KPIs
SELECT COUNT(*) AS total_orders,
       ROUND(SUM(Order_Value),2) AS total_order_value,
       SUM(Order_Quantity) AS total_quantity,
       ROUND(AVG(Lead_Time_Days),2) AS avg_lead_time_days
FROM supply_chain_inventory;

-- 2. Order status distribution
SELECT Order_Status, COUNT(*) AS order_count,
       ROUND(SUM(Order_Value),2) AS order_value
FROM supply_chain_inventory GROUP BY Order_Status
ORDER BY order_count DESC;

-- 3. Category performance
SELECT Category, COUNT(*) AS orders, SUM(Order_Quantity) AS quantity,
       ROUND(SUM(Order_Value),2) AS order_value,
       ROUND(AVG(Lead_Time_Days),2) AS avg_lead_time
FROM supply_chain_inventory GROUP BY Category
ORDER BY order_value DESC;

-- 4. Warehouse stock and replenishment risk
SELECT Warehouse,
       SUM(Stock_On_Hand) AS total_stock,
       SUM(CASE WHEN Stock_Status='Reorder Required' THEN 1 ELSE 0 END) AS reorder_records,
       COUNT(*) AS order_records
FROM supply_chain_inventory GROUP BY Warehouse
ORDER BY reorder_records DESC;

-- 5. Supplier performance
SELECT Supplier, COUNT(*) AS orders,
       ROUND(AVG(Lead_Time_Days),2) AS avg_lead_time,
       SUM(CASE WHEN Order_Status='Delayed' THEN 1 ELSE 0 END) AS delayed_orders,
       ROUND(SUM(Order_Value),2) AS total_order_value
FROM supply_chain_inventory GROUP BY Supplier
ORDER BY delayed_orders DESC;

-- 6. Products requiring reorder
SELECT Product_ID, Product_Name, Warehouse, Stock_On_Hand, Reorder_Level,
       Reorder_Level-Stock_On_Hand AS Units_Below_Reorder
FROM supply_chain_inventory
WHERE Stock_On_Hand < Reorder_Level
ORDER BY Units_Below_Reorder DESC;

-- 7. Monthly order value trend
SELECT Order_Month, COUNT(*) AS orders, ROUND(SUM(Order_Value),2) AS monthly_value
FROM supply_chain_inventory GROUP BY Order_Month ORDER BY Order_Month;

-- 8. Delayed order details
SELECT Order_ID, Product_Name, Supplier, Warehouse, Order_Date, Delivery_Date,
       Lead_Time_Days, Order_Value
FROM supply_chain_inventory WHERE Order_Status='Delayed'
ORDER BY Delivery_Date;
