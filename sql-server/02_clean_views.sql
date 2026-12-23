/* SQL Server, step 2: clean the data with views.
   The raw table is never changed, so you can always go back and check it. */
USE InventoryDemo;
GO
CREATE OR ALTER VIEW dbo.vw_inventory_checked AS
WITH no_duplicates AS (
    SELECT DISTINCT order_id, order_date, product_id, availability, demand
    FROM dbo.inventory_raw
),
typed AS (
    SELECT
        TRY_CONVERT(int, r.order_id)                                 AS order_id,
        TRY_CONVERT(date, r.order_date, 105)                         AS order_date,   -- 105 = dd-mm-yyyy
        COALESCE(m.new_product_id,
                 TRY_CONVERT(int, NULLIF(TRIM(r.product_id), '')))   AS product_id,
        TRY_CONVERT(int, NULLIF(TRIM(r.availability), ''))           AS availability,
        TRY_CONVERT(int, NULLIF(TRIM(r.demand), ''))                 AS demand
    FROM no_duplicates AS r
    LEFT JOIN dbo.product_id_map AS m
        ON m.old_product_id = TRY_CONVERT(int, NULLIF(TRIM(r.product_id), ''))
)
SELECT *,
    CASE
        WHEN product_id IS NULL                       THEN 'Missing product ID'
        WHEN order_date IS NULL                       THEN 'Invalid date'
        WHEN demand IS NULL OR demand < 0             THEN 'Invalid demand'
        WHEN availability IS NULL OR availability < 0 THEN 'Invalid availability'
    END AS issue
FROM typed;
GO
CREATE OR ALTER VIEW dbo.vw_inventory_clean AS
SELECT
    c.order_id,
    c.order_date,
    c.product_id,
    TRIM(p.product_name) AS product_name,
    p.unit_price,
    c.availability,
    c.demand,
    CASE WHEN c.demand > c.availability THEN c.demand - c.availability ELSE 0 END AS units_short,
    CASE WHEN c.availability > c.demand THEN c.availability - c.demand ELSE 0 END AS units_surplus
FROM dbo.vw_inventory_checked AS c
LEFT JOIN dbo.products AS p ON p.product_id = c.product_id
WHERE c.issue IS NULL;
