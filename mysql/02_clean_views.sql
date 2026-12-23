-- MySQL, step 2: the same cleaning rules as the SQL Server version.
-- MySQL has no TRY_CONVERT, so a pattern check decides if a text is a number.
USE inventory_demo;

CREATE OR REPLACE VIEW vw_inventory_checked AS
WITH no_duplicates AS (
    SELECT DISTINCT order_id, order_date, product_id, availability, demand
    FROM inventory_raw
),
typed AS (
    SELECT
        CAST(r.order_id AS SIGNED)                                   AS order_id,
        CASE WHEN r.order_date REGEXP '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'
             THEN STR_TO_DATE(r.order_date, '%d-%m-%Y') END          AS order_date,
        COALESCE(m.new_product_id,
            CASE WHEN TRIM(r.product_id) REGEXP '^[0-9]+$'
                 THEN CAST(TRIM(r.product_id) AS SIGNED) END)        AS product_id,
        CASE WHEN TRIM(r.availability) REGEXP '^-?[0-9]+$'
             THEN CAST(TRIM(r.availability) AS SIGNED) END           AS availability,
        CASE WHEN TRIM(r.demand) REGEXP '^-?[0-9]+$'
             THEN CAST(TRIM(r.demand) AS SIGNED) END                 AS demand
    FROM no_duplicates AS r
    LEFT JOIN product_id_map AS m
        ON CAST(m.old_product_id AS CHAR) = TRIM(r.product_id)
)
SELECT typed.*,
    CASE
        WHEN product_id IS NULL                       THEN 'Missing product ID'
        WHEN order_date IS NULL                       THEN 'Invalid date'
        WHEN demand IS NULL OR demand < 0             THEN 'Invalid demand'
        WHEN availability IS NULL OR availability < 0 THEN 'Invalid availability'
    END AS issue
FROM typed;

CREATE OR REPLACE VIEW vw_inventory_clean AS
SELECT
    c.order_id,
    c.order_date,
    c.product_id,
    TRIM(p.product_name)                    AS product_name,
    p.unit_price,
    c.availability,
    c.demand,
    GREATEST(c.demand - c.availability, 0)  AS units_short,
    GREATEST(c.availability - c.demand, 0)  AS units_surplus
FROM vw_inventory_checked AS c
LEFT JOIN products AS p ON p.product_id = c.product_id
WHERE c.issue IS NULL;
