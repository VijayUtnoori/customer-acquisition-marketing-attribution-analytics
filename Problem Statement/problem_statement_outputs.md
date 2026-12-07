**Questions:**
Q1) Campaign Performance: Which marketing campaigns perform best and worst in terms of less spending, high clicks, and impressions trends over the month?

**Output:**
| c_year | c_month | campaign_name | total_spending | total_clicks | CTR | total_impressions | efficiency_score | status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 2026 | 3 | Spring Launch 2026 | 12143.87 | 53405 | 3.08 | 1735337 | 53845.13 | Best Campaign |
| 2025 | 11 | Black Friday | 28065.30 | 15286 | 4.16 | 367355 | 15340.45 | Worst Campaign |

**Note** Best and Worst campaign depends on efficiency_score and assumed that Best campaign where less spending but high impact 
 
**Key insights:**
Spring Launch 2026 performed best overall with low spend and high clicks/impressions, while Black Friday had the highest CTR but ranked worst due to heavy spending.

$$\text{Efficiency Score} = \frac{(\text{Clicks} + \text{Impressions}) \times \text{CTR}}{\text{Spend}}$$


**Questions:**
Q2) Customer Profitability: Which customers contribute the most and least to overall gross profit and sales?

**Output:**
| customer_name | Total_sales | gross_profit |
| :--- | :--- | :--- |
| Evergreen Supply | 261.45 | 96.74 |
| Summit Commerce | 32512.38 | 12102.98 |

**Key insights:**
Summit Commerce generates the highest sales and gross profit, while Evergreen Supply contributes the least across both metrics.

$$\text{Gross Profit} = \text{Quantity} \times \text{Unit Cost}$$


**Questions:**
Q3) Discount Impact: How do different discount levels affect revenue and gross profit across product categories and customer regions?

**Output:**
| region | category | total_revenue | gross_profit | discount_cat |
| :--- | :--- | :--- | :--- | :--- |
| Asia Pacific | apparel | 3362.40 | 1513.10 | 0% discount |
| Asia Pacific | apparel | 782.76 | 320.94 | 10% discount |
| Asia Pacific | apparel | 6070.58 | 2277.92 | 5% discount |
| Europe | apparel | 23024.61 | 8995.79 | 0% discount |
| Europe | apparel | 4938.78 | 2024.88 | 15% discount |
| Europe | apparel | 5450.70 | 1580.70 | 5% discount |
| Latin America | apparel | 5011.12 | 1949.04 | 0% discount |
| Latin America | apparel | 659.47 | 296.76 | 10% discount |
| Latin America | apparel | 2961.52 | 1205.60 | 5% discount |
| Middle East | apparel | 18372.48 | 7512.46 | 0% discount |
| Middle East | apparel | 1231.44 | 438.88 | 10% discount |
| North America | apparel | 14416.57 | 4539.45 | 0% discount |
| North America | apparel | 8030.96 | 3264.66 | 15% discount |
| North America | apparel | 5275.76 | 2163.04 | 5% discount |
| Asia Pacific | beauty | 13689.03 | 5181.49 | 0% discount |
| Asia Pacific | beauty | 703.20 | 260.19 | 15% discount |
| Asia Pacific | beauty | 9581.70 | 3516.74 | 5% discount |
| Europe | beauty | 23228.30 | 8913.17 | 0% discount |
| Europe | beauty | 2360.10 | 891.30 | 10% discount |
| Europe | beauty | 5822.12 | 2086.32 | 15% discount |

**Key insights:**
0% discount orders drive the highest total revenue and gross profit across almost all regions and categories (showing top 20 of 95 records).


**Questions:**
Q4) Marketing Spending Efficiency: Which marketing channels generate the highest click-through rates relative to their advertising spend?

**Output:**
| campaign_name | channel | total_spending | avg_ctr |
| :--- | :--- | :--- | :--- |
| Black Friday | Paid Search | 28065.30 | 3.933 |
| Back to School | Display | 9209.84 | 3.904 |
| Spring Launch | Email | 7625.36 | 3.097 |
| Summer Sale | Social | 14607.66 | 3.082 |
| New Year Clearance | Email | 7188.62 | 2.997 |
| Spring Launch 2026 | Social | 12143.87 | 2.967 |

**Key insights:**
Paid Search delivers the highest average CTR (3.933) with heavy spend, while the Social channel (Spring Launch 2026) records the lowest average CTR (2.967) despite high spending.


**Questions:**
Q5) Promoted Product Performance: How do promoted products perform in terms of sales revenue and gross profit across product categories?

