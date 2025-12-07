--ANALYZING THE YEARLY PERFORMANCE BY COMPARING THEIR SALES TO BOTH THE AVERAGE SALES PERFORMANCE OF THE PRODUCT AND THE PREVIOUS YEAR'S SALES 
with Yearly_Product_Sales as (
SELECT
year(s.ORDER_DATE)Yearly_orders,
p.product_name as product_name,
SUM(s.SALES_AMOUNT) Current_sales
FROM DBO.[gold.fact_sales] S
LEFT JOIN DBO.[gold.dim_products] P
ON S.product_key=P.product_key
WHERE order_date IS NOT NULL
group by year(s.ORDER_DATE),p.product_name
)
select
Yearly_orders,
product_name,
Current_sales,
avg(Current_sales) over (partition by product_name ) average_sales,
Current_sales-avg(Current_sales) over (partition by product_name ) diff_avg,
case when Current_sales-avg(Current_sales) over (partition by product_name )>0 then 'Above avg' 
	when Current_sales-avg(Current_sales) over (partition by product_name )<0 then 'Below avg'
	else 'Avg' end as Avg_Change,
lag(current_sales) over (partition by product_name order by yearly_orders)  Py_orders,
Current_sales-lag(current_sales) over (partition by product_name order by yearly_orders) as Diff_py,
case when Current_sales-lag(current_sales) over (partition by product_name order by yearly_orders)>0 then 'Increase' 
	when Current_sales-lag(current_sales) over (partition by product_name order by yearly_orders)<0 then 'Decrease'
	else 'Normal' end as Py_Change
from Yearly_Product_Sales
order by product_name,yearly_orders
