USE retail_db;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id    VARCHAR(20)  NOT NULL,
    customer_name  VARCHAR(100) NOT NULL,
    segment        VARCHAR(30)  NOT NULL,
    PRIMARY KEY (customer_id)
) ENGINE=InnoDB;

CREATE TABLE products (
    product_key    INT          NOT NULL AUTO_INCREMENT,
    product_id     VARCHAR(30)  NOT NULL,
    product_name   VARCHAR(255) NOT NULL,
    category       VARCHAR(30)  NOT NULL,
    sub_category   VARCHAR(30)  NOT NULL,
    PRIMARY KEY (product_key),
    UNIQUE KEY uq_product (product_id, product_name)
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_key       INT          NOT NULL AUTO_INCREMENT,
    order_id        VARCHAR(30)  NOT NULL,
    customer_id     VARCHAR(20)  NOT NULL,
    order_date      DATE         NOT NULL,
    ship_date       DATE         NOT NULL,
    ship_mode       VARCHAR(30)  NOT NULL,
    country_region  VARCHAR(50)  NOT NULL,
    state_province  VARCHAR(100) NOT NULL,
    city            VARCHAR(100) NOT NULL,
    postal_code     VARCHAR(20)  NOT NULL,
    region          VARCHAR(20)  NOT NULL,
    PRIMARY KEY (order_key),
    KEY idx_orders_order_id (order_id),
    KEY idx_orders_customer (customer_id),
    KEY idx_orders_date (order_date),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
) ENGINE=InnoDB;

CREATE TABLE order_items (
    row_id        INT            NOT NULL,
    order_key     INT            NOT NULL,
    product_key   INT            NOT NULL,
    sales         DECIMAL(12,4)  NOT NULL,
    quantity      INT            NOT NULL,
    discount      DECIMAL(4,2)   NOT NULL,
    profit        DECIMAL(12,4)  NOT NULL,
    PRIMARY KEY (row_id),
    KEY idx_items_order (order_key),
    KEY idx_items_product (product_key),
    CONSTRAINT fk_items_order   FOREIGN KEY (order_key)   REFERENCES orders (order_key),
    CONSTRAINT fk_items_product FOREIGN KEY (product_key) REFERENCES products (product_key)
) ENGINE=InnoDB;