**Output:**
| promoted_products | product_name | category | total_sales | groos_profit |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Laptops M001 | electronics | 3092.60 | 1100.07 |
| 3 | Phones M018 | electronics | 16848.54 | 6333.87 |
| 9 | Furniture M0... | home | 2874.60 | 1153.01 |
| 10 | Decor M008 | home | 0.00 | 0.00 |
| 11 | Fitness M009 | sports | 0.00 | 0.00 |
| 13 | Team M011 | sports | 1531.20 | 523.59 |
| 14 | Skincare M0... | beauty | 22173.00 | 8842.55 |
| 18 | Safety M016 | industrial | 6923.52 | 2192.48 |
| 20 | Audio M020 | electronics | 21824.10 | 8133.11 |
| 21 | Mens M021 | apparel | 10700.69 | 4156.80 |
| 29 | Team M029 | sports | 2133.12 | 618.60 |
| 34 | Safety M034 | industrial | 4578.35 | 1589.36 |
| 41 | Kids M041 | apparel | 1588.44 | 587.72 |
| 42 | Kitchen M042 | home | 1778.70 | 756.32 |
| 44 | Decor M044 | home | 8384.32 | 3293.90 |
| 45 | Fitness M045 | sports | 8193.83 | 2665.46 |
| 49 | Makeup M049 | beauty | 5156.80 | 2179.90 |
| 50 | Fragrance M... | beauty | 11620.06 | 3834.56 |
| 53 | Fasteners M... | industrial | 2091.60 | 920.29 |
| 57 | Mens M057 | apparel | 3030.64 | 1000.08 |

**Key insights:**
Electronics and beauty drive the highest promoted sales and gross profit—led by Skincare M0... and Audio M020—while Decor M008 and Fitness M009 generated zero sales.


**Questions:**
Q6) Inventory vs Sales Demand: Which products have high sales demand relative to their available inventory levels?

**Output:**
| product_key | product_name | total_sales | total_unit_sold | avg_available_units | demand_to_stock_pct |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 8 | Kitchen M006 | 5694.84 | 54 | 216 | 25.00 |
| 4 | Audio M002 | 21406.44 | 33 | 276 | 11.96 |
| 6 | Womens M0... | 15103.88 | 22 | 205 | 10.73 |
| 3 | Phones M018 | 16848.54 | 27 | 263 | 10.27 |
| 20 | Audio M020 | 21824.10 | 30 | 298 | 10.07 |
| 14 | Skincare M0... | 22173.00 | 25 | 270 | 9.26 |
| 15 | Makeup M013 | 8433.84 | 24 | 276 | 8.70 |
| 13 | Team M011 | 1531.20 | 20 | 244 | 8.20 |
| 24 | Kitchen M024 | 13486.40 | 20 | 263 | 7.60 |
| 16 | Fragrance M... | 2861.10 | 18 | 263 | 6.84 |
| 22 | Womens M0... | 3860.23 | 19 | 282 | 6.74 |
| 19 | Fasteners M... | 7633.80 | 18 | 283 | 6.36 |
| 17 | Tools M015 | 6997.21 | 11 | 223 | 4.93 |
| 1 | Laptops M001 | 3092.60 | 14 | 286 | 4.90 |
| 21 | Mens M021 | 10700.69 | 13 | 313 | 4.15 |
| 18 | Safety M016 | 6923.52 | 12 | 295 | 4.07 |
| 23 | Kids M023 | 5255.28 | 9 | 223 | 4.04 |
| 9 | Furniture M0... | 2874.60 | 9 | 267 | 3.37 |
| 12 | Outdoor M010 | 7187.58 | 9 | 268 | 3.36 |
| 2 | Laptops M019 | 4864.72 | 7 | 233 | 3.00 |
| 7 | Kids M005 | 782.76 | 3 | 273 | 1.10 |
| 5 | Mens M003 | 825.10 | 2 | 187 | 1.07 |

**Key insights:**
Kitchen M006 leads with the highest demand-to-stock ratio at 25.00%, and only 22 out of 60 products have available inventory records while the remaining 38 are null.


**Questions:**
Q7) Inventory Distribution: How is inventory distributed across products and categories, and which products have the highest and lowest stock levels?

**Output:**
| product_name | category | avg_stock_units | category_total_stock | pct_of_total_inventory | stock_status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Mens M021 | apparel | 313.83 | 1487.00 | 5.09 | Highest Stock |
| Womens M022 | apparel | 282.92 | 1487.00 | 4.59 | Standard |
| Kids M005 | apparel | 273.50 | 1487.00 | 4.44 | Standard |
| Kids M023 | apparel | 223.83 | 1487.00 | 3.63 | Standard |
| Womens M004 | apparel | 205.42 | 1487.00 | 3.33 | Standard |
| Mens M003 | apparel | 187.50 | 1487.00 | 3.04 | Standard |
| Mens M039 | apparel | 0.00 | 1487.00 | 0.00 | Lowest Stock |
| Womens M040 | apparel | 0.00 | 1487.00 | 0.00 | Lowest Stock |
| Kids M041 | apparel | 0.00 | 1487.00 | 0.00 | Lowest Stock |
| Mens M057 | apparel | 0.00 | 1487.00 | 0.00 | Lowest Stock |
| Womens M058 | apparel | 0.00 | 1487.00 | 0.00 | Lowest Stock |
| Kids M059 | apparel | 0.00 | 1487.00 | 0.00 | Lowest Stock |
| Makeup M013 | beauty | 276.83 | 810.67 | 4.49 | Standard |
| Skincare M012 | beauty | 270.17 | 810.67 | 4.39 | Standard |
| Fragrance M... | beauty | 263.67 | 810.67 | 4.28 | Standard |

