# Retail & B2B Wholesale Distribution – Business Analysis

> **Domain & Audience:** End-to-end commercial analytics in the **Retail & B2B Wholesale Distribution** domain, built to help **Sales Leaders, Marketing Managers, Supply Chain Planners, and Business Executives** optimize ad spend, pricing, stock levels, and regional delivery performance.

---

## 1. Executive Summary & Business Problem

In this project, I analyzed multi-year B2B sales, marketing campaigns, inventory records, and fulfillment timelines across 2025 and 2026 using Excel, SQL, and Power BI. Starting from raw data cleaning and exploratory data analysis (EDA), I built an interactive two-page Power BI dashboard and ran targeted SQL queries to uncover why revenue shifts across regions and categories, how promotional spend impacts sales, and where inventory or shipping bottlenecks hurt profitability.

**Business Problem Statement:**
> *"How can a retail and B2B wholesale business improve revenue target achievement and gross profitability by analysing promotional spending, discounting strategies, inventory levels, and order fulfilment efficiency across product categories, sales channels, and customer regions?"*

---

## 2. Data Model

<img width="1540" height="887" alt="image" src="https://github.com/user-attachments/assets/07d56090-2b56-4513-b9a9-d2d13f3a549c" />


> **Data Model Note:** While I learned the foundational star-schema modeling structure from a guided Data with Baraa session and practiced alongside his tutorials using the provided datasets, I built the rest of the project independently—defining my own business problem statement, running exploratory data analysis (EDA) and SQL queries, and designing the entire two-page Power BI dashboard layout and DAX measures.

---

## 3. Interactive Power BI Dashboard Overview

### Page 1: Sales Summary Report

<img width="1647" height="942" alt="image" src="https://github.com/user-attachments/assets/103f1748-5e99-49b2-8727-f24b0138966b" />



* **Multi-Year Account Retention & Profitability:** Across **$526.64K** in revenue and **$194.44K** in profit (**36.92%** margin), single-year repeat purchase rates (**51.67%** in 2025 and **48.33%** in 2026) surge to **78.33%** combined—proving that B2B buyers reorder across annual cycles rather than placing frequent intra-year orders.
* **2026 Product & Regional Rebalancing:** Top revenue rotated from **Middle East ($83K)** and **Electronics (Phones 13.28%, Audio 12.60%)** in 2025 to **Europe ($75K, +15.89% share shift)**, **Apparel - Womens (9.26%, +1.66%)**, and **Home - Furniture (+16.10% Americas share shift)** in 2026.

### Page 2: Campaign Analysis

<img width="1642" height="952" alt="image" src="https://github.com/user-attachments/assets/3a838b99-6097-479e-9981-acfe943123b6" />




* **Channel Cost Efficiency vs. Spend Concentration:** Across **$78.84K** total spend (**3.19%** CTR, **$0.35** CPC, **97.33%** budget utilization), **Back to School (Display)** delivered our best CTR (**4.19%**) at **$0.24 CPC**, whereas **Black Friday (Paid Search)** drove **$28,065.30** in spend at a steep **$1.84 CPC**.
* **2026 Promotional Pivot:** Marketing spend shifted from heavy **Electronics ($30.5K promoted revenue)** in 2025 to **Beauty ($18.4K)** and **Apparel ($9.6K)** in 2026 via lower-CPC Social and Email campaigns (**$0.24** avg CPC), directly mirroring the category shifts seen on the Sales Summary page.

---

## 4. 9 Critical Business Questions & Data Proof

