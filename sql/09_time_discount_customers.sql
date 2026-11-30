USE retail_db;

-- Q6: How did sales and profit grow year over year?
WITH yearly AS (
    SELECT
        order_year,
        ROUND(SUM(sales), 2)         AS total_sales,
        ROUND(SUM(profit), 2)        AS total_profit,
        COUNT(DISTINCT order_id)     AS total_orders,
        COUNT(DISTINCT customer_id)  AS total_customers
    FROM vw_sales
    GROUP BY order_year
)
SELECT
    order_year,
    total_sales,
    total_profit,
    total_orders,
    total_customers,
    ROUND(total_profit / total_sales * 100, 2) AS profit_margin_pct,
    ROUND((total_sales - LAG(total_sales) OVER (ORDER BY order_year))
          / LAG(total_sales) OVER (ORDER BY order_year) * 100, 2) AS sales_growth_pct
FROM yearly
ORDER BY order_year;

-- Q7: What are the monthly sales, profit and order counts?
SELECT
    DATE_FORMAT(order_date, '%Y-%m')   AS order_ym,
    ROUND(SUM(sales), 2)               AS total_sales,
    ROUND(SUM(profit), 2)              AS total_profit,
    SUM(quantity)                      AS total_quantity,
    COUNT(DISTINCT order_id)           AS total_orders
FROM vw_sales
GROUP BY order_ym
ORDER BY order_ym;

-- Q8: In which months did the business lose money overall?
SELECT
    DATE_FORMAT(order_date, '%Y-%m')   AS order_ym,
    ROUND(SUM(sales), 2)               AS total_sales,
    ROUND(SUM(profit), 2)              AS total_profit
FROM vw_sales
GROUP BY order_ym
HAVING SUM(profit) < 0
ORDER BY order_ym;

-- Q9: How does the discount level affect sales, profit and margin?
SELECT
    discount,
    COUNT(*)                                    AS total_records,
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    SUM(quantity)                               AS total_quantity,
    COUNT(DISTINCT order_id)                    AS total_orders,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct
FROM vw_sales
GROUP BY discount
ORDER BY discount;

-- Q10: How much is sold with heavy discounts (30%+) and what is its profit?
SELECT
    CASE WHEN discount >= 0.30 THEN 'Heavy (30%+)' ELSE 'Normal (<30%)' END AS discount_group,
    COUNT(*)                                                                AS total_records,
    ROUND(SUM(sales), 2)                                                    AS total_sales,
    ROUND(SUM(profit), 2)                                                   AS total_profit,
    ROUND(SUM(sales) / (SELECT SUM(sales) FROM vw_sales) * 100, 2)          AS sales_share_pct
FROM vw_sales
GROUP BY discount_group
ORDER BY discount_group;

-- Q11: Who are the top 10 most profitable customers?
SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    COUNT(DISTINCT order_id)                    AS total_orders,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct
FROM vw_sales
GROUP BY customer_id, customer_name
ORDER BY SUM(profit) DESC
LIMIT 10;

-- Q12: Who are the 10 least profitable customers (largest losses)?
SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    COUNT(DISTINCT order_id)                    AS total_orders,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct
FROM vw_sales
GROUP BY customer_id, customer_name
ORDER BY SUM(profit) ASC
LIMIT 10;