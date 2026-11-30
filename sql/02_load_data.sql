USE retail_db;

TRUNCATE TABLE stg_superstore;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 26.10/Uploads/superstore_clean.csv'
INTO TABLE stg_superstore
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

SELECT
    COUNT(*)                    AS total_rows,
    COUNT(DISTINCT order_id)    AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(sales), 2)        AS total_sales,
    ROUND(SUM(profit), 2)       AS total_profit
FROM stg_superstore;