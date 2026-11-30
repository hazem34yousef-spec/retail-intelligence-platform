USE retail_db;

SELECT
    product_id,
    COUNT(DISTINCT product_name)                AS name_count,
    COUNT(DISTINCT category, sub_category)      AS category_count,
    MIN(product_name)                           AS name_a,
    MAX(product_name)                           AS name_b
FROM stg_superstore
GROUP BY product_id
HAVING COUNT(DISTINCT product_name, category, sub_category) > 1
ORDER BY product_id;

SELECT
    order_id,
    COUNT(DISTINCT order_date)                              AS order_dates,
    COUNT(DISTINCT ship_date)                               AS ship_dates,
    COUNT(DISTINCT ship_mode)                               AS ship_modes,
    COUNT(DISTINCT customer_id)                             AS customers,
    COUNT(DISTINCT city, state_province, postal_code)       AS locations
FROM stg_superstore
GROUP BY order_id
HAVING COUNT(DISTINCT order_date, ship_date, ship_mode, customer_id,
             city, state_province, postal_code) > 1
ORDER BY order_id;