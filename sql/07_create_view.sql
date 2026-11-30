USE retail_db;

CREATE OR REPLACE VIEW vw_sales AS
SELECT
    i.row_id,
    o.order_key,
    o.order_id,
    o.order_date,
    o.ship_date,
    o.ship_mode,
    YEAR(o.order_date)   AS order_year,
    MONTH(o.order_date)  AS order_month,
    c.customer_id,
    c.customer_name,
    c.segment,
    o.country_region,
    o.region,
    o.state_province,
    o.city,
    o.postal_code,
    p.product_key,
    p.product_id,
    p.product_name,
    p.category,
    p.sub_category,
    i.sales,
    i.quantity,
    i.discount,
    i.profit
FROM order_items AS i
JOIN orders      AS o ON o.order_key   = i.order_key
JOIN customers   AS c ON c.customer_id = o.customer_id
JOIN products    AS p ON p.product_key = i.product_key;

SELECT COUNT(*) AS rows_in_view, ROUND(SUM(sales), 2) AS total_sales
FROM vw_sales;