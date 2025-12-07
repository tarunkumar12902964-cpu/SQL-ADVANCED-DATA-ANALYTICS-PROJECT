/*GROUPING CUTOMERS INTO 3 SEGMENTS BASED ON THEIR SPENDING BEHAVIOUR :
	-VIP:CUSTOMERS WITH ATLEAST 12 MONTHS OF HISTORY AND SPENDING MORE THAN 5000
	-REGULAR:CUSTOMERS WITH ATLEAST 12 MONTHS OF HISTORY BUT SPENDING 5000 OR LESS.
	-NEW:CUSTOMERS WITH A LIFESPAN LESS THAN 12 MONTHS.
AND FINDING THE TOTAL NUMBER OF CUSTOMERS BY EACH GROUP */ -- used cte and subquery
with customer_spending as 
(
select 
c.customer_key customer_key,
sum(s.sales_amount) Total_spending,
min(order_date) first_order,
max(order_date) last_order,
datediff(month,min(order_date),max(order_date)) lifespan
from dbo.[gold.fact_sales] s
left join dbo.[gold.dim_customers] c
on s.customer_key=c.customer_key
group by c.customer_key
)
select
segmenting, 
count(customer_key) as total_customers
from (
select
customer_key, 
case when lifespan>=12 and Total_spending>5000 then 'VIP'
when lifespan>=12 and Total_spending<=5000 then 'REGULAR'
else 'NEW' end segmenting
from customer_spending)t
group by segmenting 
order by total_customers desc



 



