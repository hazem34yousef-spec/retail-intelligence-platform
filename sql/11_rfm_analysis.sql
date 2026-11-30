USE retail_db;

-- Q13: What does each RFM segment look like (size, behavior, revenue, profit)?
SELECT
    segment,
    COUNT(*)                                                         AS total_customers,
    ROUND(AVG(recency), 2)                                           AS avg_recency,
    ROUND(AVG(frequency), 2)                                         AS avg_frequency,
    ROUND(AVG(monetary), 2)                                          AS avg_monetary,
    ROUND(SUM(monetary), 2)                                          AS total_revenue,
    ROUND(SUM(total_profit), 2)                                      AS total_profit,
    ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM vw_rfm), 2)         AS customer_pct,
    ROUND(SUM(monetary) * 100 / (SELECT SUM(monetary) FROM vw_rfm), 2) AS revenue_pct
FROM vw_rfm
GROUP BY segment
ORDER BY total_customers DESC;