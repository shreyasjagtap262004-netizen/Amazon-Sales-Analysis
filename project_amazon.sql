use shreyas_projects;
select * from amazon2;

-- 1. What are the total sales and total orders by state?

select ship_state,count(*),sum(Amount) as total_sales
from amazon2
group by ship_state 
order by total_sales desc;

-- 2.. Which product categories generate the highest revenue?
select Category,sum(Amount) as total_sales
from amazon2
group by Category
order by total_sales desc;

SET SQL_SAFE_UPDATES = 1;
UPDATE amazon2
SET `ï»¿Date` = STR_TO_DATE(`ï»¿Date`, '%m-%d-%Y');

alter table amazon2
rename column ï»¿Date TO date;

-- 3. What is the monthly sales trend?
select date,sum(amount) as total_sale
from amazon2
group by date
order by total_sale desc;

-- 4. Which states have the highest number of cancelled orders?
select * from amazon2;

select ship_state,count(status) as cancelled_order
from amazon2
where status='Cancelled'
group by ship_state
order by cancelled_order desc;

-- 5. What are the top 10 cities by revenue?
select ship_city,sum(amount) as total
from amazon2
group by ship_city
order by total desc
limit 10;

select ship_city,sum(amount) as total,
dense_rank() over(order by sum(amount)desc) as ranking
from amazon2
group by ship_city
limit 10;

-- 6. Which sizes are sold the most?
select * from amazon2;

select size,count(*) as qyt_sold from amazon2
group by size
order by qyt_sold desc ;

select category,size,count(*) as total_qyt,
dense_rank() over (partition by category order by count(*) desc) as total_qyt
from amazon2
group by category,size;

-- 7. Which fulfillment method generates more revenue?
select fulfilment,sum(amount) as total_revenue,
dense_rank() over(order by sum(amount) desc) as ranking
from amazon2
group by fulfilment;

-- 8. What is the cancellation rate for each product category?
select category,
round(
sum(CASE WHEN status= 'Cancelled' then 1 else 0 END)* 100 / count(*), 2 
) as cancelation_rate
from amazon2
group by category
order by cancelation_rate desc;

-- 9. Rank states based on revenue generated.
select ship_state, sum(amount),
rank() over(order by sum(amount) desc) as total_sales
from amazon2
group by ship_state;

-- 10. Find the top-selling category in each state.

with category_sales as
 (select ship_state,category,round(sum(amount),2)as total_sales,
dense_rank() over(partition by ship_state order by sum(amount) desc) as ranking
from amazon2
group by ship_state,category
)
SELECT ship_state,
       category,
       total_sales
FROM category_sales
WHERE ranking = 1;

select distinct(date) from amazon2;