| # | Critical Question | What the Data Says | Exact Proof (Source) |
| :--- | :--- | :--- | :--- |
| **1** | **Does growth come from single-year orders or multi-year customer loyalty?** | Most B2B buyers reorder across different years rather than multiple times in the same year, which pushes combined retention much higher. | Total revenue hit **$526.64K** (**$194.44K** profit, **36.92%** margin). Repeat Purchase Rate jumped from **51.67%** (2025) and **48.33%** (2026) to **78.33%** combined, led by **Summit Commerce** (**$32,512.38** sales / **$12,102.98** profit) vs. **Evergreen Supply** (**$261.45** / **$96.74**) *(Insights -Page-1 & Problem Statement- SQL-Q2)*. |
| **2** | **Does selling more units per order guarantee higher revenue share?** | No—higher item prices drive revenue share much more than large order quantities. | **Home - Kitchen** averaged **7.86 units/order** yet brought in only **5.33%** of revenue (**$14,187.88**), while **Electronics - Phones** (**6.44 units/order**, **13.28%** share / **$35,363.11**) and **Audio** (**5.22 units/order**, **12.60%** share / **$33,537.80**) led 2025 sales *(Insights -Page-1)*. |
| **3** | **Why did top sales shift from Electronics in 2025 to Lifestyle products in 2026?** | Marketing moved 2026 promotions out of Electronics and into Beauty and Apparel, which directly shifted customer demand. | **Phones (-4.95%)** and **Audio (-4.24%)** lost share in 2026 as **Apparel - Womens** took #1 (**9.26% share, +1.66%**) and **Home - Furniture** grew (**+4.61%**) *(Insights -Page-1)*, matching promoted sales shifting from **Electronics ($30.5K in 2025)** to **Beauty ($18.4K)** and **Apparel ($9.6K)** in 2026 *(Insights -Page-2 & Problem Statement- SQL-Q5)*. |
| **4** | **Why did top regions flip from Middle East/APAC in 2025 to Europe/Americas in 2026?** | Buyer demand shifted away from Middle East electronics toward European growth and Americas home furniture. | **Middle East ($83K)** and **Asia Pacific ($67K)** led 2025 *(Insights -Page-1)*; in 2026, **Europe jumped from 2.66% to 18.54% share ($75K, +15.89%)**, **Home - Furniture** reached **19.16%** in the Americas (**+16.10%**), and Middle East moved from **Phones (-8.60%)** to **Beauty - Skincare (18.31%, +17.05%)** *(Insights -Page-1)*. |
| **5** | **Which campaign was most cost-efficient vs. most expensive?** | **Spring Launch 2026** and **Back to School** gave the best click efficiency, while **Black Friday** had the highest cost. | **Spring Launch 2026 (Social)** earned the top Efficiency Score (**53,845.13**: **53,405 clicks**, **1.74M impressions**, **$12,143.87** spend) and **Back to School (Display)** hit the best CTR (**4.19%**) at **$0.24 CPC** *(Insights -Page-2 & Problem Statement- SQL-Q1)*; **Black Friday (Paid Search)** ranked lowest (**15,340.45**) due to **$28,065.30** spend and **$1.84 CPC** *(Insights -Page-2 & Problem Statement- SQL-Q1, Q4)*. |
| **6** | **How did November ad spend impact regional sales?** | The big November Paid Search push directly drove the Middle East's November electronics surge. | Ad spend spiked to **$28K in November** through **Black Friday ($28,065.30, 4.16% CTR)** *(Insights -Page-2)*, lining up with **Middle East** sales climbing to **$7.4K in November** behind **Electronics - Phones (17.20% share)** *(Insights -Page-1)*. |
| **7** | **Do we need discounts to drive B2B sales and profit?** | No—full-price (`0% discount`) orders bring in the vast majority of revenue and gross profit. | Across regions and categories, **0% discount** orders led every group—including **Europe Beauty ($23,228.30 rev / $8,913.17 profit)**, **Europe Apparel ($23,024.61 / $8,995.79)**, and **Middle East Apparel ($18,372.48 / $7,512.46)** *(Problem Statement- SQL-Q3)*. |
| **8** | **Where is inventory out of sync with sales and promotions?** | High-demand items face tight stock, while some promoted items made zero sales or sat out of stock. | **Kitchen M006** reached a **25.00% demand-to-stock ratio** (**54 sold / 216 avg stock**), promoted **Skincare M012 ($22,173.00)** and **Audio M020 ($21,824.10)** led sales, while promoted **Decor M008** and **Fitness M009** made **$0.00 sales**, **6 apparel items** had **0.00 stock**, and **38 of 60 products** had missing stock records *(Problem Statement- SQL-Q5, Q6, Q7)*. |
| **9** | **Which region has the slowest delivery despite strong 2026 sales growth?** | **Europe** became our #1 revenue market in 2026, yet it suffers the longest warehouse and shipping delays. | Overall delivery improved from **8.83 to 8.27 days** *(Insights -Page-1)*, but **Europe** averaged **9.52 days** from order to doorstep (**3.28 warehouse + 6.24 transit days**, **14-day max** across 25 orders) compared to **7.40 days** in **North America** *(Problem Statement- SQL-Q8)*. |

