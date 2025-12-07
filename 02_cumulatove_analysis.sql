--CALCULATE THE TOTAL SALES PER MONTH 
--AND CALCULATE THE RUNNING TOTAL OF SALES OVER TIME -using window function 
select
order_date,
Total_sales,
sum(total_sales) over (partition by order_date order by order_date) Running_total
from 
(
SELECT
DATETRUNC(MONTH,order_date)Order_Date,
SUM(SALES_AMOUNT) as Total_sales
FROM DBO.[gold.fact_sales]
where order_date is not null
GROUP BY DATETRUNC(MONTH,order_date)
)t