USE retail_db;

SELECT
    COUNT(DISTINCT customer_id)                                                      AS customers,
    COUNT(DISTINCT customer_id, customer_name, segment)                              AS customer_variants,
    COUNT(DISTINCT product_id)                                                       AS products,
    COUNT(DISTINCT product_id, product_name, category, sub_category)                 AS product_variants,
    COUNT(DISTINCT order_id)                                                         AS orders,
    COUNT(DISTINCT order_id, order_date, ship_date, ship_mode, customer_id,
                   city, state_province, postal_code)                                AS order_variants,
    COUNT(DISTINCT row_id)                                                           AS unique_row_ids
FROM stg_superstore;

SELECT country_region, COUNT(*) AS records,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM stg_superstore
GROUP BY country_region;