---

## 5. How the Insights Connect & Strategic Recommendations

* **Put Remaining 2026 Ad Budget Behind High-Growth Categories & Regions:** Since 2026 ad spend stopped after March (**$19.33K** spent) while **Europe ($75K)** and **Home - Furniture (+16.10% Americas share)** grew strongly on their own, invest the remaining budget into **Display** (highest CTR at **4.19%**, **$0.24 CPC**) and **Social** to promote **Home - Furniture**, **Apparel - Womens**, and **Beauty - Skincare**.
* **Stop Promoting Zero-Sale Items & Fix Stock Tracking:** Remove non-selling items (**Decor M008**, **Fitness M009** at **$0** promoted sales) from active campaigns, restock the **6 zero-stock Apparel items**, and fix missing inventory data for the **38 untracked products**.
* **Speed Up European Fulfillment & Stick to Full-Price Selling:** Cut warehouse processing delays in **Europe** (**3.28 warehouse days / 9.52 total days**) closer to North America's **7.40-day** benchmark to protect customer retention in our fastest-growing region, while keeping **0% discount** pricing as our standard B2B approach.

---

## 6. Repository Folder Structure

* **`Dashboards/Data Modeling/`** — Power BI (`.pbix`) dashboard file, DAX measures (`.md`), and data model schema
* **`Dataset/`** — Raw and cleaned B2B sales, campaign, product, customer, and inventory datasets
* **`Docs/`** — Documentation including `Cleaning_Process.md`, business assumptions, and rules
* **`EDA/`** — Exploratory Data Analysis scripts/queries and initial data profiling outputs
* **`Insights/`** — Page-wise dashboard insights (Page 1: Sales Summary & Page 2: Campaign Analysis)
* **`Problem Statement/`** — Core business problem definition, 9 analytical questions, SQL scripts, and outputs
* **`Sql_analysis/`** — Standalone SQL analysis scripts and query result outputs
* **`README.md`** — Complete project overview, insights synthesis, and recommendations
---

## 7. Tools & Technologies

* **Microsoft Excel:** Data inspection, initial cleaning, validation checks, and summary verification.
* **SQL:** Complex joins, CTEs, window functions (`LAG`), KPI aggregations, and problem-statement querying across sales, campaign, and inventory tables.
* **Power BI:** Star-schema data modeling, custom DAX measures (`TREATAS` promotion bridge, YoY share shift, repeat purchase rate, efficiency score), and interactive two-page dashboard design.
* **AI Tools:** Used as a workflow collaborator to structure documentation, refine business storytelling, and validate analytical framing.

---

## 8. Contact & Feedback

**Vijay Utnoori**  
Aspiring Data Analyst | Excel - SQL - Power BI -Python -ML
* **Location:** Hyderabad, Telangana, India  
* **LinkedIn:** [https://www.linkedin.com/in/vijay-utnoori/]  
* **GitHub:** [https://github.com/VijayUtnoori/customer-acquisition-marketing-attribution-analytics]  
* **Email:** [vijayutnoori2007@gmail.com]  

> **Feedback Welcome:** I am always looking to improve my data modeling, SQL optimization, and dashboard storytelling. If you spot any area where this analysis or dashboard design could be stronger, please feel free to open an issue or reach out directly!
