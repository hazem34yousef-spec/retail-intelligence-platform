USE retail_db;

CREATE OR REPLACE VIEW vw_rfm AS
WITH snapshot AS (
    -- Analysis date = the day after the last order in the data
    SELECT DATE_ADD(MAX(order_date), INTERVAL 1 DAY) AS snapshot_date
    FROM orders
),
base AS (
    SELECT
        v.customer_id,
        DATEDIFF(s.snapshot_date, MAX(v.order_date))  AS recency,
        COUNT(DISTINCT v.order_id)                    AS frequency,
        SUM(v.sales)                                  AS monetary,
        SUM(v.profit)                                 AS total_profit
    FROM vw_sales AS v
    CROSS JOIN snapshot AS s
    GROUP BY v.customer_id, s.snapshot_date
),
scored AS (
    SELECT
        base.*,
        CAST(6 - CEIL(CUME_DIST() OVER (ORDER BY recency)   * 5) AS SIGNED) AS r_score,
        CAST(    CEIL(CUME_DIST() OVER (ORDER BY frequency) * 5) AS SIGNED) AS f_score,
        CAST(    CEIL(CUME_DIST() OVER (ORDER BY monetary)  * 5) AS SIGNED) AS m_score
    FROM base
)
SELECT
    customer_id, recency, frequency, monetary, total_profit,
    r_score, f_score, m_score,
    CASE
        WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
        WHEN r_score <= 2 AND f_score >= 4 AND m_score >= 4 THEN 'Can''t Lose Them'
        WHEN r_score <= 2 AND f_score >= 3                  THEN 'At Risk'
        WHEN r_score >= 3 AND f_score >= 4                  THEN 'Loyal Customers'
        WHEN r_score >= 4 AND f_score BETWEEN 2 AND 3       THEN 'Potential Loyalists'
        WHEN r_score = 5  AND f_score = 1                   THEN 'Recent Low-Frequency'
        WHEN r_score = 4  AND f_score <= 2                  THEN 'Promising'
        WHEN r_score <= 2 AND f_score <= 2                  THEN 'Hibernating'
        ELSE 'Others'
    END AS segment
FROM scored;

-- Check: should return 804 customers, total sales 2326534.35, total profit 292296.81
SELECT COUNT(*) AS customers,
       ROUND(SUM(monetary), 2)     AS total_sales,
       ROUND(SUM(total_profit), 2) AS total_profit
FROM vw_rfm;