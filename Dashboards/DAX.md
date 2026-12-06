## Summary Dashboard Measures

| Measure Name | DAX Formula |
| :--- | :--- |
| **Total Revenue** | `Total Revenue = SUM(fact_sales[line_total])` |
| **Total Profit** | `Total Profit = [Total Revenue] - [Total Cost]` |
| **Profit Margin %** | `Profit Margin % = DIVIDE([Total Profit], [Total Revenue], 0)` |
| **Repeat Purchase Rate %** | `Repeat Purchase Rate % = DIVIDE(CALCULATE([Total Unique Customers], FILTER(VALUES(dim_customers[customer_id]), [Total Orders] > 1)), [Total Unique Customers], 0)` |
| **Avg Delivery Days** | `Avg Delivery Days = AVERAGEX(fact_order_process, DATEDIFF(fact_order_process[order_date], fact_order_process[delivery_date], DAY))` |
| **Avg Units Per Order** | `Avg Units Per Order = DIVIDE(SUMX(fact_sales, fact_sales[quantity]), DISTINCTCOUNT(fact_sales[order_id]), 0)` |
| **Revenue Share %** | `Revenue Share % = VAR All_Product_Revenue = CALCULATE([Total Revenue], ALL(dim_products)) RETURN DIVIDE([Total Revenue], All_Product_Revenue, 0)` |
| **Share Shift %** | `Share Shift % = VAR Current_Share = [Revenue Share %] VAR PY_Share = CALCULATE([Revenue Share %], SAMEPERIODLASTYEAR(dim_date[Date])) RETURN IF(NOT ISBLANK(PY_Share), Current_Share - PY_Share)` |
| **Region Bar Color** | `Region Bar Color = VAR _MaxSales = MAXX(ALLSELECTED(dim_region[region]), [Total Revenue]) RETURN IF([Total Revenue] = _MaxSales, "#F37021", "#3B6998")` |
| **Share Shift Font Color** | `Share Shift Font Color = SWITCH(TRUE(), [Share Shift %] > 0, "#15803D", [Share Shift %] < 0, "#B91C1C", "#333333")` |


## Campaign Dashboard Measures


| Measure Name | DAX Formula |
| :--- | :--- |
| **Total Spending** | `Total Spending = SUMX(fact_compaign_spending, fact_compaign_spending[spend])` |
| **CTR** | `CTR = CALCULATE(DIVIDE(SUMX(fact_compaign_spending, fact_compaign_spending[clicks]), SUMX(fact_compaign_spending, fact_compaign_spending[impressions]), 0))` |
| **Budget Utilization** | `Budget Utilization = CALCULATE(DIVIDE(SUMX(fact_compaign_spending, fact_compaign_spending[spend]), SUMX(dim_compaign, dim_compaign[budget]), 0))` |
| **Cost Per Click** | `Cost Per Click = CALCULATE(DIVIDE(SUMX(fact_compaign_spending, fact_compaign_spending[spend]), SUMX(fact_compaign_spending, fact_compaign_spending[clicks]), 0))` |
| **Promoted Product Revenue** | `Promoted Product Revenue = CALCULATE([Total Revenue], TREATAS(VALUES(fact_promotion_coverage[product_key]), dim_products[product_key]))` |
| **Campaign Running Days** | `Campaign Running Days = DATEDIFF(dim_compaign[start_date], dim_compaign[end_date], DAY)` |
| **Budget Utilization Font Color** | `Budget Utilization Font Color = IF([Budget Utilization] > 1, "#B45309", "#333333")` |
