drop database zepto;
create database zepto_project;
use zepto_project;
drop table zepto;

CREATE TABLE zepto (
  sku_id SERIAL PRIMARY KEY,
  category VARCHAR(120),
  name VARCHAR(150) NOT NULL,
  mrp NUMERIC(8,2),
  discountPercent NUMERIC(5,2),
  availableQuantity INTEGER,
  discountedSellingPrice NUMERIC(8,2),
  weightInGms INTEGER,
  outOfStock BOOLEAN,
  quantity INTEGER
);

ALTER TABLE zepto
ADD COLUMN sku_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST;

-- count of rows
select count(*) from zepto;

-- sample data
select * from zepto;

-- null_values
SELECT *
FROM zepto
WHERE 
    category IS NULL OR
    mrp IS NULL OR
    discountPercent IS NULL OR
    availableQuantity IS NULL OR
    discountedSellingPrice IS NULL OR
    weightInGms IS NULL OR
    outOfStock IS NULL OR
    quantity IS NULL;

-- different product categories
select distinct category
from zepto 
order by category;

select category , count(sku_id)
from zepto 
group by category;

-- product in stock vs out of stock
select outOfStock ,count(sku_id)
from zepto
group by outOfStock;

-- product name present multiple times
select name, count(sku_id) 
from zepto
group by name 
having count(sku_id) > 1
order by count(sku_id) desc;

-- data cleaning

-- product with price = 0
select * from zepto 
where mrp = 0 or discountedSellingPrice = 0;

delete from zepto 
where sku_id = 3649;

-- convert paise to rupees
SET SQL_SAFE_UPDATES = 0;
update zepto 
set mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

select mrp, discountedSellingPrice from zepto;

-- Found top 10 best-value products based on discount percentage
select distinct name ,mrp, discountPercent
from zepto
order by discountPercent desc
limit 10;

-- Identified high-MRP products that are currently out of stock
select * from zepto;
select distinct name,mrp from zepto
where outOfStock = 'True' and mrp > 300 order by mrp desc;

-- Estimated potential revenue for each product category
select category, sum(discountedSellingPrice*quantity) as price from zepto 
group by category
order by price desc;

-- Filtered expensive products (MRP > ₹500) with minimal discount
select distinct name, mrp,discountPercent from zepto where mrp > 500 and discountPercent < 10
order by mrp desc ,discountPercent desc;

-- Ranked top 5 categories offering highest average discounts
select category, avg(discountPercent) dis from zepto group by category
order by dis desc limit 5;

-- Calculated price per gram to identify value-for-money products
select * from zepto ;
select distinct name,weightInGms , 
discountedSellingPrice,
round(discountedSellingPrice / weightInGms,2) as price_per_gram
from zepto where weightInGms > 100 
order by price_per_gram;

-- Grouped products based on weight into Low, Medium, and Bulk categories
select distinct name , weightInGms,
case
when weightInGms < 1000 then 'Low'
when weightInGms < 5000 then 'Medium'
else 'Bulk'
end as weight_category
from zepto ;

-- Measured total inventory weight per product category
select category ,
sum(weightInGms * availableQuantity) as total_weight
from zepto
group by category
order by total_weight
