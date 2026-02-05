select * from manufacturing_sales;
alter table manufacturing_sales
alter column profit_margin type float
using profit_margin::float;
select column_name,data_type from information_schema.columns
where table_name='manufacturing_sales';


--total sales and profit
select sum(sales) as Total_sales,
sum(profit) as Total_profit from manufacturing_sales;

--region-wise sales and profit
with df as(
select region,
sum(sales) as Total_sales,
sum(profit) as Total_profit
from manufacturing_sales
group by region)
select * from df;
--give the profit percentage from df
-- select region,
-- Total_sales,
-- Total_profit,
-- (Total_profit::FLOAT/Total_sales)*100 
-- as profit_margins from df;

--TOP 5 PRODUCTS BY SALES
select product,sum(sales) as total_sale from 
manufacturing_sales group by product  order by total_sale desc limit 5 ;

--category-wise performance
select category,sum(sales) as total_sale,sum(profit) as total_profit
from manufacturing_sales group by category order by total_sale desc;

--monthly sales trend
select sum(sales) as monthly_sale,year,month from manufacturing_sales
group by year,month order by year,month asc;


--high inventory but low sales
select product, round(avg(inventory_level),2) as avg_inventory,round(avg(sales),2) 
as avg_sales from 
manufacturing_sales group by product having avg(inventory_level)>300
order by avg_sales desc;

--profit margin analysis
select product,round(avg(profit_margin::numeric),2) as avg_profit_margin from
manufacturing_sales group by product order by avg_profit_margin desc;


--best month for sales
select month_name,sum(sales) as total_sales from manufacturing_sales
group by month,month_name order by total_sales desc;

