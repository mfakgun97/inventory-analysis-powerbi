/* SQL Server, step 3: compare these answers with the Power BI report. */
USE InventoryDemo;
GO
SELECT
    (SELECT COUNT(*) FROM dbo.inventory_raw)                          AS raw_rows,
    (SELECT COUNT(*) FROM dbo.inventory_raw)
      - (SELECT COUNT(*) FROM dbo.vw_inventory_checked)               AS duplicate_rows,
    (SELECT COUNT(*) FROM dbo.vw_inventory_checked WHERE issue IS NOT NULL) AS rejected_rows,
    (SELECT COUNT(*) FROM dbo.vw_inventory_clean)                     AS clean_rows;

SELECT issue, COUNT(*) AS number_of_rows
FROM dbo.vw_inventory_checked
WHERE issue IS NOT NULL
GROUP BY issue;

SELECT
    COUNT(DISTINCT order_date)                                        AS active_days,
    SUM(demand)                                                       AS total_demand,
    SUM(availability)                                                 AS total_availability,
    SUM(units_short)                                                  AS units_short,
    SUM(units_short * unit_price)                                     AS missed_sales_value,
    CAST(SUM(demand) AS decimal(12, 2)) / COUNT(DISTINCT order_date)  AS avg_demand_per_active_day
FROM dbo.vw_inventory_clean;

-- Should return no rows: orders for a product that isn't in the product list
SELECT * FROM dbo.vw_inventory_clean WHERE product_name IS NULL;
