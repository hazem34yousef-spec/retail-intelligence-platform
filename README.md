# Retail Intelligence Platform

End-to-end retail analytics on the Superstore dataset: data cleaning and EDA in **Python**, a normalized **MySQL** database with analytical queries, and an interactive **Power BI** dashboard, all built to answer one question: **where does the business make money, and where does it lose it?**

![Executive Overview](images/dashboard_executive_overview.png)

## Business Questions

1. How are sales, profit and orders performing over time?
2. Which categories, sub-categories, regions and states make or lose money?
3. How do discounts affect profitability?
4. Who are the most valuable customers, and which valuable customers are at risk of leaving?

## Key Results

| KPI | Value |
|---|---|
| Total Sales | $2,326,534 |
| Total Profit | $292,297 |
| Profit Margin | 12.56% |
| Orders | 5,111 |
| Customers | 804 |
| Average Order Value | $455.20 |
| Average Discount | 15.54% |

| Year | Sales | Profit | Margin | Sales Growth |
|---|---|---|---|---|
| 2023 | $494,040 | $51,684 | 10.46% | |
| 2024 | $472,993 | $62,021 | 13.11% | -4.26% |
| 2025 | $613,934 | $82,665 | 13.46% | +29.80% |
| 2026 | $745,568 | $95,926 | 12.87% | +21.44% |

## Key Insights

**1. Heavy discounts are where the money is lost.**
Records sold with a discount of 30% or more are 13.9% of all records and 15.7% of sales, but they lose **$136,021**, equal to about 46.5% of the total net profit. Their margin is -37.3%, against +21.8% for everything else. Records with no discount have a 29.6% margin. All 301 records with an 80% discount are in Office Supplies, and Office Supplies at 70-80% discount lost about $47.2K.

![Products and Discounts](images/dashboard_products_discounts.png)

**2. Furniture grows sales but barely makes profit.**
Furniture has $754,748 in sales but only $19,730 profit (2.61% margin), against about 17% for Technology and Office Supplies. Three sub-categories lose money: **Tables (-$17,753)**, **Bookcases (-$3,632)** and **Supplies (-$1,171)**. Copiers is the most profitable sub-category ($56,094 profit, 37.2% margin).

**3. Central region and a few states drag profit down.**
West has the best margin (14.98%) and Central the worst (7.92%). The biggest losses are in Texas (-$25,729), Ohio (-$16,971), Pennsylvania (-$15,560) and Illinois (-$12,608), while California ($76,381) and New York ($74,039) lead.

**4. A small group of customers carries a large part of the profit.**
Using RFM segmentation (9 segments):

| Segment | Customers | Share of profit | Note |
|---|---|---|---|
| Champions | 113 (14.1%) | 25.1% | Recent, frequent, high spend |
| Can't Lose Them | 61 (7.6%) | 21.0% | Highest profit per customer, about 200 days since last order |
| At Risk | 147 (18.3%) | 15.6% | About 247 days since last order |
| Hibernating | 115 (14.3%) | 2.4% | Lowest priority |

*Can't Lose Them* and *At Risk* together are 208 customers (26%) and about 36.5% of total profit, and they have not ordered for roughly 200 to 250 days.

![Customers and RFM](images/dashboard_customers_rfm.png)

## Recommendations

These are based on descriptive patterns in the data. They show where to look first, not proven causes.

1. **Review the discount policy.** Add an approval step for discounts of 30% or more, and start with the 70-80% discounts in Office Supplies.
2. **Investigate Furniture pricing and costs**, starting with Tables and Bookcases.
3. **Investigate Central region and the loss-making states** (Texas, Ohio, Pennsylvania, Illinois): discount level and product mix are the first things to check.
4. **Run a win-back campaign** for *Can't Lose Them* and *At Risk* customers, and a loyalty program for *Champions*.

## Tech Stack

| Layer | Tools |
|---|---|
| Data cleaning and EDA | Python, Pandas, NumPy, Matplotlib (Google Colab) |
| Database | MySQL 8+ (window functions, CTEs, views) |
| Dashboard | Power BI Desktop, DAX |

