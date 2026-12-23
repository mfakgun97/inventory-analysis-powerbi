-- MySQL, step 3: compare these answers with the Power BI report.
USE inventory_demo;

SELECT
    (SELECT COUNT(*) FROM inventory_raw)                                    AS raw_rows,
    (SELECT COUNT(*) FROM inventory_raw)
      - (SELECT COUNT(*) FROM vw_inventory_checked)                         AS duplicate_rows,
    (SELECT COUNT(*) FROM vw_inventory_checked WHERE issue IS NOT NULL)     AS rejected_rows,
    (SELECT COUNT(*) FROM vw_inventory_clean)                               AS clean_rows;

SELECT issue, COUNT(*) AS number_of_rows
FROM vw_inventory_checked
WHERE issue IS NOT NULL
GROUP BY issue;

SELECT
    COUNT(DISTINCT order_date)                AS active_days,
    SUM(demand)                               AS total_demand,
    SUM(availability)                         AS total_availability,
    SUM(units_short)                          AS units_short,
    SUM(units_short * unit_price)             AS missed_sales_value,
    SUM(demand) / COUNT(DISTINCT order_date)  AS avg_demand_per_active_day
FROM vw_inventory_clean;

-- Should return no rows: orders for a product that isn't in the product list
SELECT * FROM vw_inventory_clean WHERE product_name IS NULL;