**Key insights:**
Mens M021 holds the highest stock (313.83 units), several apparel items have zero stock (showing top 15 of 60 products).


**Questions:**
Q8) Shipping Efficiency: Which customer regions experience the longest delivery delays?

**Output:**
| total_orders | region | avg_warehouse_processing_days | avg_purchase_to_doorstep_days | avg_on_the_way_days | max_delivery_days |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 25 | Europe | 3.28 | 9.52 | 6.24 | 14 |
| 10 | Latin America | 2.90 | 9.10 | 6.20 | 11 |
| 13 | Asia Pacific | 2.15 | 8.54 | 6.38 | 13 |
| 10 | Middle East | 2.80 | 7.60 | 4.80 | 12 |
| 10 | North America | 2.40 | 7.40 | 5.00 | 13 |

**Key insights:**
Europe faces the longest delivery delays with an average of 9.52 days from purchase to doorstep and a 14-day max, while North America is fastest at 7.40 days.


**Questions:**
Q9) Revenue and Profitability Trends: How do monthly revenue, gross profit, and gross profit margins change over time, and how does actual revenue compare with sales targets?

**Output:**
| order_year | order_month | total_revenue | gross_profit | target_revenue | target_variance | Target_Attainment | MOM_growth | YOY_growth |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 2025 | 2 | 30035.25 | 12147.12 | 32000 | -1964.75 | 93.86 | NULL | NULL |
| 2025 | 3 | 38840.06 | 13549.51 | 41000 | -2159.94 | 94.73 | 30035.25 | NULL |
| 2025 | 4 | 47073.49 | 16185.77 | 49000 | -1926.51 | 96.07 | 38840.06 | NULL |
| 2025 | 5 | 18705.31 | 7305.28 | 20000 | -1294.69 | 93.53 | 47073.49 | NULL |
| 2025 | 6 | 12716.23 | 5230.34 | 13000 | -283.77 | 97.82 | 18705.31 | NULL |
| 2025 | 7 | 22915.12 | 9058.15 | 24000 | -1084.88 | 95.48 | 12716.23 | NULL |
| 2025 | 9 | 7556.28 | 2731.19 | 8000 | -443.72 | 94.45 | 22915.12 | NULL |
| 2025 | 10 | 16036.80 | 5626.52 | 17000 | -963.20 | 94.33 | 7556.28 | NULL |
| 2025 | 11 | 29060.04 | 10811.56 | 31000 | -1939.96 | 93.74 | 16036.80 | NULL |
| 2025 | 12 | 43332.68 | 14409.62 | 45000 | -1667.32 | 96.29 | 29060.04 | NULL |
| 2026 | 1 | 17664.33 | 7269.32 | 19000 | -1335.67 | 92.97 | 43332.68 | NULL |
| 2026 | 2 | 36087.94 | 11978.51 | 38000 | -1912.06 | 94.97 | 17664.33 | NULL |
| 2026 | 3 | 6742.06 | 2529.23 | 7000 | -257.94 | 96.32 | 36087.94 | 30035.25 |
| 2026 | 4 | 28074.88 | 11025.87 | 29000 | -925.12 | 96.81 | 6742.06 | 38840.06 |
| 2026 | 5 | 32734.04 | 12231.95 | 34000 | -1265.96 | 96.28 | 28074.88 | 47073.49 |
| 2026 | 6 | 6132.94 | 2379.88 | 6000 | 132.94 | 102.22 | 32734.04 | 18705.31 |
| 2026 | 7 | 44633.82 | 16722.80 | 47000 | -2366.18 | 94.97 | 6132.94 | 12716.23 |
| 2026 | 8 | 21200.92 | 8477.64 | 22000 | -799.08 | 96.37 | 44633.82 | 22915.12 |
| 2026 | 9 | 28645.27 | 11725.65 | 30000 | -1354.73 | 95.48 | 21200.92 | 7556.28 |
| 2026 | 10 | 38456.45 | 13043.93 | 40000 | -1543.55 | 96.14 | 28645.27 | 16036.80 |

**Key insights:**
Monthly revenue and gross profit peak in April 2025 ($47,073.49) and July 2026 ($44,633.82), while actual sales stay just under target in every month except June 2026 (102.22% attainment).






