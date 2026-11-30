USE retail_db;

-- Q1: What are the overall business KPIs?
SELECT
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    COUNT(DISTINCT order_id)                    AS total_orders,
    COUNT(DISTINCT customer_id)                 AS total_customers,
    SUM(quantity)                               AS total_quantity,
    ROUND(AVG(discount) * 100, 2)               AS avg_discount_pct,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct,
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM vw_sales;

-- Q2: Which category generates the most sales, profit and the best margin?
SELECT
    category,
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    SUM(quantity)                               AS total_quantity,
    COUNT(DISTINCT order_id)                    AS total_orders,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct
FROM vw_sales
GROUP BY category
ORDER BY total_profit DESC;

-- Q3: Which sub-categories are the most and least profitable?
SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    SUM(quantity)                               AS total_quantity,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct
FROM vw_sales
GROUP BY category, sub_category
ORDER BY total_profit;

-- Q4: Which region performs best in sales, profit and margin?
SELECT
    region,
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    SUM(quantity)                               AS total_quantity,
    COUNT(DISTINCT order_id)                    AS total_orders,
    COUNT(DISTINCT customer_id)                 AS total_customers,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct
FROM vw_sales
GROUP BY region
ORDER BY total_profit DESC;

-- Q5a: Which 5 states generate the most profit?
SELECT
    state_province,
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct
FROM vw_sales
GROUP BY state_province
ORDER BY total_profit DESC
LIMIT 5;

-- Q5b: Which 5 states lose the most money?
SELECT
    state_province,
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct
FROM vw_sales
GROUP BY state_province
ORDER BY total_profit ASC
LIMIT 5;