Select * from pizza_sales
select SUM(total_price) AS Total_Revenue  from pizza_sales

select SUM(total_price) / COUNT(distinct order_id) as Average_Order_Value from pizza_sales

select SUM(quantity) as TotalPizza_Sold from pizza_sales

select COUNT(Distinct order_id) as Total_orders from pizza_sales

select cast(cast(SUM(quantity) as decimal(10,2)) / 
cast(COUNT(distinct order_id) as decimal(10,2)) as decimal(10,2)) as Average_pizza_per  from pizza_sales
--Hourly Trend for Total Pizza Solds
select DATEPART(Hour,order_time) as order_hour, sum(quantity) as Total_pizza_solds
from pizza_sales
group by DATEPART(Hour,order_time)
order by DATEPART(Hour,order_time)
--Weekly Trend for Total Pizza Solds
select DATEPART(ISO_WEEK,order_date) as week_number, YEAR(order_date) as order_year,
COUNT(distinct order_id)as total_orders from pizza_sales
group by  DATEPART(ISO_WEEK,order_date), YEAR(order_date)
order by  DATEPART(ISO_WEEK,order_date), YEAR(order_date)

select pizza_category,sum(total_price) as Total_sales, SUM(total_price)*100/ (select sum(total_price) from pizza_sales) as PCT
from pizza_sales
where MONTH(order_date) = 1
group by pizza_category

select pizza_size,cast(sum(total_price) as Decimal (10,2)) as Total_sales,
CAST(SUM(total_price) * 100/ (select sum(total_price) from pizza_sales)as  DECIMAL (10,2)) AS PCT
from pizza_sales
where DATEPART(QUARTER,order_date)=1
group by pizza_size
order by PCT DESC 

select Top 5 pizza_name, SUM(total_price) as Total_Revenue from pizza_sales
group by pizza_name
order by Total_Revenue desc

select Top 5 pizza_name, SUM(total_price) as Total_Revenue from pizza_sales
group by pizza_name
order by Total_Revenue 

select Top 5 pizza_name, SUM(quantity) as Total_quantity from pizza_sales
group by pizza_name
order by Total_quantity 

select Top 5 pizza_name,COUNT(distinct order_id) as Total_orders from pizza_sales
group by pizza_name
order by Total_orders 
