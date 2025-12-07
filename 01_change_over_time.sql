--ANALYZING SALES PERFORMANCE OVER TIME 
--SEPARATING YEARLY AND MONTHLY WISE
SELECT
year(ORDER_DATE) Yearly_orders,
month(order_date)Monthly_orders, 
sum(SALES_AMOUNT) Total_sales,
COUNT(DISTINCT customer_key) Total_customers,
sum(quantity) Total_quantity
FROM dbo.[gold.fact_sales]
where order_date is not null
group by year(ORDER_DATE),month(order_date)
order by year(ORDER_DATE),month(order_date)