-- create a database name superstor_db

create database superstor_db;
use superstor_db;
-- show the tables in dataset
show tables;
select count(*) from superstor;

-- when the data set complet that show the 10 limit value 
select * from superstor limit 100;


-- 1 ) DATA analyze
-- 1) WHICH CATEGORY HAS THE HIGEST SALARY ? ;

select
	Category,
    sum(sales) as Total_Sales
	from superstor
    group by Category
    order by Total_Sales desc;
        
        
-- 2) which region genertes the higest profit ?

select
Region,
sum(Profit) as Total_profit
from superstor
group by Region
order by Total_profit desc;	


-- find the top 10 products by sales 
select
	`Product Name`,
    sum(sales) as Total_sales
from superstor
group by `Product Name`
order by Total_sales desc
limit 10;