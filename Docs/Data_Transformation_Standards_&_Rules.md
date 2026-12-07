## Data Transformation Standards & Rules

To keep the Power Query pipeline and data model clean, consistent, and easy to maintain, the following standards were defined up front and applied across every table:

* **Naming Convention:** Standardized all table names and column headers using **`snake_case`** (e.g., `customer_name`, `order_date`).
* **Table Prefixes:** Used clear structural prefixes to separate table roles—**`dim_`** for dimension tables (e.g., `dim_customers`, `dim_products`) and **`fact_`** for fact tables (e.g., `fact_sales`, `fact_order_process`).
* **Key Suffixes:** Appended **`_key`** to all primary and foreign surrogate keys (e.g., `product_key`, `campaign_key`) to make star-schema relationships immediately recognizable.
* **Text Value Formatting:** Applied **Capitalize Each Word** (Proper Case) across categorical and descriptive text values (e.g., customer names, regions, product categories) for clean, presentation-ready visuals in Power BI.
