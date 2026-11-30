USE MarketingCustomerAnalytics
--Q1)Campaign Performance: Which marketing campaigns perform best and worst in terms of less spending,but high clicks and impressions trends over month?
SELECT * FROM fact_compaign_spending;
WITH performance_analysis AS(
SELECT
	C.campaign_name,
	ROUND(SUM(spend),2) AS total_spending,
	DATEPART(YEAR, date) AS c_year,
	DATEPART(MONTH,date) AS c_month,
	SUM(clicks) AS total_clicks,
	SUM(impressions) AS total_impressions,
	ROUND(CAST(SUM(clicks) AS FLOAT)/CAST(SUM(impressions) AS FLOAT) *100,2) AS CTR
FROM fact_compaign_spending S
LEFT JOIN dim_compaign C
ON S.compaign_key=C.compaign_key
GROUP BY C.campaign_name,DATEPART(YEAR,date),DATEPART(MONTH,date)
),Campaign_ranking AS(
SELECT * FROM(
SELECT 
	c_year,
    c_month,
	campaign_name,
	total_spending,
	total_clicks,
	CTR,
	total_impressions,
	ROUND(total_clicks+total_impressions*CTR/total_spending,2) AS efficiency_score,
	RANK() OVER(ORDER BY ROUND(total_clicks+total_impressions*CTR/total_spending,2) DESC) AS best,
	RANK() OVER(ORDER BY ROUND(total_clicks+total_impressions*CTR/total_spending,2) ASC) AS worst,
	CASE WHEN RANK() OVER(ORDER BY ROUND(total_clicks+total_impressions*CTR/total_spending,2) DESC)=1 THEN 'Best Campaign'
	ELSE 'Worst Campaign' END AS status
FROM performance_analysis
)t
WHERE best=1 OR worst=1)
SELECT
	c_year,
    c_month,
	campaign_name,
	total_spending,
	total_clicks,
	CTR,
	total_impressions,
	efficiency_score,
	status
FROM Campaign_ranking


--2Q)-Customer Profitability: Which customers contribute the most and least to overall gross profit?
WITH overall_summary AS(
SELECT
	C.customer_id,
	C.customer_name,
	ROUND(SUM(line_total),2) AS Total_sales,
	ROUND(SUM(S.quantity*unit_cost),2) AS total_cogs,
	ROUND(SUM(line_total),2)-ROUND(SUM(S.quantity*unit_cost),2) AS gross_profit
FROM fact_sales S
LEFT JOIN dim_customers C
ON S.customer_id=C.customer_id
GROUP BY C.customer_id,C.customer_name
),window_fuction AS(
SELECT 
customer_name,
Total_sales,
RANK() OVER(ORDER BY gross_profit DESC) AS most_profitable_customer,
RANK() OVER(ORDER BY gross_profit ASC) as least_profitable_customer
FROM overall_summary
)
SELECT 
customer_name,
Total_sales
FROM window_fuction
WHERE most_profitable_customer=1 OR least_profitable_customer=1

--3Q)Discount Impact: How do different discount levels affect revenue and gross profit across product categories and customer regions?
WITH over_view AS (
SELECT
	C.region,
	P.category,
	line_total,
	quantity,
	unit_cost,
	CASE WHEN ROUND(discount_percentage*100,2)=0 THEN '0% discount'
	     WHEN ROUND(discount_percentage*100,2)=5 THEN '5% discount'
		 WHEN ROUND(discount_percentage*100,2)=10 THEN '10% discount'
		 ELSE '15% discount' END AS discount_cat
FROM fact_sales S
LEFT JOIN dim_customers C
ON S.customer_id=C.customer_id
LEFT JOIN dim_products P
ON S.product_key=P.product_key
WHERE category IS NOT NULL
)
SELECT
	region,
	category,
    ROUND(SUM(line_total),2) AS total_revenue,
    ROUND(SUM(line_total-quantity*unit_cost),2) AS gross_profit,
	discount_cat
FROM over_view
GROUP BY region,category,discount_cat
ORDER BY region,category 

--Q4)Marketing Spending Efficiency: Which marketing channels generate the highest click-through rates relative to their advertising spend?
WITH over_view AS(
SELECT 
	C.campaign_name,
	C.channel,
	S.spend,
	S.clicks,
	S.impressions
FROM fact_compaign_spending S
LEFT JOIN dim_compaign C
ON S.compaign_key=C.compaign_key
)
SELECT
	campaign_name,
	channel,
	ROUND(SUM(spend),2) AS total_spending,
	ROUND(AVG(CAST(clicks AS FLOAT)/CAST((impressions) AS FLOAT)),5) *100 AS avg_ctr
FROM over_view
GROUP BY campaign_name,channel
ORDER BY avg_ctr DESC

--Q5)Promoted Product Performance: How do promoted products perform in terms of sales revenue and gross profit across product categories?

WITH promotion_coverage AS(
SELECT 
DISTINCT(product_key) AS promoted_products 
FROM fact_promotion_coverage
),over_view AS(
SELECT 
	promoted_products,
	P.product_name,
	P.category,
	line_total AS sales,
	line_total-S.quantity*S.unit_cost AS groos_profit
FROM promotion_coverage C
LEFT Join dim_products P
ON C.promoted_products=P.product_key
LEFT JOIN fact_sales S
ON P.product_key=S.product_key
)
SELECT
	promoted_products,
	product_name,
	category,
	ROUND(COALESCE(SUM(sales),0),2) AS total_sales,--Prevent nulls
	ROUND(COALESCE(SUM(groos_profit),0),2) AS groos_profit
FROM over_view
GROUP BY promoted_products,product_name,category

---Q6)Inventory vs Sales Demand: Which products have high sales demand relative to their available inventory levels?

