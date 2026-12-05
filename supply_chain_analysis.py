"""
Supply Chain & Inventory Analytics
Run from the project root:
    pip install -r requirements.txt
    python python/supply_chain_analysis.py

Input:  data/supply_chain_inventory.csv
Output: data/supply_chain_inventory_cleaned.csv
        reports/*.csv and dashboard/*.png
"""
from pathlib import Path
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
INPUT = ROOT / "data" / "supply_chain_inventory.csv"
DATA_OUT = ROOT / "data" / "supply_chain_inventory_cleaned.csv"
REPORTS = ROOT / "reports"
DASH = ROOT / "dashboard"

def main():
    if not INPUT.exists():
        raise FileNotFoundError(f"Place the original CSV at: {INPUT}")
    df = pd.read_csv(INPUT)
    required = ["Order_ID","Order_Date","Product_ID","Product_Name","Category",
                "Supplier","Warehouse","Unit_Cost","Order_Quantity","Stock_On_Hand",
                "Reorder_Level","Lead_Time_Days","Delivery_Date","Order_Status"]
    missing = [c for c in required if c not in df.columns]
    if missing:
        raise ValueError(f"Missing expected columns: {missing}")
    df = df.drop_duplicates().copy()
    for c in ["Order_Date","Delivery_Date"]:
        df[c] = pd.to_datetime(df[c], errors="coerce")
    for c in ["Unit_Cost","Order_Quantity","Stock_On_Hand","Reorder_Level","Lead_Time_Days"]:
        df[c] = pd.to_numeric(df[c], errors="coerce")
    df["Order_Value"] = (df["Unit_Cost"] * df["Order_Quantity"]).round(2)
    df["Stock_Status"] = np.where(df["Stock_On_Hand"] < df["Reorder_Level"],
                                  "Reorder Required", "Stock Sufficient")
    df["Delivery_Days_Calculated"] = (df["Delivery_Date"] - df["Order_Date"]).dt.days
    df["Order_Month"] = df["Order_Date"].dt.to_period("M").astype(str)
    DATA_OUT.parent.mkdir(parents=True, exist_ok=True)
    REPORTS.mkdir(parents=True, exist_ok=True)
    DASH.mkdir(parents=True, exist_ok=True)
    df.to_csv(DATA_OUT, index=False, date_format="%Y-%m-%d")
    df.groupby("Category").agg(Orders=("Order_ID","count"),
        Quantity=("Order_Quantity","sum"), Order_Value=("Order_Value","sum"),
        Avg_Lead_Time=("Lead_Time_Days","mean")).to_csv(REPORTS/"category_analysis.csv")
    df.groupby("Warehouse").agg(Orders=("Order_ID","count"),
        Stock=("Stock_On_Hand","sum")).to_csv(REPORTS/"warehouse_analysis.csv")
    df.groupby("Supplier").agg(Orders=("Order_ID","count"),
        Order_Value=("Order_Value","sum"), Avg_Lead_Time=("Lead_Time_Days","mean")).to_csv(REPORTS/"supplier_analysis.csv")
    print("Rows:", len(df))
    print("Total order value:", round(df["Order_Value"].sum(), 2))
    print("Delayed orders:", int((df["Order_Status"]=="Delayed").sum()))
    print("Reorder required:", int((df["Stock_Status"]=="Reorder Required").sum()))
    print("Cleaned dataset saved to:", DATA_OUT)

if __name__ == "__main__":
    main()
