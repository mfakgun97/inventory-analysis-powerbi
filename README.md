# Inventory Analysis - Power BI

Power BI report about stock and demand in a shop. It shows which products run short and how much sales are missed because of it.

This project is based on the inventory project from a Udemy Power BI course, with some extra pages and data cleaning. The data is made up.

![Stock overview](images/1_overview.png)

## Tools

- Power BI (Power Query, DAX)
- SQL (MySQL, SQL Server)

## Pages

1. Stock overview
2. Missed sales
3. Restock priority
4. Data quality

![Missed sales](images/2_missed_sales.png)
![Restock priority](images/3_restock.png)
![Data quality](images/4_data_quality.png)

## Data cleaning in Power Query

- removed duplicate rows
- removed rows with a missing product ID, wrong demand or negative stock
- replaced old product IDs with the new ones
- 2,457 rows before cleaning, 2,399 after

The code is in the `power-query` folder.

## Results

- 90.3% of the demand could be delivered
- 8,033 units were short, worth about $1.09 million
- the webcam has the lowest stock level compared to demand in the last 90 days

## Difference from the course

The course report divides by all days in the calendar to get the daily average. Here only days with orders are counted, because the other way makes the average too low.

## How to open

1. Download the project to `C:\inventory-analysis-powerbi`
2. Open `report/InventoryAnalysis.pbip` in Power BI Desktop
3. Click Refresh

If you use another folder, change the `DataFolder` parameter in Power Query.

Note: only the MySQL scripts are tested, not the SQL Server ones.
