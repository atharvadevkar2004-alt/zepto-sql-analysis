select * from zepto;

select MAX(mrp) from zepto;

-- different Product Categories
select distinct Category from zepto
ORDER BY Category;

-- Products In Stock VS Products in Out od stock 
select outOfStock,COUNT(sku_id)
FROM zepto
GROUP BY outOfStock;

-- Product Names Present Multiple Times
select name, count(name) as Total_product_names from zepto
GROUP BY name
HAVING count(name) > 1;

--                                   DATA CLEANING

--1) Checks For a Products where the Price should be zero

select name,sku_id,Category,availableQuantity from zepto
WHERE mrp=0 OR discountedSellingPrice=0;

-- OR
--If there is NUll Values replaces with
select name,
availableQuantity
,coalesce(discountedSellingPrice,'Unkown') as discountedSellingPrice,
coalesce(mrp,'Unkown') as mrp
from zepto;

-- 2) Converting Paise To Rupees 
UPDATE zepto
SET mrp=mrp/100.0,
discountedSellingPrice= discountedSellingPrice / 100.0;

--                             QUERIES QUESTION TO SOLVE 

-- 1) Find The Top 10 Best-Values Products Based On The Discount Percentage
select DISTINCT name,discountPercent from zepto
ORDER BY discountPercent DESC
LIMIT 10;

-- 2) What are The Products With High mrp but out of stock 
select distinct name,mrp from zepto
WHERE outOfStock=TRUE
order by mrp DESC
LIMIT 1;

-- 3) Calculate Estimated Revenue for Each Category (REVENUE - price X quantity)
select distinct Category,sum(quantity * discountedSellingPrice) as Total_Price
FROM zepto
group by Category;

-- 4) Find all Products Where mrp is grater than rs 500  and discount is less than 10%
select name,mrp,discountPercent from zepto 
WHERE mrp > 500 AND discountPercent < 10;

-- 5) Identify the Top 5 Categories offering the Highest Avergae discount percentage 
select distinct Category,ROUND(avg(discountPercent),2) as Average_Percent from zepto
GROUP BY Category
ORDER BY Average_Percent DESC
LIMIT 5;

-- 6) Find the Price per gram for products above 100% and sort by best values

select distinct name,mrp,round(mrp/weightInGms,2) as Price_per_Gram from zepto
WHERE round(mrp/weightInGms) > 100
ORDER BY Price_per_Gram;

-- 7) Group The Producst into categories like Low,Medium,Bulk
select DISTINCT name,weightInGms,
CASE WHEN weightInGms <  1000 THEN 'Low'
WHEN  weightInGms BETWEEN 1000 AND 5000 THEN 'Medium'
ELSE 'Bulk'
END AS Level FROM zepto;

-- 8) What Is the Total Inventory Weight Per Category
select Category,SUM(weightInGms) as Total_weight_Grams from zepto
GROUP BY Category
ORDER BY Category;