--reduced the fact_inventory level grain
WITH Average_Monthly_Stock AS(
SELECT
product_key AS unique_product_key,
AVG(units) AS avg_available_units
FROM fact_inventory
GROUP BY product_key
),product_sales AS(
SELECT 
	product_key,
	ROUND(SUM(line_total),2) AS total_sales,
	SUM(quantity) AS total_unit_sold
FROM fact_sales
GROUP BY product_key
)
--join above tables
SELECT
	P.product_key,
	P.product_name,
	total_sales,
	total_unit_sold,
	avg_available_units,
	ROUND(((total_unit_sold*1.0)/ROUND(NULLIF(avg_available_units,0),2))*100,2) AS demand_to_stock_pct
FROM product_sales S
LEFT JOIN dim_products P
ON S.product_key=P.product_key
LEFT JOIN Average_Monthly_Stock A
ON A.unique_product_key=S.product_key
WHERE P.product_name IS NOT NULL AND P.product_key IS NOT NULL
ORDER BY demand_to_stock_pct DESC


--Q7)Inventory Distribution: How is inventory distributed across products and categories, and which products have the highest and lowest stock levels?
WITH Inventory_Levels AS (
    SELECT
        product_key,
        ROUND(AVG(units * 1.0),2) AS avg_available_units
    FROM fact_inventory
    GROUP BY product_key),
Product_Distribution AS (
    SELECT
        P.product_key,
        P.product_name,
        P.category,
        COALESCE(I.avg_available_units, 0) AS avg_stock_units,
    -- Category-level distribution 
        SUM(COALESCE(I.avg_available_units, 0)) OVER (PARTITION BY P.category) AS category_total_stock,
        ROUND(COALESCE(I.avg_available_units, 0) * 100.0/NULLIF(SUM(COALESCE(I.avg_available_units, 0)) OVER (), 0), 2) AS pct_of_total_inventory,
    -- Highest and lowest stock status
        RANK() OVER (ORDER BY COALESCE(I.avg_available_units, 0) DESC) AS highest_rank,
        RANK() OVER (ORDER BY COALESCE(I.avg_available_units, 0) ASC) AS lowest_rank
    FROM dim_products P
    LEFT JOIN Inventory_Levels I
    ON P.product_key = I.product_key
    WHERE P.product_name IS NOT NULl)
SELECT
    product_name,
    category,
    avg_stock_units,
    category_total_stock,
    pct_of_total_inventory,
    CASE 
        WHEN highest_rank = 1 THEN 'Highest Stock'
        WHEN lowest_rank = 1 THEN 'Lowest Stock'
        ELSE 'Standard'
    END AS stock_status
FROM Product_Distribution
ORDER BY category, avg_stock_units DESC;

--Q8)Shipping Efficiency: Which customer regions experience the longest delivery delays?
--order process level grain
WITH order_level AS(
SELECT
	order_id,
	customer_id,
	MAX(order_date) AS order_date,
	MAX(ship_date) AS last_ship_date,
	MAX(delivery_date) AS last_delivery_date
FROM fact_order_process
WHERE order_date IS NOT NULL AND ship_date IS NOT NULL AND delivery_date IS NOT NULL
GROUP BY order_id,customer_id
--all dates summarys grain
),date_summary AS(
SELECT
    region,
	order_id,
	DATEDIFF(DAY,order_date,last_ship_date) AS warehouse_processing,
	DATEDIFF(DAY,order_date,last_delivery_date) AS purchase_to_doorstep,
	DATEDIFF(DAY,last_ship_date,last_delivery_date) AS on_the_way
FROM order_level L
LEFT JOIN dim_customers C
ON L.customer_id=C.customer_id
)
SELECT
	 COUNT(DISTINCT(order_id)) AS total_orders,
	 region,
	 ROUND(AVG(warehouse_processing*1.0),2) AS avg_warehouse_processing_days,
	 ROUND(AVG(purchase_to_doorstep*1.0),2) AS avg_purchase_to_doorstep_days,
	 ROUND(AVG(on_the_way*1.0),2) AS avg_on_the_way_days,
	 MAX(purchase_to_doorstep) AS max_delivery_days
FROM date_summary
GROUP BY region 
ORDER BY avg_purchase_to_doorstep_days DESC

--Q9)Revenue and Profitability Trends: How do monthly revenue, gross profit, and gross profit margins change over time, and how does actual revenue compare with sales targets?

WITH monthly_analysis AS(
--MONTH and year LEVEL GRAIN
SELECT 
YEAR(order_date) AS order_year,
MONTH(order_date) AS order_month,
DATEFROMPARTS(YEAR(order_date),MONTH(order_date),1) AS month_date,--WE NEED EXTACTLY FIRST DATE OF MONTH
ROUND(SUM(line_total),2) AS total_revenue,
ROUND(SUM(line_total-quantity*unit_cost),2) AS gross_profit
FROM fact_sales
GROUP BY YEAR(order_date),MONTH(order_date)
)
,actual_vs_target AS(
SELECT
order_year,
order_month,
total_revenue,
gross_profit,
target_revenue,
(total_revenue -target_revenue) AS target_variance,
(total_revenue * 100.0) / NULLIF(target_revenue, 0) AS Target_Attainment
FROM monthly_analysis M
LEFT JOIN fact_sales_target T
ON M.month_date=T.date
)
SELECT
order_year,
order_month,
total_revenue,
gross_profit,
target_revenue,
ROUND(target_variance,2) AS target_variance, 
ROUND(Target_Attainment,2) AS Target_Attainment,
--WINDOW FUNCTIONS
LAG(total_revenue,1) OVER(ORDER BY order_year,order_month) AS MOM_growth,
LAG(total_revenue,12) OVER(ORDER BY order_year,order_month) AS YOY_growth
FROM actual_vs_target