## Project Structure

```
retail-intelligence-platform/
├── README.md
├── data/
│   ├── superstore_clean.csv        # cleaned data (10,194 rows)
│   └── rfm_segments.csv            # RFM output (804 customers)
├── notebooks/
│   └── 01_ecommerce_analysis.ipynb # cleaning, EDA, RFM
├── sql/
│   ├── 01_create_staging.sql
│   ├── 02_load_data.sql
│   ├── 03_key_checks.sql
│   ├── 04_anomaly_checks.sql
│   ├── 05_create_schema.sql
│   ├── 06_populate_tables.sql
│   ├── 07_create_view.sql
│   ├── 08_basic_analysis.sql
│   ├── 09_time_discount_customers.sql
│   ├── 10_create_rfm_view.sql
│   └── 11_rfm_analysis.sql
├── dashboards/
│   └── retail-dashboard.pbix
└── images/
```

## Database Design

Raw data is loaded into a staging table, then split into four tables with primary and foreign keys:

| Table | Rows | Purpose |
|---|---|---|
| `customers` | 804 | One row per customer |
| `products` | 1,894 | One row per product (ID + name) |
| `orders` | 5,119 | One row per order record |
| `order_items` | 10,194 | Sales lines (sales, quantity, discount, profit) |

Two views sit on top: `vw_sales` (all tables joined, used by Power BI) and `vw_rfm` (RFM scores and segments for each customer).

```mermaid
erDiagram
    customers ||--o{ orders : places
    orders ||--|{ order_items : contains
    products ||--o{ order_items : "appears in"

    customers {
        varchar customer_id PK
        varchar customer_name
        varchar segment
    }
    products {
        int product_key PK
        varchar product_id
        varchar product_name
        varchar category
        varchar sub_category
    }
    orders {
        int order_key PK
        varchar order_id
        varchar customer_id FK
        date order_date
        date ship_date
        varchar ship_mode
        varchar country_region
        varchar state_province
        varchar city
        varchar postal_code
        varchar region
    }
    order_items {
        int row_id PK
        int order_key FK
        int product_key FK
        decimal sales
        int quantity
        decimal discount
        decimal profit
    }
```

## Data Quality Notes and Limitations

- **The dataset is a public sample with synthetic dates** (2023-2026). All records are kept and analyzed on one basis.
- **32 product IDs are used for two different products.** Merging them would assign sales to the wrong product, so each (ID, name) pair is its own product with a surrogate `product_key`.
- **4 order IDs have inconsistent data** (two orders appear with 4 different customers, two with 2 different shipping locations). Each combination is stored as its own order record, so `orders` has 5,119 rows but 5,111 distinct order IDs. **Always count orders with `COUNT(DISTINCT order_id)`.**
- **200 records (2%) are from Canada** and are kept in the analysis.
- **RFM scores** use percentile ranks (1 to 5). Customers with equal values get equal scores. The segment rules are custom, not a universal standard. The Python and SQL versions return identical results.
- Findings are descriptive. For example, heavy discounts are associated with losses, but this analysis does not prove that removing them would increase profit.

## How to Reproduce

**1. Python (Google Colab)**
Upload `sample_-_superstore.xls` (the Superstore dataset), open `notebooks/01_ecommerce_analysis.ipynb`, and run all cells. It exports `superstore_clean.csv` and `rfm_segments.csv`.

**2. MySQL**
Run the scripts in `sql/` in order (01 to 11). In `02_load_data.sql`, change the file path to the folder allowed by your server (check it with `SHOW VARIABLES LIKE 'secure_file_priv';`) and copy `superstore_clean.csv` there.

**3. Power BI**
Open `dashboards/retail-dashboard.pbix`. The report is connected to a local MySQL server (`localhost`, database `retail_db`), so to refresh it you need the database from step 2. Power BI's MySQL connector needs Oracle MySQL Connector/NET 8.0.x (64-bit) installed.

## Author

**Hazem Yousef** · [GitHub](https://github.com/hazem34yousef-spec) · [LinkedIn](https://www.linkedin.com/in/hazem-yoseff/)
