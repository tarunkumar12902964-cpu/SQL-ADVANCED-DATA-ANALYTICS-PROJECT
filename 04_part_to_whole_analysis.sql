--FINDING WHICH CATEGORY CONTIBUTES MOST TO THE OVERALL SALES 
with category_cte as 
(
SELECT 
p.category category,
sum(s.sales_amount) total_sales
FROM DBO.[gold.fact_sales] S
LEFT JOIN DBO.[gold.dim_products] P
ON s.product_key=p.product_key
group by p.category
) 

select
category,
total_sales,
sum(total_sales) over () as overall_sales,
concat(round(cast(total_sales as float)/sum(total_sales) over ()*100,2),'%') as percentage
from category_cte
order by total_sales desc

