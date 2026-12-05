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
