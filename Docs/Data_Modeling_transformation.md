## Power Query Architecture & Data Cleaning Process

### 1. Query Organization (4 Core Groups)
To keep the ETL pipeline modular, scalable, and easy to audit, all Power Query tables were organized into dedicated folders:
* **`01_Raw_Data`:** Staging area holding all **23 raw source tables** untouched for lineage and reference.
* **`02_Dimensions`:** Clean, conformed dimension tables ready for star-schema modeling.
* **`03_Facts`:** Cleaned transactional and event-level fact tables.
* **`04_Support`:** Helper, lookup, or bridge tables that do not function as standard dimensions or facts (including security/RLS tables).
* **`Other`:** Reserved staging folder for future data sources or incremental tables.

---

### 2. Dimension Table Workflow
Every dimension table followed a consistent **3-step standardization process**:
1. **Collect:** Identify and group all raw tables belonging to a single business entity.
2. **Combine:** Merge related entity tables into a single master dimension while verifying table grain.
3. **Clean:** Standardize naming conventions, enforce data types, and resolve nulls or formatting issues.

---

### 3. Dimension Summaries

#### `dim_customers`
* **Source Consolidation:** Merged **4 raw tables** (`customer_contacts`, `user_details`, `address`, and `cities`) into a unified `dim_customers` table.
* **Grain Control:** Carefully validated primary/foreign keys before each merge to ensure one unique record per customer without row duplication.
* **Naming & Schema Standardization:** Standardized conflicting entity terminology by adopting **`customers`** over `user` across all fields, and converted all column headers to clean **`snake_case`**.

#### `dim_products`
* **Source Consolidation:** Merged the raw `product` and `subcategory` tables to bring product attributes and category hierarchies into a single dimension.
* **Surrogate Key Creation:** Generated a clean **`surrogate_key`** to serve as the primary key for reliable star-schema joins with fact tables.

#### `dim_order_flag` (Junk Dimension)
* **Attribute Separation:** Extracted low-cardinality order flags and status indicators from `fact_sales` into a dedicated `dim_order_flag` dimension table.
* **Model Optimization:** Kept `fact_sales` lean and fast by moving descriptive flag attributes out of the transactional fact table.

#### `dim_campaign`
* **Attribute Separation:** Split the raw `campaign` table into descriptive metadata (`dim_campaign`) and transactional spending metrics (`fact_campaign_spending`) to prevent repeating campaign attributes across daily/monthly spend rows.

---

### 4. Fact & Support Table Construction

#### `fact_sales`
* **Multi-Year Header Consolidation:** Appended `orders_2025` and `orders_2026` into a unified order-header table (at the **order-level grain**, similar to an e-commerce order summary header).
* **Line-Item Grain Alignment:** Merged the appended order-header table with `order_line` (which holds granular **order-item level** details) to create `fact_sales`, ensuring every line item carries its corresponding order date, customer, and status context without duplicating header metrics.

#### `fact_order_process` (Accumulating Snapshot Fact Table)
* **End-to-End Milestone Consolidation:** Centralized all order lifecycle timestamps into one table keyed by `order_id` and `customer_id`, combining `order_date` (from `orders`), `shipment_date` and `delivery_date` (from `shipment`), `invoice_date` (from `invoice`), and `payment_date` (from `payment`) to measure warehouse processing, transit, and billing turnaround times in one place.

#### `fact_inventory`
* **Structure Normalization:** Transformed the raw `inventory` table by applying an **Unpivot** operation on wide time/attribute columns, converting them into a clean, tall tabular structure ready for star-schema slicing and time-intelligence analysis.

#### `fact_campaign_spending`
* **Transactional Grain:** Extracted daily/periodic campaign spend, impressions, and click metrics from the raw campaign source into a dedicated transactional fact table linked to `dim_campaign` and `dim_date`.

#### `fact_sales_target`
* **Target Benchmarking:** Cleaned and standardized the raw `sales_target` table into `fact_sales_target` to enable direct actual-vs-target variance and target attainment tracking across time periods and business segments.

#### `fact_promotion_coverage` (Factless Fact / Bridge Table)
* **Promotional Mapping:** Built a **factless fact table** (containing only foreign keys—`campaign_key` and `product_key`—with no numeric measures) to track which specific products were promoted under each marketing campaign, enabling cross-filtering between campaign spend and promoted product sales.

#### `security` (`04_Support`)
* **Access Governance:** Added a dedicated `security` table in the `04_Support` group to support Row-Level Security (RLS) filtering and region/role-based data access control in Power BI.
