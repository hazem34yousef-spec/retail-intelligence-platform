USE retail_db;

INSERT INTO customers (customer_id, customer_name, segment)
SELECT DISTINCT customer_id, customer_name, segment
FROM stg_superstore;

INSERT INTO products (product_id, product_name, category, sub_category)
SELECT DISTINCT product_id, product_name, category, sub_category
FROM stg_superstore;

INSERT INTO orders (order_id, customer_id, order_date, ship_date, ship_mode,
                    country_region, state_province, city, postal_code, region)
SELECT DISTINCT order_id, customer_id, order_date, ship_date, ship_mode,
                country_region, state_province, city, postal_code, region
FROM stg_superstore;

INSERT INTO order_items (row_id, order_key, product_key, sales, quantity, discount, profit)
SELECT s.row_id, o.order_key, p.product_key, s.sales, s.quantity, s.discount, s.profit
FROM stg_superstore AS s
JOIN orders   AS o ON  o.order_id       = s.order_id
                   AND o.customer_id    = s.customer_id
                   AND o.order_date     = s.order_date
                   AND o.ship_date      = s.ship_date
                   AND o.ship_mode      = s.ship_mode
                   AND o.country_region = s.country_region
                   AND o.state_province = s.state_province
                   AND o.city           = s.city
                   AND o.postal_code    = s.postal_code
                   AND o.region         = s.region
JOIN products AS p ON  p.product_id     = s.product_id
                   AND p.product_name   = s.product_name;

SELECT
    (SELECT COUNT(*)                 FROM customers)   AS customers,
    (SELECT COUNT(*)                 FROM products)    AS products,
    (SELECT COUNT(*)                 FROM orders)      AS order_records,
    (SELECT COUNT(DISTINCT order_id) FROM orders)      AS distinct_order_ids,
    (SELECT COUNT(*)                 FROM order_items) AS order_items,
    (SELECT ROUND(SUM(sales), 2)     FROM order_items) AS total_sales,
    (SELECT ROUND(SUM(profit), 2)    FROM order_items) AS total_profit;