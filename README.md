# Supply-Chain-Inventory-Analytics-Dashboard

An end-to-end data analytics project focused on order performance,
inventory levels, supplier performance, warehouse operations, and
delivery status. The project uses **Python (Pandas, NumPy, Matplotlib)**
for data preparation and analysis, **SQL (SQLite)** for querying, and
**Power BI** for dashboard reporting.

## Project Overview

This project analyzes a supply chain dataset containing **500 order
records and 18 columns**. The cleaned dataset has no missing values.

The analysis helps answer questions such as:

-   How many orders are Delivered, In Transit, or Delayed?
-   What is the total order value and order quantity?
-   Which product categories contribute the most order value?
-   How do warehouses compare in terms of order value and stock?
-   Which products need replenishment?
-   How are orders and order value changing month by month?
-   How do suppliers compare on lead time and delayed orders?

## Dashboard Preview

The Power BI dashboard summarizes the project using KPI cards and charts
for:

-   Total Orders
-   Total Order Value
-   Average Lead Time
-   Sum of Unit Cost
-   Total Quantity
-   Order Value by Category
-   Order Status
-   Order Quantity vs Reorder Level
-   Order Value by Product
-   Order Value by Warehouse
-   Stock Status by Product

> Save your dashboard screenshot as
> `dashboard/Supply_Chain_Dashboard.png` and keep the image path below.
> If you upload the editable Power BI report, add the `.pbix` file to
> the `powerbi/` folder as well.

## Dashboard Preview
![Supply Chain & Inventory Dashboard](<Supply Chain & Inventory DashBoard.png>)


## Dataset

**Cleaned file:** `data/supply_chain_inventory_cleaned.csv`

The dataset contains these columns:

  -----------------------------------------------------------------------
  Column                              Description
  ----------------------------------- -----------------------------------
  Order_ID                            Unique order identifier

  Order_Date                          Date the order was placed

  Product_ID                          Product identifier

  Product_Name                        Product name

  Category                            Product category

  Supplier                            Supplier name

  Warehouse                           Warehouse location

  Unit_Cost                           Cost per unit

  Order_Quantity                      Quantity ordered

  Stock_On_Hand                       Available stock

  Reorder_Level                       Stock level at which replenishment
                                      is required

  Lead_Time_Days                      Lead time in days

  Delivery_Date                       Delivery date

  Order_Status                        Delivered, In Transit, or Delayed

  Order_Value                         Unit Cost multiplied by Order
                                      Quantity

  Stock_Status                        Reorder Required or Stock
                                      Sufficient

  Delivery_Days_Calculated            Difference between delivery date
                                      and order date

  Order_Month                         Order month in YYYY-MM format
  -----------------------------------------------------------------------

### Key dataset figures

-   Records: **500**
-   Columns: **18**
-   Missing values in the cleaned CSV: **0**
-   Total order value: **8,583,188.10**
-   Total order quantity: **24,624**
-   Average lead time: **11.24 days**
-   Order status: **379 Delivered, 83 In Transit, 38 Delayed**
-   Products/stock records marked Reorder Required: **66**

*Figures above are calculated from the uploaded cleaned CSV.*

## Tools & Technologies

-   **Python:** Pandas, NumPy, Matplotlib
-   **SQL:** SQLite-compatible queries
-   **Power BI:** Dashboard and data visualization
-   **CSV:** Dataset storage

## Project Structure

``` text
Supply-Chain-Inventory-Analytics/
│
├── data/
│   ├── supply_chain_inventory.csv
│   └── supply_chain_inventory_cleaned.csv
│
├── python/
│   └── supply_chain_analysis.py
│
├── sql/
│   └── supply_chain_analysis.sql
│
├── dashboard/
│   └── Supply_Chain_Dashboard.png
│
├── powerbi/
│   └── Supply_Chain_Inventory_Dashboard.pbix
│
├── reports/
│   ├── category_analysis.csv
│   ├── warehouse_analysis.csv
│   └── supplier_analysis.csv
│
├── requirements.txt
└── README.md
```

Keep only the folders/files that you actually upload. The `.pbix` file
is optional for viewing the screenshot, but recommended if you want
others to open and interact with the Power BI report.

## Python Analysis

The Python script performs the following tasks:

1.  Reads the original supply chain CSV.
2.  Checks that the expected columns are present.
3.  Removes duplicate rows.
4.  Converts date and numeric columns to the correct data types.
5.  Creates `Order_Value` using `Unit_Cost × Order_Quantity`.
6.  Creates `Stock_Status` based on stock on hand and reorder level.
7.  Calculates delivery days and the order month.
8.  Exports the cleaned dataset.
9.  Creates category, warehouse, and supplier summary CSV reports.

### Run the Python script

Run these commands from the project root folder:

``` bash
pip install -r requirements.txt
python python/supply_chain_analysis.py
```

**Important:** The script expects the original input file at:

``` text
data/supply_chain_inventory.csv
```

The uploaded cleaned CSV is an output file, not the original input
expected by the current script. Add the original CSV with that exact
filename before running the script. If you do not have the original
file, update the input path in the Python script to use the cleaned CSV.

## SQL Analysis

The SQL file is compatible with SQLite. It creates a table named
`supply_chain_inventory` and includes queries for:

1.  Overall KPIs
2.  Order status distribution
3.  Category performance
4.  Warehouse stock and replenishment risk
5.  Supplier performance
6.  Products requiring reorder
7.  Monthly order value trend
8.  Delayed order details

Import `data/supply_chain_inventory_cleaned.csv` into a SQLite table
named `supply_chain_inventory` before running the analysis queries. The
CSV contains the calculated fields used by the SQL queries, including
`Order_Value`, `Stock_Status`, `Delivery_Days_Calculated`, and
`Order_Month`.

## Power BI Dashboard

The dashboard presents key supply chain and inventory metrics in one
report. It includes order, value, quantity, lead-time, category,
product, warehouse, status, and stock-level views.

For a complete GitHub project, upload both: - The dashboard screenshot
(`.png`) so visitors can preview it on GitHub. - The Power BI report
(`.pbix`) so users can open and interact with the dashboard.

## Requirements

Create a `requirements.txt` file containing:

``` text
pandas
numpy
matplotlib
```

`pathlib` is part of Python's standard library and does not need to be
installed separately.

## How to Use This Repository

1.  Download or clone this repository.
2.  Install the Python requirements.
3.  Place the original dataset in the `data/` folder using the filename
    expected by the script.
4.  Run the Python analysis.
5.  Import the cleaned CSV into SQLite and run the SQL queries.
6.  Open the `.pbix` file in Power BI Desktop to explore the dashboard.

## Project Outcome

This project demonstrates a practical analytics workflow: data cleaning,
calculated-column creation, exploratory analysis, SQL querying, KPI
reporting, and dashboard development. It can be used as a portfolio
project to demonstrate foundational data analytics skills.

------------------------------------------------------------------------

**Project:** Supply Chain & Inventory Analytics Dashboard\

