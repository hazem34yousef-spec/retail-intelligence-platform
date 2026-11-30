USE retail_db;

DROP TABLE IF EXISTS stg_superstore;

CREATE TABLE stg_superstore (
    row_id          INT,
    order_id        VARCHAR(30),
    order_date      DATE,
    ship_date       DATE,
    ship_mode       VARCHAR(30),
    customer_id     VARCHAR(20),
    customer_name   VARCHAR(100),
    segment         VARCHAR(30),
    country_region  VARCHAR(50),
    city            VARCHAR(100),
    state_province  VARCHAR(100),
    postal_code     VARCHAR(20),
    region          VARCHAR(20),
    product_id      VARCHAR(30),
    category        VARCHAR(30),
    sub_category    VARCHAR(30),
    product_name    VARCHAR(255),
    sales           DECIMAL(12,4),
    quantity        INT,
    discount        DECIMAL(4,2),
    profit          DECIMAL(12,4)
);

DESCRIBE stg_superstore;

